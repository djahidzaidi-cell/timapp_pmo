<%@ WebHandler Language="C#" Class="TIM_App.DpmKpiMasterHandler" %>

using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Text;
using System.Web;
using System.Web.SessionState;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;

namespace TIM_App
{
    /// <summary>
    /// JSON endpoint for the "Objectifs et KPI Master" control (Controls/dpm_kpi_master.ascx).
    /// GET  ?action=list | entities | actions&amp;objective={id}
    /// POST ?action=insert | update | delete                (objectives)
    /// POST ?action=action_insert | action_update | action_delete   (action plan of an objective)
    /// Response: { success: true, data: ... } or { success: false, error: "..." }
    /// </summary>
    public class DpmKpiMasterHandler : IHttpHandler, IRequiresSessionState
    {
        private const string ObjTable = "[DB_A65362_qcdb].[dbo].[Objectifs_KPI_Projet]";
        private const string ActTable = "[DB_A65362_qcdb].[dbo].[Action_Plan_RDD_Resultats_des_audits]";

        private sealed class KpmApiException : Exception
        {
            public int Status { get; private set; }
            public KpmApiException(int status, string message) : base(message) { Status = status; }
        }

        private sealed class KpmAuthenticationException : Exception
        {
        }

        public bool IsReusable { get { return false; } }

        public void ProcessRequest(HttpContext context)
        {
            HttpResponse response = context.Response;
            response.ContentType = "application/json";
            response.ContentEncoding = Encoding.UTF8;
            response.Cache.SetCacheability(HttpCacheability.NoCache);
            response.Cache.SetNoStore();
            response.TrySkipIisCustomErrors = true;
            response.SuppressFormsAuthenticationRedirect = true;
            response.Headers.Add("X-Content-Type-Options", "nosniff");

            try
            {
                string user = RequireAuthenticatedUser(context);
                string selectedEntite = GetSelectedEntite(context);
                string action = (context.Request.QueryString["action"] ?? "").Trim().ToLowerInvariant();
                object data = Dispatch(context, action, user, selectedEntite);
                Write(context, 200, new Dictionary<string, object> { { "success", true }, { "data", data } });
            }
            catch (KpmAuthenticationException)
            {
                Fail(context, 401, "Votre session n’est pas reconnue par le service DPM. Reconnectez-vous puis actualisez la page.");
            }
            catch (KpmApiException ex)
            {
                Fail(context, ex.Status, ex.Message);
            }
            catch (JsonException)
            {
                Fail(context, 400, "Corps de requête JSON invalide.");
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Trace.TraceError("dpm_kpi_master.ashx SQL: " + ex);
                Fail(context, 500, "Erreur d’accès aux données.");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError("dpm_kpi_master.ashx: " + ex);
                Fail(context, 500, "Erreur interne du service.");
            }
        }

        // ------------------------------------------------------------------ routing

        private object Dispatch(HttpContext context, string action, string user, string selectedEntite)
        {
            switch (action)
            {
                case "list": return ListObjectives(selectedEntite);
                case "entities": return ListEntities(selectedEntite);
                case "actions": return ListActions(ParseId(context.Request.QueryString["objective"], "objective"), user, selectedEntite);
            }

            // Everything below modifies data: POST + AJAX header only (basic CSRF protection).
            if (!string.Equals(context.Request.HttpMethod, "POST", StringComparison.OrdinalIgnoreCase))
                throw new KpmApiException(405, "Méthode non autorisée.");
            if (context.Request.Headers["X-Requested-With"] != "XMLHttpRequest")
                throw new KpmApiException(400, "Requête non valide.");

            JObject body = ReadBody(context);
            switch (action)
            {
                case "insert": return InsertObjective(body, selectedEntite);
                case "update": return UpdateObjective(body, selectedEntite);
                case "delete": return DeleteObjective(body, selectedEntite);
                case "action_insert": return InsertAction(body, user, selectedEntite);
                case "action_update": return UpdateAction(body, selectedEntite);
                case "action_delete": return DeleteAction(body, user, selectedEntite);
                default: throw new KpmApiException(400, "Action inconnue : " + action);
            }
        }

        // ------------------------------------------------------------------ objectives

        private object ListObjectives(string selectedEntite)
        {
            // LEFT JOIN: a freshly created objective (no action yet) must still be listed.
            string sql = @"
SELECT p.*,
    MAX(a.echeance)        AS echeance,
    MAX(a.Recorded_Date)   AS Date_Update,
    STRING_AGG(CAST(a.Responsable AS nvarchar(max)), ', ') AS Responsable,
    COUNT(a.Id) AS Total_Actions,
    ISNULL(SUM(CASE WHEN a.Taux_d_avancement >= 1 THEN 1 ELSE 0 END), 0) AS Completed_Actions,
    ISNULL(SUM(CASE WHEN ISNULL(a.Taux_d_avancement, 0) < 1 AND a.echeance < GETDATE() THEN 1 ELSE 0 END), 0) AS Overdue_Actions,
    ISNULL(SUM(CASE WHEN a.Id IS NOT NULL AND (a.Taux_d_avancement IS NULL OR a.Taux_d_avancement = 0) THEN 1 ELSE 0 END), 0) AS Not_Started_Actions,
    ISNULL(SUM(ISNULL(a.Action_Weight_, 0) * ISNULL(a.Taux_d_avancement, 0)) /
        NULLIF(SUM(ISNULL(a.Action_Weight_, 0)), 0), 0) AS Total_Progress,
    ISNULL(SUM(ISNULL(a.Action_Weight_, 0) * ISNULL(a.Taux_d_avancement, 0)), 0) AS Avg_Compliance,
    ISNULL(SUM(ISNULL(a.Action_Weight_, 0)), 0) AS Progress_Percentage,
    CASE
        WHEN COUNT(a.Id) = 0 OR SUM(ISNULL(a.Action_Weight_, 0)) = 0 THEN 'N/A'
        WHEN SUM(ISNULL(a.Action_Weight_, 0) * ISNULL(a.Taux_d_avancement, 0)) /
             NULLIF(SUM(ISNULL(a.Action_Weight_, 0)), 0) >= 0.8
             AND SUM(CASE WHEN ISNULL(a.Taux_d_avancement, 0) < 1 AND a.echeance < GETDATE() THEN 1 ELSE 0 END) = 0 THEN 'GOOD'
        WHEN SUM(ISNULL(a.Action_Weight_, 0) * ISNULL(a.Taux_d_avancement, 0)) /
             NULLIF(SUM(ISNULL(a.Action_Weight_, 0)), 0) >= 0.6 THEN 'WARNING'
        ELSE 'CRITICAL'
    END AS Status
FROM " + ObjTable + @" p
LEFT JOIN " + ActTable + @" a
    ON p.[IdObjectif] = a.Ecart_Id
   AND a.Recorded_By LIKE '%master_kpi%'
   AND a.Recorded_Date IS NOT NULL
   AND " + EntityScopePredicate("a.[Entite]") + @"
WHERE " + EntityScopePredicate("p.[Entite]") + @"
GROUP BY p.Entite, p.[IdObjectif], p.[CodeObjectif], p.[ObjectifPrincipal], p.[IndicateurKPI], p.[Cible],
         p.[DateCreation], p.[DerniereModification], p.[Actif],
         p.CreatedDate, p.CreatedBy, p.ModifiedBy, p.ModifiedDate
ORDER BY p.Entite, p.[CodeObjectif]";
            return ToRows(Query("tim17", sql, P("@SelectedEntite", SqlDbType.NVarChar, selectedEntite, 255)));
        }

        private object ListEntities(string selectedEntite)
        {
            string sql = @"
SELECT ent.Entite
FROM dbo.Entite_List AS ent
WHERE ent.Entite IS NOT NULL
  AND (
      ent.Entite LIKE @SelectedEntite
      OR ent.Description_ LIKE @SelectedEntite
      OR ent.Portfolio LIKE @SelectedEntite
      OR ent.Program LIKE @SelectedEntite
      OR EXISTS (
          SELECT 1 FROM dbo.projects_classification_register AS pcl
          WHERE pcl.Name = ent.Entite AND pcl.Classification LIKE @SelectedEntite
      )
  )
GROUP BY ent.Entite
ORDER BY ent.Entite";
            DataTable table = Query("tim17", sql, P("@SelectedEntite", SqlDbType.NVarChar, selectedEntite, 255));
            var list = new List<string>();
            foreach (DataRow row in table.Rows) list.Add(Convert.ToString(row["Entite"]));
            return list;
        }

        private object InsertObjective(JObject body, string selectedEntite)
        {
            string entite = Str(body, "Entite", 255, true, "L’entité est obligatoire.");
            EnsureEntityInScope(entite, selectedEntite);
            string objectif = Str(body, "ObjectifPrincipal", 1000, true, "L’objectif principal est obligatoire.");
            string sql = "INSERT INTO " + ObjTable + @" (CodeObjectif, ObjectifPrincipal, IndicateurKPI, Cible, Entite)
VALUES (@CodeObjectif, @ObjectifPrincipal, @IndicateurKPI, @Cible, @Entite);
SELECT CAST(SCOPE_IDENTITY() AS int);";
            object id = Scalar("tim17", sql,
                P("@CodeObjectif", SqlDbType.NVarChar, Str(body, "CodeObjectif", 100, false, null), 100),
                P("@ObjectifPrincipal", SqlDbType.NVarChar, objectif, -1),
                P("@IndicateurKPI", SqlDbType.NVarChar, Str(body, "IndicateurKPI", 2000, false, null), -1),
                P("@Cible", SqlDbType.NVarChar, Str(body, "Cible", 2000, false, null), -1),
                P("@Entite", SqlDbType.NVarChar, entite, 255));
            return new Dictionary<string, object> { { "IdObjectif", id } };
        }

        private object UpdateObjective(JObject body, string selectedEntite)
        {
            int id = ParseId(Str(body, "IdObjectif", 20, true, "Identifiant d’objectif manquant."), "IdObjectif");
            string entite = Str(body, "Entite", 255, true, "L’entité est obligatoire.");
            EnsureObjectiveInScope(id, selectedEntite);
            EnsureEntityInScope(entite, selectedEntite);
            string objectif = Str(body, "ObjectifPrincipal", 1000, true, "L’objectif principal est obligatoire.");
            string sql = "UPDATE p SET CodeObjectif = @CodeObjectif, ObjectifPrincipal = @ObjectifPrincipal, " +
                "IndicateurKPI = @IndicateurKPI, Cible = @Cible, Entite = @Entite FROM " + ObjTable +
                " AS p WHERE p.IdObjectif = @IdObjectif AND " + EntityScopePredicate("p.[Entite]");
            int rows = NonQuery("tim17", sql,
                P("@IdObjectif", SqlDbType.Int, id, 0),
                P("@CodeObjectif", SqlDbType.NVarChar, Str(body, "CodeObjectif", 100, false, null), 100),
                P("@ObjectifPrincipal", SqlDbType.NVarChar, objectif, -1),
                P("@IndicateurKPI", SqlDbType.NVarChar, Str(body, "IndicateurKPI", 2000, false, null), -1),
                P("@Cible", SqlDbType.NVarChar, Str(body, "Cible", 2000, false, null), -1),
                P("@Entite", SqlDbType.NVarChar, entite, 255),
                P("@SelectedEntite", SqlDbType.NVarChar, selectedEntite, 255));
            if (rows == 0) throw new KpmApiException(404, "Objectif introuvable.");
            return new Dictionary<string, object> { { "IdObjectif", id } };
        }

        private object DeleteObjective(JObject body, string selectedEntite)
        {
            int id = ParseId(Str(body, "IdObjectif", 20, true, "Identifiant d’objectif manquant."), "IdObjectif");
            EnsureObjectiveInScope(id, selectedEntite);
            object linked = Scalar("tim17",
                "SELECT COUNT(*) FROM " + ActTable + " WHERE Ecart_Id = @id AND Recorded_By LIKE '%master_kpi%'",
                P("@id", SqlDbType.Int, id, 0));
            if (Convert.ToInt32(linked) > 0)
                throw new KpmApiException(409, "Cet objectif a encore des actions : supprimez d’abord son plan d’actions.");
            string sql = "DELETE p FROM " + ObjTable + " AS p WHERE p.IdObjectif = @id AND " + EntityScopePredicate("p.[Entite]");
            int rows = NonQuery("tim17", sql,
                P("@id", SqlDbType.Int, id, 0),
                P("@SelectedEntite", SqlDbType.NVarChar, selectedEntite, 255));
            if (rows == 0) throw new KpmApiException(404, "Objectif introuvable.");
            return new Dictionary<string, object> { { "IdObjectif", id } };
        }

        // ------------------------------------------------------------------ action plan of an objective

        private object ListActions(int objectiveId, string user, string selectedEntite)
        {
            EnsureObjectiveInScope(objectiveId, selectedEntite);
            string sql = @"
SELECT a.Id, a.Entite, a.Ecart_Id, a.Causes, a.Actions, a.echeance, a.Taux_d_avancement, a.Commentaires, a.Recorded_By, a.Recorded_Date,
       a.Responsable, a.Action_Weight_, a.Completion_date, a.Revue, a.Fondee, a.Criteres_Effectivite, a.Criteres_Effecacite,
       ISNULL(a.Action_Weight_, 0) * ISNULL(a.Taux_d_avancement, 0) AS Progress_Weight_Wise,
       ISNULL(a.Action_Weight_, 0) * ISNULL(a.Taux_d_avancement, 0) AS WP
FROM " + ActTable + @" AS a
INNER JOIN " + ObjTable + @" AS p ON p.IdObjectif = a.Ecart_Id
WHERE a.Recorded_By LIKE '%master_kpi%' AND a.Ecart_Id = @id
  AND " + EntityScopePredicate("p.[Entite]") + @"
  AND " + EntityScopePredicate("a.[Entite]") + @"
ORDER BY a.Id DESC";
            List<Dictionary<string, object>> rows = ToRows(Query("tim17", sql,
                P("@id", SqlDbType.Int, objectiveId, 0),
                P("@SelectedEntite", SqlDbType.NVarChar, selectedEntite, 255)));
            foreach (Dictionary<string, object> row in rows)
                row["Can_Delete"] = IsOwner(row["Recorded_By"] as string, user);
            return rows;
        }

        private object InsertAction(JObject body, string user, string selectedEntite)
        {
            int objectiveId = ParseId(Str(body, "IdObjectif", 20, true, "Identifiant d’objectif manquant."), "IdObjectif");
            // The entity comes from the objective itself, never from the client.
            object entite = GetObjectiveEntityInScope(objectiveId, selectedEntite);
            if (entite == null || entite == DBNull.Value) throw new KpmApiException(404, "Objectif introuvable.");

            ActionFields f = ReadActionFields(body);
            string sql = "INSERT INTO " + ActTable + @"
([Entite],[Ecart_Id],[Causes],[Actions],[echeance],[Taux_d_avancement],[Commentaires],[Recorded_By],[Recorded_Date],
 [Responsable],[Action_Weight_],[Completion_date],[Revue],[Fondee],[Criteres_Effectivite],[Criteres_Effecacite])
VALUES (@Entite,@Ecart_Id,@Causes,@Actions,@echeance,@Taux,@Commentaires,@Recorded_By,@Recorded_Date,
 @Responsable,@Poids,@Completion_date,@Revue,@Fondee,@Effectivite,@Efficacite);
SELECT CAST(SCOPE_IDENTITY() AS int);";
            object id = Scalar("tim17", sql,
                P("@Entite", SqlDbType.NVarChar, Convert.ToString(entite), 255),
                P("@Ecart_Id", SqlDbType.Int, objectiveId, 0),
                P("@Recorded_By", SqlDbType.NVarChar, user + "_dpm_Master_kpi_" + objectiveId, 255),
                P("@Recorded_Date", SqlDbType.DateTime, DateTime.UtcNow.AddHours(1), 0),
                P("@Causes", SqlDbType.NVarChar, f.Causes, -1),
                P("@Actions", SqlDbType.NVarChar, f.Actions, -1),
                P("@echeance", SqlDbType.Date, f.Echeance, 0),
                P("@Taux", SqlDbType.Decimal, f.Taux, 0),
                P("@Commentaires", SqlDbType.NVarChar, f.Commentaires, -1),
                P("@Responsable", SqlDbType.NVarChar, f.Responsable, 255),
                P("@Poids", SqlDbType.Decimal, f.Poids, 0),
                P("@Completion_date", SqlDbType.DateTime, f.Completion, 0),
                P("@Revue", SqlDbType.NVarChar, f.Revue, -1),
                P("@Fondee", SqlDbType.NVarChar, f.Fondee, 255),
                P("@Effectivite", SqlDbType.NVarChar, f.Effectivite, -1),
                P("@Efficacite", SqlDbType.NVarChar, f.Efficacite, -1));
            return new Dictionary<string, object> { { "Id", id } };
        }

        private object UpdateAction(JObject body, string selectedEntite)
        {
            int id = ParseId(Str(body, "Id", 20, true, "Identifiant d’action manquant."), "Id");
            ActionFields f = ReadActionFields(body);
            string sql = "UPDATE a SET Causes=@Causes, Actions=@Actions, echeance=@echeance, " +
                "Taux_d_avancement=@Taux, Commentaires=@Commentaires, Responsable=@Responsable, Action_Weight_=@Poids, " +
                "Completion_date=@Completion_date, Revue=@Revue, Fondee=@Fondee, Criteres_Effectivite=@Effectivite, Criteres_Effecacite=@Efficacite " +
                "FROM " + ActTable + " AS a WHERE a.Id=@Id AND a.Recorded_By LIKE '%master_kpi%' AND " +
                EntityScopePredicate("a.[Entite]") +
                " AND EXISTS (SELECT 1 FROM " + ObjTable + " AS p WHERE p.IdObjectif=a.Ecart_Id AND " +
                EntityScopePredicate("p.[Entite]") + ")";
            int rows = NonQuery("tim17", sql,
                P("@Id", SqlDbType.Int, id, 0),
                P("@Causes", SqlDbType.NVarChar, f.Causes, -1),
                P("@Actions", SqlDbType.NVarChar, f.Actions, -1),
                P("@echeance", SqlDbType.Date, f.Echeance, 0),
                P("@Taux", SqlDbType.Decimal, f.Taux, 0),
                P("@Commentaires", SqlDbType.NVarChar, f.Commentaires, -1),
                P("@Responsable", SqlDbType.NVarChar, f.Responsable, 255),
                P("@Poids", SqlDbType.Decimal, f.Poids, 0),
                P("@Completion_date", SqlDbType.DateTime, f.Completion, 0),
                P("@Revue", SqlDbType.NVarChar, f.Revue, -1),
                P("@Fondee", SqlDbType.NVarChar, f.Fondee, 255),
                P("@Effectivite", SqlDbType.NVarChar, f.Effectivite, -1),
                P("@Efficacite", SqlDbType.NVarChar, f.Efficacite, -1),
                P("@SelectedEntite", SqlDbType.NVarChar, selectedEntite, 255));
            if (rows == 0) throw new KpmApiException(404, "Action introuvable.");
            return new Dictionary<string, object> { { "Id", id } };
        }

        private object DeleteAction(JObject body, string user, string selectedEntite)
        {
            int id = ParseId(Str(body, "Id", 20, true, "Identifiant d’action manquant."), "Id");
            string scopedActionSql = "FROM " + ActTable + " AS a INNER JOIN " + ObjTable +
                " AS p ON p.IdObjectif = a.Ecart_Id WHERE a.Id = @id AND a.Recorded_By LIKE '%master_kpi%' AND " +
                EntityScopePredicate("a.[Entite]") + " AND " + EntityScopePredicate("p.[Entite]");
            object owner = Scalar("tim17",
                "SELECT a.Recorded_By " + scopedActionSql,
                P("@id", SqlDbType.Int, id, 0),
                P("@SelectedEntite", SqlDbType.NVarChar, selectedEntite, 255));
            if (owner == null) throw new KpmApiException(404, "Action introuvable.");
            if (!IsOwner(Convert.ToString(owner), user))
                throw new KpmApiException(403, "Seul l’auteur de l’action peut la supprimer.");
            NonQuery("tim17", "DELETE a " + scopedActionSql,
                P("@id", SqlDbType.Int, id, 0),
                P("@SelectedEntite", SqlDbType.NVarChar, selectedEntite, 255));
            return new Dictionary<string, object> { { "Id", id } };
        }

        private sealed class ActionFields
        {
            public string Causes, Actions, Commentaires, Responsable, Revue, Fondee, Effectivite, Efficacite;
            public DateTime? Echeance, Completion;
            public decimal? Taux, Poids;
        }

        private static ActionFields ReadActionFields(JObject b)
        {
            var f = new ActionFields();
            f.Actions = Str(b, "Actions", 4000, true, "L’action est obligatoire.");
            f.Responsable = Str(b, "Responsable", 255, true, "Le responsable est obligatoire.");
            f.Echeance = Date(b, "echeance", true, "L’échéance est obligatoire (AAAA-MM-JJ).");
            f.Taux = Dec(b, "Taux_d_avancement", 0m, 1m, true, "Le taux d’avancement doit être compris entre 0 et 1.");
            f.Poids = Dec(b, "Action_Weight_", 0m, 1m, true, "Le poids doit être compris entre 0 et 1.");
            f.Completion = Date(b, "Completion_date", false, "La date d’achèvement est invalide (AAAA-MM-JJ).");
            f.Causes = Str(b, "Causes", 4000, false, null);
            f.Commentaires = Str(b, "Commentaires", 4000, false, null);
            f.Revue = Str(b, "Revue", 4000, false, null);
            f.Fondee = Str(b, "Fondee", 255, false, null);
            f.Effectivite = Str(b, "Criteres_Effectivite", 4000, false, null);
            f.Efficacite = Str(b, "Criteres_Effecacite", 4000, false, null);
            return f;
        }

        // ------------------------------------------------------------------ helpers

        private static string RequireAuthenticatedUser(HttpContext context)
        {
            HttpSessionState session = context.Session;
            object authenticated = session == null ? null : session["UserAuthenticated"];
            object authorized = session == null ? null : session["IsAuthorized"];
            string username = session == null ? string.Empty :
                Convert.ToString(session["Username"], CultureInfo.InvariantCulture);

            if (authenticated == null || !Convert.ToBoolean(authenticated, CultureInfo.InvariantCulture) ||
                authorized == null || !Convert.ToBoolean(authorized, CultureInfo.InvariantCulture) ||
                string.IsNullOrWhiteSpace(username))
                throw new KpmAuthenticationException();
            return username.Trim();
        }

        private static string GetSelectedEntite(HttpContext context)
        {
            object value = context.Session == null ? null : context.Session["SelectedEntite"];
            string selectedEntite = value == null ? string.Empty :
                Convert.ToString(value, CultureInfo.InvariantCulture).Trim();
            return string.IsNullOrWhiteSpace(selectedEntite) ? "%%" : selectedEntite;
        }

        private static void EnsureEntityInScope(string entity, string selectedEntite)
        {
            const string sql = @"
SELECT CASE WHEN @Entite LIKE @SelectedEntite
    OR EXISTS (
        SELECT 1 FROM [dbo].[Entite_List] AS ent
        WHERE ent.[Entite] = @Entite
          AND (ent.[Description_] LIKE @SelectedEntite
               OR ent.[Portfolio] LIKE @SelectedEntite
               OR ent.[Program] LIKE @SelectedEntite)
    )
    OR EXISTS (
        SELECT 1 FROM [dbo].[projects_classification_register] AS pcl
        WHERE pcl.[Name] = @Entite
          AND pcl.[Classification] LIKE @SelectedEntite
    )
THEN 1 ELSE 0 END;";
            object inScope = Scalar("tim17", sql,
                P("@Entite", SqlDbType.NVarChar, entity, 255),
                P("@SelectedEntite", SqlDbType.NVarChar, selectedEntite, 255));
            if (Convert.ToInt32(inScope, CultureInfo.InvariantCulture) != 1)
                throw new KpmApiException(403, "L’entité choisie n’appartient pas au périmètre courant.");
        }

        private static void EnsureObjectiveInScope(int objectiveId, string selectedEntite)
        {
            string sql = "SELECT COUNT(1) FROM " + ObjTable + " AS p WHERE p.IdObjectif = @id AND " +
                EntityScopePredicate("p.[Entite]");
            object count = Scalar("tim17", sql,
                P("@id", SqlDbType.Int, objectiveId, 0),
                P("@SelectedEntite", SqlDbType.NVarChar, selectedEntite, 255));
            if (Convert.ToInt32(count, CultureInfo.InvariantCulture) == 0)
                throw new KpmApiException(404, "Objectif introuvable.");
        }

        private static object GetObjectiveEntityInScope(int objectiveId, string selectedEntite)
        {
            string sql = "SELECT p.Entite FROM " + ObjTable + " AS p WHERE p.IdObjectif = @id AND " +
                EntityScopePredicate("p.[Entite]");
            return Scalar("tim17", sql,
                P("@id", SqlDbType.Int, objectiveId, 0),
                P("@SelectedEntite", SqlDbType.NVarChar, selectedEntite, 255));
        }

        private static string EntityScopePredicate(string entityExpression)
        {
            return "(" + entityExpression + @" LIKE @SelectedEntite
    OR EXISTS (
        SELECT 1 FROM [dbo].[Entite_List] AS ent
        WHERE ent.[Entite] = " + entityExpression + @"
          AND (ent.[Description_] LIKE @SelectedEntite
               OR ent.[Portfolio] LIKE @SelectedEntite
               OR ent.[Program] LIKE @SelectedEntite)
    )
    OR EXISTS (
        SELECT 1 FROM [dbo].[projects_classification_register] AS pcl
        WHERE pcl.[Name] = " + entityExpression + @"
          AND pcl.[Classification] LIKE @SelectedEntite
    ))";
        }

        private static bool IsOwner(string recordedBy, string user)
        {
            return !string.IsNullOrEmpty(recordedBy) &&
                   recordedBy.StartsWith(user + "_dpm_", StringComparison.OrdinalIgnoreCase);
        }

        private static JObject ReadBody(HttpContext context)
        {
            string json;
            using (var reader = new StreamReader(context.Request.InputStream, Encoding.UTF8))
                json = reader.ReadToEnd();
            if (string.IsNullOrWhiteSpace(json)) throw new KpmApiException(400, "Corps de requête vide.");
            return JObject.Parse(json);
        }

        private static string Str(JObject b, string name, int max, bool required, string message)
        {
            JToken token;
            string value = null;
            if (b.TryGetValue(name, out token) && token.Type != JTokenType.Null)
                value = (token.Type == JTokenType.String ? (string)token : token.ToString()).Trim();
            if (string.IsNullOrEmpty(value))
            {
                if (required) throw new KpmApiException(400, message ?? (name + " est obligatoire."));
                return null;
            }
            if (value.Length > max) throw new KpmApiException(400, name + " dépasse " + max + " caractères.");
            return value;
        }

        private static int ParseId(string raw, string name)
        {
            int id;
            if (!int.TryParse(raw, NumberStyles.Integer, CultureInfo.InvariantCulture, out id) || id <= 0)
                throw new KpmApiException(400, "Identifiant invalide : " + name + ".");
            return id;
        }

        private static decimal? Dec(JObject b, string name, decimal min, decimal max, bool required, string message)
        {
            JToken token;
            if (!b.TryGetValue(name, out token) || token.Type == JTokenType.Null ||
                (token.Type == JTokenType.String && string.IsNullOrWhiteSpace((string)token)))
            {
                if (required) throw new KpmApiException(400, message);
                return null;
            }
            decimal value;
            if (token.Type == JTokenType.Integer || token.Type == JTokenType.Float) value = token.Value<decimal>();
            else if (!decimal.TryParse(((string)token).Trim(), NumberStyles.Float, CultureInfo.InvariantCulture, out value))
                throw new KpmApiException(400, message);
            if (value < min || value > max) throw new KpmApiException(400, message);
            return value;
        }

        private static DateTime? Date(JObject b, string name, bool required, string message)
        {
            string raw = Str(b, name, 10, false, null);
            if (raw == null)
            {
                if (required) throw new KpmApiException(400, message);
                return null;
            }
            DateTime value;
            if (!DateTime.TryParseExact(raw, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out value))
                throw new KpmApiException(400, message);
            return value;
        }

        private static SqlParameter P(string name, SqlDbType type, object value, int size)
        {
            SqlParameter p = size != 0 ? new SqlParameter(name, type, size) : new SqlParameter(name, type);
            p.Value = value ?? DBNull.Value;
            return p;
        }

        private static SqlConnection Open(string connectionName)
        {
            var conn = new SqlConnection(ConfigurationManager.ConnectionStrings[connectionName].ConnectionString);
            conn.Open();
            return conn;
        }

        private static DataTable Query(string connectionName, string sql, params SqlParameter[] ps)
        {
            using (SqlConnection conn = Open(connectionName))
            using (var cmd = new SqlCommand(sql, conn))
            using (var adapter = new SqlDataAdapter(cmd))
            {
                cmd.CommandTimeout = 60;
                cmd.Parameters.AddRange(ps);
                var table = new DataTable();
                adapter.Fill(table);
                return table;
            }
        }

        private static object Scalar(string connectionName, string sql, params SqlParameter[] ps)
        {
            using (SqlConnection conn = Open(connectionName))
            using (var cmd = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddRange(ps);
                return cmd.ExecuteScalar();
            }
        }

        private static int NonQuery(string connectionName, string sql, params SqlParameter[] ps)
        {
            using (SqlConnection conn = Open(connectionName))
            using (var cmd = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddRange(ps);
                return cmd.ExecuteNonQuery();
            }
        }

        private static List<Dictionary<string, object>> ToRows(DataTable table)
        {
            var rows = new List<Dictionary<string, object>>(table.Rows.Count);
            foreach (DataRow row in table.Rows)
            {
                var item = new Dictionary<string, object>(table.Columns.Count);
                foreach (DataColumn col in table.Columns)
                    item[col.ColumnName] = row[col] == DBNull.Value ? null : row[col];
                rows.Add(item);
            }
            return rows;
        }

        private static void Fail(HttpContext context, int status, string message)
        {
            Write(context, status, new Dictionary<string, object> { { "success", false }, { "error", message } });
        }

        private static void Write(HttpContext context, int status, object payload)
        {
            context.Response.StatusCode = status;
            var settings = new JsonSerializerSettings
            {
                DateFormatString = "yyyy-MM-dd'T'HH:mm:ss",
                DateTimeZoneHandling = DateTimeZoneHandling.Unspecified
            };
            context.Response.Write(JsonConvert.SerializeObject(payload, settings));
        }
    }
}
