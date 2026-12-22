<%@ Page Title="" Language="C#" MasterPageFile="~/dpm_master_.Master" AutoEventWireup="true" CodeBehind="dpm_dashboard_main.aspx.cs" Inherits="TIM_App.dpm_dashboard_main" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<%--                  <script src="echarts_lib/lib/simpleRequire.js"></script>
        <script src="echarts_lib/lib/config.js"></script>
      <%--  <script src="echarts_lib/lib/jquery.min.js"></script>--%>
   <%--     <script src="echarts_lib/lib/facePrint.js"></script>
        <script src="echarts_lib/data/symbols.js"></script>
        <script src="echarts_lib/lib/testHelper.js"></script>
            <link rel="stylesheet" href="echarts_lib/lib/reset.css" />--%>
   <script  runat="server">
       protected override void OnPreInit(EventArgs e)
       {
           base.OnPreInit(e);
           string scl2 = Session["seclevel"].ToString();
           if (scl2 == "atbt1")
           {
               Page.MasterPageFile = "~/RCAT/BET/bet_at.Master";
           }
           if (scl2 == "atdcc")
           {
               Page.MasterPageFile = "~/RCAT/BET/atdcc.Master";
           }
           if (scl2 == "atmgr")
           {
               Page.MasterPageFile = "~/RCATMain.Master";
           }

           if (scl2.Contains("SDEM"))
           {
               Page.MasterPageFile = "~/DCS_El_Tarf/engineering/engineering_master.Master";
               //dash_title.InnerHtml = "<h1><i class='fa fa-pie-chart' aria-hidden='true'></i>SDEM MAIN DASHBOARD</h1>";
               //dash_title.InnerHtml = "<h1><i class='fa fa-pie-chart' aria-hidden='true'></i>SDEM MAIN DASHBOARD</h1>";
           }
           if (scl2.Contains("dpm"))
           {
               Page.MasterPageFile = "~/dpm_master_.Master";
           }
       }
       protected void Page_Load(object sender, EventArgs e)
       {
           string scl2 = Session["seclevel"].ToString();
   
               if (scl2.Contains("SDEM"))
               {

                   dash_title.InnerHtml = "<h1 style='font-size:100px;padding:20px'><i class='fa fa-pie-chart fnt_ex' aria-hidden='true'></i>&nbsp;SDEM MAIN DASHBOARD</h1>";
                   //dash_title.InnerHtml = "<h1><i class='fa fa-pie-chart' aria-hidden='true'></i>SDEM MAIN DASHBOARD</h1>";
               }
           
       }
   </script>
       <script>
           function checkInternetConnection() {
               var status = navigator.onLine;
               if (status) {
                   console.log('Internet Available !!');
               } else {
                   console.log('No internet Available !!');
               }
               setTimeout(function () {
                   checkInternetConnection();
               }, 1000);
           }

           //calling above function
           checkInternetConnection();
       </script>
    <script type="text/javascript">
$(document).ready(function() {
// Making 2 variable month and day
var monthNames = [ "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December" ]; 
var dayNames= ["Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"]

// make single object
var newDate = new Date();
// make current time
newDate.setDate(newDate.getDate());
// setting date and time
$('#Date').html(dayNames[newDate.getDay()] + " " + newDate.getDate() + ' ' + monthNames[newDate.getMonth()] + ' ' + newDate.getFullYear());

setInterval( function() {
// Create a newDate() object and extract the seconds of the current time on the visitor's
var seconds = new Date().getSeconds();
// Add a leading zero to seconds value
$("#sec").html(( seconds < 10 ? "0" : "" ) + seconds);
},1000);

setInterval( function() {
// Create a newDate() object and extract the minutes of the current time on the visitor's
var minutes = new Date().getMinutes();
// Add a leading zero to the minutes value
$("#min").html(( minutes < 10 ? "0" : "" ) + minutes);
},1000);

setInterval( function() {
// Create a newDate() object and extract the hours of the current time on the visitor's
var hours = new Date().getHours();
// Add a leading zero to the hours value
$("#hours").html(( hours < 10 ? "0" : "" ) + hours);
}, 1000); 
});
</script>
    <div class="alert bg-gradient blue_orangethm mt-3" style="width:99.99%; text-align:left;display:block"> 

        <strong id="page_header" runat="server" style="text-underline-position:below;margin:3px"></strong>
        &nbsp&nbsp


        <input class="alert alert-info" id="btn_fsc" type="button" value="Open Dashboard in fullscreen" />



    <div id="main_div"  style="background: linear-gradient(217deg, rgba(51, 24, 9,.8), rgba(255,0,0,0) 70.71%),
            linear-gradient(127deg, rgba(51, 24, 9,0.8), rgba(0,255,0,0) 70.71%),
            linear-gradient(336deg, rgb(51, 0, 0,0.8), rgba(0,0,255,0) 70.71%) !important">
       


      
        <div class="row succes succes-animation">
            <div class="col-md-12" id="dash_title" runat="server" ><h1  class="scene succes succes-animation" style="font-size:xx-large">Project Management Main Dashboard</h1></div>
             
            
        </div>
  <div class="row">
    <div id="div_principal"  class="col-md-7 exclude"  style="height:1700px">
        
   <%--   <span onclick="document.getElementById('id01').style.display='none'" class="Close" title="Full Screen"></span>--%>
<iframe id="frame" width="100%" height="95%" src="/UDEM/Media1.mp4" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
     <h1 id="example" style="height:30px;font-size:50px"></h1>
    </div>
       <div id="graph_div" class="col-md-3 scene" style="height:1700px">
          
      <div class="col-md-12  shadow" id="#linechart"></div>
           <div class="divider"></div>
          
          
           
           
         
        <div class="col-md-12  shadow" id="columnchart"></div>
            
       <div class="col-md-12  shadow" style="height:500px">
          <div class="col-md-12" id="heatmap_div"> </div>
               <div id="rdr_chrt">
               <div class="col-md-12  shadow linechrt"  id="#radarchart"></div>
                    </div>
           <div id="clm_chrt">
            <div class="col-md-12  shadow"   id="columnchart2"></div>
               </div>
            <div id="mn_chrt">
             <div  id="main" class="col-md-12  shadow"></div>
                 </div>
    <div id="main2" ></div>
    <div id="main3" ></div>
            </div> 
       </div>
 <div id="data" class="col-md-2"  style="height:1700px">
      
        
              <div id="sparkline"  class="col-md-12" >
                
             <div class="one   animate fade delay-1">
                <div class="box_sprk title subtitle">
                  
                  <div id="spark1" >
                      
           
                  </div>
                </div>
              </div>
              <div class="two   animate fade delay-3">
                <div class="box_sprk  title subtitle">
                 
                  <div id="spark2"  class="box_sprk title subtitle"></div>
                </div>
              </div>
              <div class="three  animate fade delay-3">
                <div class="box_sprk">
                
                  <div id="spark3"  class="box_sprk title subtitle"></div>
                </div>
              </div>
              <div class="four  animate fade delay-4">
                <div class="box_sprk">
                 
                  <div id="spark4"  class="box_sprk title subtitle"></div>
                </div>
              </div>
              <div class="five  animate fade   delay-5">
                <div class="box_sprk">
               
                  <div id="spark11"  class="box_sprk title subtitle"> </div>
                </div>
              </div>
              <div class="six  animate fade  delay-6">
                <div class="box_sprk" >
                
                  <div id="spark21"  class="box_sprk title subtitle"></div>
                </div>
              </div>

              
         
            </div>
       <script>
           $('#sparkline').css({ 'color': 'red', 'font-size': '150%' });
       </script>
     
       <div id="data_div" class="col-md-12">
           <div class="col-md-12 card-icon prnt" style="color:gold">1. Captage de l’Eau de Mer
               <div class="col-lg-12 col-md-12 col-sm-12">
              <div class="card card-stats">
                <div class="card-header card-header-success card-header-icon">
                  <div class="card-icon">
                    <i class="material-icons fnt_ex">content_copy</i>
                  </div>
                  <p class="card-category">Progress</p>
                  <h3 class="card-title">78.23
                    <small>%</small>
                  </h3>
                </div>
                <div class="card-footer">
                  <div class="stats">
                    <i class="material-icons text-warning fnt_ex">warning</i>
                    <a class="action_plan" href="javascript:;">Add Action...</a>
                  </div>
                </div>
              </div>
            </div>
               </div>
                  <div class="col-md-12 card-icon prnt" style="color:gold">2. Phase de prétraitement
               <div class="col-lg-12 col-md-12 col-sm-12">
              <div class="card card-stats">
                <div class="card-header card-header-warning card-header-icon">
                  <div class="card-icon">
                    <i class="material-icons fnt_ex">content_copy</i>
                  </div>
                  <p class="card-category">Used Space</p>
                  <h3 class="card-title">49/50
                    <small>GB</small>
                  </h3>
                </div>
                <div class="card-footer">
                  <div class="stats">
                    <i class="material-icons text-danger fnt_ex">warning</i>
                    <a  class="action_plan" title="2. Phase de prétraitement" href="javascript:;">Add Action...</a>
                  </div>
                </div>
              </div>
            </div>
               </div>
             <div class="col-md-12 card-icon prnt" style="color:gold">3. Phase d’Osmose Inverse
               <div class="col-lg-12 col-md-12 col-sm-12">
              <div class="card card-stats">
                <div class="card-header card-header-warning card-header-icon">
                  <div class="card-icon">
                    <i class="material-icons fnt_ex">content_copy</i>
                  </div>
                  <p class="card-category">Used Space</p>
                  <h3 class="card-title">49/50
                    <small>GB</small>
                  </h3>
                </div>
                <div class="card-footer">
                  <div class="stats">
                    <i class="material-icons text-danger fnt_ex">warning</i>
                    <a  class="action_plan" href="javascript:;">Add Action...</a>
                  </div>
                </div>
              </div>
            </div>
               </div>
                    <div class="col-md-12 card-icon" style="color:gold">4. Phase de post-traitement
               <div class="col-lg-12 col-md-12 col-sm-12">
              <div class="card card-stats">
                <div class="card-header card-header-warning card-header-icon">
                  <div class="card-icon">
                    <i class="material-icons fnt_ex">content_copy</i>
                  </div>
                  <p class="card-category">Used Space</p>
                  <h3 class="card-title">49/50
                    <small>GB</small>
                  </h3>
                </div>
                <div class="card-footer">
                  <div class="stats">
                    <i class="material-icons text-danger fnt_ex">warning</i>
                    <a href="javascript:;">Add Action...</a>
                  </div>
                </div>
              </div>
            </div>
               </div>
              <div class="col-md-12 card-icon">5. Réservoir de l’eau produite
               <div class="col-lg-12 col-md-12 col-sm-12">
              <div class="card card-stats">
                <div class="card-header card-header-warning card-header-icon">
                  <div class="card-icon">
                    <i class="material-icons fnt_ex">content_copy</i>
                  </div>
                  <p class="card-category">Used Space</p>
                  <h3 class="card-title">49/50
                    <small>GB</small>
                  </h3>
                </div>
                <div class="card-footer">
                  <div class="stats">
                    <i class="material-icons text-danger fnt_ex">warning</i>
                    <a href="javascript:;">Add Action...</a>
                  </div>
                </div>
              </div>
            </div>
               </div>
               <div class="col-md-12 card-icon">6. Bâtiment de rejet
               <div class="col-lg-12 col-md-12 col-sm-12">
              <div class="card card-stats">
                <div class="card-header card-header-warning card-header-icon">
                  <div class="card-icon">
                    <i class="material-icons fnt_ex">content_copy</i>
                  </div>
                  <p class="card-category">Used Space</p>
                  <h3 class="card-title">49/50
                    <small>GB</small>
                  </h3>
                </div>
                <div class="card-footer">
                  <div class="stats">
                    <i class="material-icons text-danger fnt_ex">warning</i>
                    <a href="javascript:;">Add Action...</a>
                  </div>
                </div>
              </div>
            </div>
               </div>
      <div class="col-md-12 card-icon">7. Equipements Electriques et de Contrôle (E&C)
               <div class="col-lg-12 col-md-12 col-sm-12">
              <div class="card card-stats">
                <div class="card-header card-header-warning card-header-icon">
                  <div class="card-icon">
                    <i class="material-icons fnt_ex">content_copy</i>
                  </div>
                  <p class="card-category">Used Space</p>
                  <h3 class="card-title">49/50
                    <small>GB</small>
                  </h3>
                </div>
                <div class="card-footer">
                  <div class="stats">
                    <i class="material-icons text-danger fnt_ex">warning</i>
                    <a href="javascript:;">Add Action...</a>
                  </div>
                </div>
              </div>
            </div>
               </div>
           <div class="dropdown-divider"></div>
            <script>
              
    $('#btn_fsc').on('click', function () {
        // if already full screen; exit
        // else go fullscreen
        /* Get the element you want displayed in fullscreen mode (a video in this example): */
        var elem = document.getElementById("main_div");

        /* When the openFullscreen() function is executed, open the video in fullscreen.
        Note that we must include prefixes for different browsers, as they don't support the requestFullscreen method yet */
      
            if (elem.requestFullscreen) {
                elem.requestFullscreen();
            } else if (elem.webkitRequestFullscreen) { /* Safari */
                elem.webkitRequestFullscreen();
            } else if (elem.msRequestFullscreen) { /* IE11 */
                elem.msRequestFullscreen();
            }
      
        //$('#main_div').fullScreen(true);
    });
    $('.action_plan').on('click', function () {
        var txt3 = document.createElement("div");   // Create with DOM
        txt3.id = "dial_div";

        $("#main_div").append(txt3),
    $("#dial_div").dialog({
        title: "Add Action to RECOVER the defect",
        autoOpen: false,
        height: 800,
        width: 1200,
        classes: {
            "ui-dialog": "highlight"
        },
        position: { my: "center", at: "center" },
        closeOnEscape: true,
        
        //show: {
        //    effect: "blind",
        //    duration: 1000
        //},
        hide: {
            effect: "explode",
            duration: 600
        },
        modal: false,
        buttons: [

                       {
                           text: "Close",
                           "class": 'btn btn-warning',
                           click: function () {


                               $(this).dialog("close");
                               //eval(document.getElementById('columnchrt').innerHTML);
                           }
                       },
        ]
    })
        $("#dial_div").dialog("open");
        txt3.innerHTML = $(this).children().text();//prop('title');
    });
</script>
        <script>
            $('.prnt').css({ 'color': 'gold', 'font-size': '150%' });
        </script>
       </div>

      
     </div>
      <div class="row scene">
         <div class="row">
    <div class="col-md-7 right_col">UPCOMING MILESTONES</div>
    <div class="col-md-3 right_col">     <h2> DATA ANALYSIS</h2>    </div>
              <div class="col-md-2 right_col clock"">
      <ul><li>&copy;   TIMAPP</li></ul>
    </div>
          </div>
         <div class="row">
    <div class="col-md-7 right_col milestones1">
        <h4 style="display:block">
            
The organizational process assets that can influence the Conduct Procurements process include but are not limited to:<br />
<span class="fa fa-bookmark m-1 fnt_ex">&nbsp; List of preferred sellers that have been prequalified,<br /></span>
<span class="fa fa-bookmark m-1 fnt_ex">&nbsp;Organizational policies that influence the selection of a seller,<br /></span>  
<span class="fa fa-bookmark m-1 fnt_ex"> &nbsp;Specific organizational templates or guidelines that will determine the way agreements are drafted and built, 
and<br /></span> 
<span class="fa fa-bookmark m-1 fnt_ex"> &nbsp;Financial policies and procedures regarding invoicing and payment processes<br /></span> 
        </h4>

       
    </div>
               <div class="col-md-7 right_col milestones2">
        <h1 style="display:block">
            
A project milestone is a management tool that is used to delineate a point in a project schedule. These points can note the start and finish of a project, and mark the completion of a major phase of work. Milestones can be used to symbolize anything that has started or finished, though it’s primarily used as a scheduling tool.
        </h1>

       
    </div>
    
    <div class="col-md-3 right_col">
       <h3> A data analysis technique that can be used for this process includes but is not limited to proposal evaluation. Proposals 
are evaluated to ensure they are complete and respond in full to the bid documents, procurement statement of work, 
source selection criteria, and any other documents that went out in the bid package
        </h3>

    </div>
              <div class="col-md-2 right_col">
  <div class="clock">
<div id="Date"></div>
<ul>
<li id="hours"></li>
<li id="point">:</li>
<li id="min"></li>
<li id="point">:</li>
<li id="sec"></li>
</ul>
</div>
    </div>
          </div>
       

      </div>
    
  </div>
</div>
        <div id="ann_full" style="display:none">
           <div id="annot_dialog" class="input-group mb-3 custom-modal" style="z-index:20000 !important;">
          <div class="danger danger-animation icon-top"><i class="fa fa-times"></i></div>
        <div class="danger border-bottom"></div>
     <div class="row">
     
<div class="input-group input-group-sm mb-3 col-md-6" style="height:50px">
  <span class="input-group-text" id="inputGroup-sizing-sm">X axis</span>
  <input type="text" id="x_v" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-sizing-sm">
</div>

<div class="input-group mb-3 col-md-6" style="height:50px">
  <span class="input-group-text" id="inputGroup-sizing-default">Y value</span>
  <input type="text" id="y_v" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-sizing-default">
</div>
</div>

      
    <div class="input-group input-group-lg">
  <span class="input-group-text" id="inputGroup-sizing-lg1">Annotation</span>
  <textarea id="anno_v" class="form-control form-control-danger" aria-label="Sizing example input" aria-describedby="inputGroup-sizing-lg1"></textarea>
</div>
    
</div>  
            </div>
            </div>
 

      <script type="text/javascript" id="charts">
           
             var chartColors = {
                 red: function (context) {
                     var value = context.dataset.data[context.dataIndex];
                     return value < 20 ? '#ff2020'
                       : value < 70 ? '#223388'
                       : '#22cc22'
                 },
                 orange: 'rgb(255, 159, 64)',
                 yellow: 'rgb(255, 205, 86)',
                 green: 'rgb(75, 192, 192)',
                 blue: 'rgb(54, 162, 235)',
                 purple: 'rgb(153, 102, 255)',
                 grey: 'rgb(201, 203, 207)'

             };
             var effectColors = {
                 highlight: 'rgba(255, 255, 255, 0.75)',
                 shadow: 'rgba(0, 0, 0, 0.5)',
                 innerglow: 'rgba(255, 255, 0, 0.5)',
                 outerglow: 'rgb(255, 255, 0)'
             };
             function cp(s, e) {
                 return s.cpvar * 100;
             }
             function randomScalingFactor() {
                 return Math.round(Math.random() * 100);
             }


             var dt = 0;

             if (localStorage.getItem('cpvar') == 'undefined' || localStorage.getItem('cpvar').includes(',,')) {
                 dt = null;
             }
             else {
                 dt = localStorage.getItem('cpvar').replace(',,', ',');
             }
             var lb = '';
             var lb1 = '';
             if (localStorage.getItem('cpvar1') == 'undefined' || localStorage.getItem('cpvar1').includes(',,')) {
                 lb = null;
             }
             else {
                 lb = localStorage.getItem('cpvar1').replace(',,', ',');

             }
             var color = Chart.helpers.color;
             var labels1 = JSON.parse("[" + lb + "]");
             var data1 = JSON.parse("[" + dt + "]");




             //var data1 = jsonfile.jsonarray.map(function (e) {
             //    return e.avg_c;
             //});
             var pg_json = [{
                 "id": 1,
                 "Mnth": "Jul 22",
                 "name": "Entreprise",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 1,
                 "Mnth": "Jul 22",
                 "name": "Projet Construction bac 1500 m3 – Ait El Kheir,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 1,
                 "Mnth": "Jul 22",
                 "name": "Projet RE-ENROBAGE DU GAZODUC GZ2 Ø 40’’",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 1,
                 "Mnth": "Jul 22",
                 "name": "Projet Réseau de Collecte Ain T’sila – PETROFAC,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 1,
                 "Mnth": "Jul 22",
                 "name": "Projet Réseau de collectes TNK – SH EPM,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "1,0,0,0,0,0,0,0,0,0",
                 "avgc": "50.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 1,
                 "Mnth": "Jul 22",
                 "name": "Projet Réseaux de Collecte Tinrhert – SH EPM",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 1,
                 "Mnth": "Jul 22",
                 "name": "Projet UDEM_Eltaref",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "2,3,1,0,0,0,0,0,0,0",
                 "avgc": "11.00,15.60,1.60,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 1,
                 "Mnth": "Jul 22",
                 "name": "Réalisation d'un Bac 5000 M3 Hassi ILLATO",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 1,
                 "Mnth": "Jul 22",
                 "name": "Réalisation en EPC d’une station de pompes multiphasiques à Rhourde Chegga (RDC) Hassi Messaoud",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 1,
                 "Mnth": "Jul 22",
                 "name": "Siège",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 1,
                 "Mnth": "Jul 22",
                 "name": "UO HRM",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "1,0,0,0,0,0,0,0,0,0",
                 "avgc": "100.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 2,
                 "Mnth": "Aug 22",
                 "name": "Entreprise",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 2,
                 "Mnth": "Aug 22",
                 "name": "Projet Construction bac 1500 m3 – Ait El Kheir,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 2,
                 "Mnth": "Aug 22",
                 "name": "Projet RE-ENROBAGE DU GAZODUC GZ2 Ø 40’’",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 2,
                 "Mnth": "Aug 22",
                 "name": "Projet Réseau de Collecte Ain T’sila – PETROFAC,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "5,0,0,0,0,0,0,0,0,0",
                 "avgc": "16.50,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 2,
                 "Mnth": "Aug 22",
                 "name": "Projet Réseau de collectes TNK – SH EPM,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 2,
                 "Mnth": "Aug 22",
                 "name": "Projet Réseaux de Collecte Tinrhert – SH EPM",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 2,
                 "Mnth": "Aug 22",
                 "name": "Projet UDEM_Eltaref",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "9,1,0,1,0,0,0,0,0,1",
                 "avgc": "12.40,19.00,0.00,16.00,0.00,0.00,0.00,0.00,0.00,20.00"
             }, {
                 "id": 2,
                 "Mnth": "Aug 22",
                 "name": "Réalisation d'un Bac 5000 M3 Hassi ILLATO",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 2,
                 "Mnth": "Aug 22",
                 "name": "Réalisation en EPC d’une station de pompes multiphasiques à Rhourde Chegga (RDC) Hassi Messaoud",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 2,
                 "Mnth": "Aug 22",
                 "name": "Siège",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 2,
                 "Mnth": "Aug 22",
                 "name": "UO HRM",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 3,
                 "Mnth": "Sep 22",
                 "name": "Entreprise",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,1,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,100.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 3,
                 "Mnth": "Sep 22",
                 "name": "Projet Construction bac 1500 m3 – Ait El Kheir,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,1,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,58.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 3,
                 "Mnth": "Sep 22",
                 "name": "Projet RE-ENROBAGE DU GAZODUC GZ2 Ø 40’’",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,1,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,100.00,0.00"
             }, {
                 "id": 3,
                 "Mnth": "Sep 22",
                 "name": "Projet Réseau de Collecte Ain T’sila – PETROFAC,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,2,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,50.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 3,
                 "Mnth": "Sep 22",
                 "name": "Projet Réseau de collectes TNK – SH EPM,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,3,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,43.50,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 3,
                 "Mnth": "Sep 22",
                 "name": "Projet Réseaux de Collecte Tinrhert – SH EPM",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "1,0,1,2,1,1,0,3,0,0",
                 "avgc": "10.00,10.00,10.00,6.50,10.00,10.00,10.00,10.00,10.00,10.00"
             }, {
                 "id": 3,
                 "Mnth": "Sep 22",
                 "name": "Projet UDEM_Eltaref",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 3,
                 "Mnth": "Sep 22",
                 "name": "Réalisation d'un Bac 5000 M3 Hassi ILLATO",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "1,1,0,0,0,1,0,0,0,0",
                 "avgc": "22.50,25.00,0.00,0.00,0.00,25.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 3,
                 "Mnth": "Sep 22",
                 "name": "Réalisation en EPC d’une station de pompes multiphasiques à Rhourde Chegga (RDC) Hassi Messaoud",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "1,1,1,0,0,0,1,0,0,0",
                 "avgc": "10.00,5.60,10.00,10.00,10.00,10.00,10.00,10.00,10.00,10.00"
             }, {
                 "id": 3,
                 "Mnth": "Sep 22",
                 "name": "Siège",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,1,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,100.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 3,
                 "Mnth": "Sep 22",
                 "name": "UO HRM",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 4,
                 "Mnth": "Oct 22",
                 "name": "Entreprise",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 4,
                 "Mnth": "Oct 22",
                 "name": "Projet Construction bac 1500 m3 – Ait El Kheir,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 4,
                 "Mnth": "Oct 22",
                 "name": "Projet RE-ENROBAGE DU GAZODUC GZ2 Ø 40’’",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 4,
                 "Mnth": "Oct 22",
                 "name": "Projet Réseau de Collecte Ain T’sila – PETROFAC,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,1,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,20.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 4,
                 "Mnth": "Oct 22",
                 "name": "Projet Réseau de collectes TNK – SH EPM,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 4,
                 "Mnth": "Oct 22",
                 "name": "Projet Réseaux de Collecte Tinrhert – SH EPM",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "2,1,1,0,2,1,0,0,0,0",
                 "avgc": "10.00,10.00,9.00,0.00,10.00,10.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 4,
                 "Mnth": "Oct 22",
                 "name": "Projet UDEM_Eltaref",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 4,
                 "Mnth": "Oct 22",
                 "name": "Réalisation d'un Bac 5000 M3 Hassi ILLATO",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "1,0,5,0,0,0,0,0,0,0",
                 "avgc": "25.00,0.00,20.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 4,
                 "Mnth": "Oct 22",
                 "name": "Réalisation en EPC d’une station de pompes multiphasiques à Rhourde Chegga (RDC) Hassi Messaoud",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "1,0,1,0,0,0,0,0,0,0",
                 "avgc": "5.50,10.00,10.00,0.00,0.00,0.00,10.00,0.00,0.00,0.00"
             }, {
                 "id": 4,
                 "Mnth": "Oct 22",
                 "name": "Siège",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 4,
                 "Mnth": "Oct 22",
                 "name": "UO HRM",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 5,
                 "Mnth": "Nov 22",
                 "name": "Entreprise",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 5,
                 "Mnth": "Nov 22",
                 "name": "Projet Construction bac 1500 m3 – Ait El Kheir,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 5,
                 "Mnth": "Nov 22",
                 "name": "Projet RE-ENROBAGE DU GAZODUC GZ2 Ø 40’’",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 5,
                 "Mnth": "Nov 22",
                 "name": "Projet Réseau de Collecte Ain T’sila – PETROFAC,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,1,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,20.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 5,
                 "Mnth": "Nov 22",
                 "name": "Projet Réseau de collectes TNK – SH EPM,",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 5,
                 "Mnth": "Nov 22",
                 "name": "Projet Réseaux de Collecte Tinrhert – SH EPM",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "2,1,1,0,2,1,0,0,0,0",
                 "avgc": "10.00,10.00,9.00,0.00,10.00,10.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 5,
                 "Mnth": "Nov 22",
                 "name": "Projet UDEM_Eltaref",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 5,
                 "Mnth": "Nov 22",
                 "name": "Réalisation d'un Bac 5000 M3 Hassi ILLATO",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "1,0,6,0,0,0,0,0,0,0",
                 "avgc": "25.00,0.00,20.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 5,
                 "Mnth": "Nov 22",
                 "name": "Réalisation en EPC d’une station de pompes multiphasiques à Rhourde Chegga (RDC) Hassi Messaoud",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "3,3,1,0,0,0,1,0,0,0",
                 "avgc": "5.80,10.00,10.00,0.00,0.00,0.00,10.00,0.00,0.00,0.00"
             }, {
                 "id": 5,
                 "Mnth": "Nov 22",
                 "name": "Siège",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }, {
                 "id": 5,
                 "Mnth": "Nov 22",
                 "name": "UO HRM",
                 "cat": "\"COMMUNICATIONS\",\"COST\",\"INTEGRATION\",\"PROCUREMENT\",\"QUALITY\",\"RESOURCE\",\"RISK\",\"SCHEDULE\",\"SCOPE\",\"STAKEHOLDER\"",
                 "data": "0,0,0,0,0,0,0,0,0,0",
                 "avgc": "0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00"
             }];
             var pg_out = [];
        
             const jsn = JSON.parse(cp_json_cl);


             let series = [];
             let series_hm = [];
             let series_rdr = [];
             let data_cum = [];
             let categories = [];
             let yaxis = [];
             let dropShadow = [];
             let legend = [];
             let target = [];
             let points_ann = [];
             let sn = '';
             let dta = '';
             let myname = '';
             var flt_ser = [];
             legend = {
                 show: true,
                 showForSingleSeries: false,
                 showForNullSeries: true,
                 showForZeroSeries: true,
                 position: 'bottom',
                 horizontalAlign: 'left',
                 floating: false,
                 fontSize: '14px',
                 fontFamily: 'Helvetica, Arial',
                 fontWeight: 400,
                 formatter: undefined,
                 inverseOrder: false,
                 width: undefined,
                 height: undefined,
                 tooltipHoverFormatter: undefined,
                 customLegendItems: [],
                 offsetX: 0,
                 offsetY: 0,
                 labels: {
                     colors: undefined,
                     useSeriesColors: false
                 },
                 markers: {
                     width: 12,
                     height: 12,
                     strokeWidth: 0,
                     strokeColor: '#fff',
                     fillColors: undefined,
                     radius: 12,
                     customHTML: undefined,
                     onClick: undefined,
                     offsetX: 0,
                     offsetY: 0
                 },
                 itemMargin: {
                     horizontal: 5,
                     vertical: 0
                 },
                 onItemClick: {
                     toggleDataSeries: true
                 },
                 onItemHover: {
                     highlightDataSeries: true
                 },
             }

             let img_gd = "https://upload.wikimedia.org/wikipedia/commons/4/42/Pictogram_voting_move_light_green.svg";
             let img_bd = "https://upload.wikimedia.org/wikipedia/commons/c/c8/Animated.png";
             function generateData() {
                 var i = 0;
                 var series = [];
                 while (i < jsn.length) {
                     var x = jsn[i].name;
                     var y =
                      JSON.parse('[' + jsn[i].data + ']');

                     series.push({
                         x: x,
                         y: y
                     });
                     i++;
                 }
                 return series;
             }
             for (let x = 0; x < jsn.length; x++) {
                 if (jsn[x].name != "– SH EPM") {
                     series.push({
                         name: jsn[x].name,//JSON.parse('["' + jsn[x].name + '"]'),
                         data: JSON.parse('[' + jsn[x].data + ']'),//[x].data,//JSON.parse(jsn[x].avg_c)
                         type: 'bar',
                         fill: {
                             colors: undefined,
                             opacity: 0.35,
                             type: 'solid',
                             gradient: {
                                 shade: 'dark',
                                 type: "horizontal",
                                 shadeIntensity: 0.5,
                                 gradientToColors: undefined,
                                 inverseColors: true,
                                 opacityFrom: 1,
                                 opacityTo: 1,
                                 stops: [0, 50, 100],
                                 colorStops: []
                             },
                             image: {
                                 src: ["/img/pngegg.png"],
                                 width: undefined,
                                 height: JSON.parse('[' + jsn[x].data + ']')
                             },
                             pattern: {
                                 style: 'verticalLines',
                                 width: 6,
                                 height: 6,
                                 strokeWidth: 2,
                             },
                         }


                     });
                     series_rdr.push({
                         name: jsn[x].name,//JSON.parse('["' + jsn[x].name + '"]'),
                         data: JSON.parse('[' + jsn[x].avgc + ']'),//[x].data,//JSON.parse(jsn[x].avg_c)


                     });
                     series_hm.push({
                         name: JSON.parse('['+jsn[0].cat+']'),//JSON.parse('["' + jsn[x].name + '"]'),
                         data: generateData(),//JSON.parse('[' + jsn[x].data + ']'),//[x].data,//JSON.parse(jsn[x].avg_c)
                       
                      


                     });
                     data_cum.push({
                         name: jsn[x].name,//JSON.parse('["' + jsn[x].name + '"]'),
                         data: JSON.parse('[' + jsn[x].act_cum + ']'),//[x].data,//JSON.parse(jsn[x].avg_c)
                         //type: 'line',
                         seriesIndex: x,
                         seriesName: jsn[x].name
                     });
                     target.push({
                         function() { return 16 }
                     });
                     categories = JSON.parse('[' + (jsn[x]).cat + ']')
                     dropShadow.push({

                     });
                     yaxis = {
                         //max: (max) => {
                         //    max = Math.max(...options["series"][4]["data"]);
                         //    console.log("Max:", max);
                         //    return max;
                         //},
                         labels: {
                             style: {
                                 colors: [],
                                 fontSize: '18px',
                                 fontFamily: localStorage.getItem('fnt'),
                                 fontWeight: 400,
                                 cssClass: 'apexcharts-yaxis-label',
                             },
                         },
                         seriesName: jsn[x].name,
                         opposite: false,
                         show: true,

                     };
                     for (let k = 0; k < categories.length ; k++) {
                         points_ann.push({

                             x: JSON.parse('[' + (jsn[x]).cat + ']')[k],
                             y: JSON.parse('[' + jsn[x].act_cum + ']')[k],
                             image: {
                                 path: JSON.parse('[' + jsn[x].act_cum + ']')[k] > 15 ? img_gd : img_bd,

                                 width: undefined,
                                 height: undefined,
                                 offsetX: 0,
                                 offsetY: 0
                             }

                         });
                     }

                 }
             }

            
             let colors = []

             var tr = false

             var lbl_x

             var options = {

                 legend: {
                     show:false
                 },
                 theme: {
                     mode: 'light',
                     palette: JSON.parse('[' + (cp_color_array) + ']'),
                     monochrome: {
                         enabled: false,
                         color: '#255aee',
                         shadeTo: 'light',
                         shadeIntensity: 0.65
                     },
                 },
                 colors: JSON.parse('[' + (cp_color_array) + ']'),//['#4d3a96', '#4576b5', '#FFFF00', '#808000', '#00FF00', '#008000', '#00FFFF', '#008080', '#0000FF', '#000080', '#FF00FF', '#800080', '#808080'],
                 series: series,
                 fill: {
                     colors: JSON.parse('[' + (cp_color_array) + ']'),
                     opacity: 0.7,
                     type: 'gradient',
                     gradient: {
                         shade: 'dark',
                         type: "vertical",
                         shadeIntensity: 0.5,
                         gradientToColors: undefined,
                         inverseColors: false,
                         opacityFrom: 1,
                         opacityTo: 0,
                         stops: [0,  100],
                         colorStops: []
                     },
                     image: {
                         src: ["/img/pngegg.png"],// [],
                         width: undefined,
                         height: [2, 4, 8, 6, 3, 97, 2, 45, 56, 75, 33],//JSON.parse('[' + jsn[1].data + ']')
                     },
                     pattern: {
                         style: 'verticalLines',
                         width: 6,
                         height: 6,
                         strokeWidth: 1,
                         opacity: 0.4
                     },
                 },
                 chart: {
                     events: {
                         mounted: function (config) {
                             $('#echart_').hide();
                             $('#echart_1').hide();
                             $('#container_echart').hide();

                         },
                         legendClick: function (chartContext, seriesIndex, config) {
                             //console.log('seriesIndex', config.seriesIndex);
                             //console.log('dataPointIndex', config.dataPointIndex);
                         },
                         dataPointSelection:
                                   function (event, chartContext, config, w, seriesIndex) {
                                       lbl_x = config.w.globals.categoryLabels[config.dataPointIndex]
                                       $('#echart_').show();
                                       $('#echart_1').hide();
                                       $('#container_echart').hide();
                                       var txt3 = document.createElement("div");   // Create with DOM
                                       txt3.id = "pie_chart";
                                       console.log(config)
                                       let jsnd = []
                                       let sm = []
                                       jsnd = config.w.config.series
                                       console.log(jsnd)
                                       var arrNames = [];
                                       var lbls = [];
                                       Object.keys(jsnd).forEach(function (key) {
                                           //get the value of name
                                           if (key < jsn.length) {
                                               var val = jsnd[key]["name"];
                                               var leb = jsnd[key]["data"][config.dataPointIndex];

                                               //push the name string in the array
                                               arrNames.push(val);
                                               lbls.push(leb);
                                           }
                                       });
                                       var lbls_avg = [];
                                       Object.keys(jsn).forEach(function (key) {
                                           //get the value of name
                                           if (key < jsn.length) {
                                               var val = jsn[key]["name"];
                                               var leb1 = (jsn[key]["avgc"]);
                                               console.log((jsn[key]["avgc"]))
                                               //push the name string in the array
                                               arrNames.push(val);
                                               lbls_avg.push(leb1);
                                           }
                                       });
                                       //console.log(arrNames[config.dataPointIndex]);

                                       sm += jsn.reduce(function (s, a) {
                                           return s, a.data[config.dataPointIndex] + ',';
                                       }, 0);


                                       //$("#columnchart").append(txt3),
                                       //$("#pie_chart").dialog({
                                       //    title: "Pie Chart",
                                       //    autoOpen: false,
                                       //    height: 800,
                                       //    width: 1200,
                                       //    classes: {
                                       //        "ui-dialog": "highlight"
                                       //    },
                                       //    position: { my: "center", at: "center" },
                                       //    //show: {
                                       //    //    effect: "blind",
                                       //    //    duration: 1000
                                       //    //},
                                       //    hide: {
                                       //        effect: "explode",
                                       //        duration: 600
                                       //    },
                                       //    modal: false,
                                       //    buttons: [

                                       //                   {
                                       //                       text: "Close",
                                       //                       "class": 'btn btn-warning',
                                       //                       click: function () {


                                       //                           $(this).dialog("close");
                                       //                           //eval(document.getElementById('columnchrt').innerHTML);
                                       //                       }
                                       //                   },
                                       //    ]
                                       //})
                                       //$("#pie_chart").dialog("open");
                                       var options_p = {

                                           series: lbls,//series[config.dataPointIndex].data,
                                           labels: arrNames,// [JSON.stringify(series[config.dataPointIndex].name)],
                                           //colors: JSON.parse('[' + (cp_color_array) + ']'),
                                           chart: {
                                               //width: undefined,
                                               //height:undefined,
                                               toolbar: {
                                                   show: true,
                                                   offsetX: 0,
                                                   offsetY: 0,
                                                   tools: {
                                                       download: true,
                                                       selection: true,
                                                       zoom: true,
                                                       zoomin: true,
                                                       zoomout: true,
                                                       pan: true,
                                                       reset: true | '<img src="/static/icons/reset.png" width="20">',
                                                       customIcons: []
                                                   },
                                                   export: {
                                                       csv: {
                                                           filename: undefined,
                                                           columnDelimiter: ',',
                                                           headerCategory: 'category',
                                                           headerValue: 'value',
                                                           dateFormatter(timestamp) {
                                                               return new Date(timestamp).toDateString()
                                                           }
                                                       },
                                                       svg: {
                                                           filename: undefined,
                                                       },
                                                       png: {
                                                           filename: undefined,
                                                       }
                                                   },
                                                   autoSelected: 'zoom'
                                               },
                                               type: 'donut',
                                               events: {
                                                   dataPointSelection:
                                       function (event, chartContext, config, w, seriesIndex) {
                                           console.log(lbl_x)
                                           for (let pg = 0; pg < pg_json.length; pg++) {
                                               if (pg_json[pg].Mnth === lbl_x && pg_json[pg].name === config.w.config.labels[config.dataPointIndex]) {
                                                   pg_out = pg_json[pg]
                                               }
                                           }

                                           console.log(pg_json)
                                           console.log(pg_out)
                                           console.log(JSON.parse('[' + pg_out.data + ']'))
                                           console.log(config)
                                           if ($('#echart_1').is(":hidden")) {
                                               $('#echart_1').show()
                                           } else {
                                               $('#echart_1').hide()
                                               $('#container_echart').hide()
                                           }
                                           var options_rdr = {
                                               series: [{
                                                   name: config.w.config.labels[config.dataPointIndex],
                                                   data: JSON.parse('[' + pg_out.data + ']'),
                                               }],
                                               chart: {
                                                   height: 350,
                                                   type: 'radar',
                                               },
                                               title: {
                                                   text: config.w.config.labels[config.dataPointIndex] + ' Month: ' + lbl_x + ' - Radar Chart'
                                               },
                                               xaxis: {
                                                   categories: JSON.parse('[' + pg_out.cat + ']'),
                                               }
                                           };
                                           var options_gr_don = {
                                               series: JSON.parse('[' + pg_out.data + ']'),
                                               labels: JSON.parse('[' + pg_out.cat + ']'),
                                               chart: {
                                                   width: "100%",
                                                   type: 'donut',
                                                   events: {
                                                       dataPointSelection:
                                           function (event, chartContext, config, w, seriesIndex) {

                                               if ($('#container_echart').is(":hidden")) {
                                                   $('#container_echart').show();
                                               } else {
                                                   $('#container_echart').hide();
                                               }


                                           },
                                                   }
                                               },
                                               plotOptions: {
                                                   pie: {
                                                       startAngle: -90,
                                                       endAngle: 270
                                                   }
                                               },
                                               dataLabels: {
                                                   enabled: true,
                                                   formatter(val, opts) {
                                                       const name = opts.w.globals.labels[opts.seriesIndex]
                                                       return [name, val.toFixed(1) + '%']
                                                   }
                                               },
                                               fill: {
                                                   type: 'gradient',
                                               },
                                               legend: {
                                                   show: false,
                                                   formatter: function (val, opts) {
                                                       return val + " - " + opts.w.globals.series[opts.seriesIndex]
                                                   }
                                               },
                                               title: {
                                                   text: config.w.config.labels[config.dataPointIndex] + ' \nMonth: ' + lbl_x + ' - Knowledge Area Wise'
                                               },
                                               responsive: [{
                                                   breakpoint: 480,
                                                   options: {
                                                       chart: {
                                                           width: 200
                                                       },
                                                       legend: {
                                                           position: 'bottom'
                                                       }
                                                   }
                                               }]
                                           };
                                           var options_polar = {
                                               series: JSON.parse('[' + pg_out.data + ']'),
                                               labels: JSON.parse('[' + pg_out.cat + ']'),
                                               legend: {
                                                   show: false
                                               },
                                               chart: {
                                                   type: 'polarArea',
                                                   events: {
                                                       dataPointSelection:
                                           function (event, chartContext, config, w, seriesIndex) {

                                               //$('#echart_').hide();
                                               $('#container_echart').show()

                                           },
                                                   }
                                               },
                                               stroke: {
                                                   colors: config.w.config.colors
                                               },
                                               fill: {
                                                   colors: config.w.config.colors,
                                               },
                                               responsive: [{
                                                   breakpoint: 480,
                                                   options: {
                                                       chart: {
                                                           width: 200
                                                       },
                                                       legend: {
                                                           position: 'bottom'
                                                       }
                                                   }
                                               }],
                                               dataLabels: {
                                                   formatter(val, opts) {
                                                       const name = opts.w.globals.labels[opts.seriesIndex]
                                                       return [name, val.toFixed(1) + '%']
                                                   }
                                               },
                                               tooltip: {
                                                   enabled: true,
                                                   fillSeriesColor: true
                                               },
                                               colors: config.w.config.colors
                                           };
                                           var chart_a = new ApexCharts(document.querySelector("#echart_1"), options_gr_don);
                                           chart_a.render();
                                           window.dispatchEvent(new Event('resize'));
                                       }
                                               },
                                           },
                                           plotOptions: {
                                               pie: {
                                                   startAngle: -90,
                                                   endAngle: 270
                                               }
                                           },
                                           dataLabels: {
                                               enabled: true,
                                               style: {
                                                   fontSize: '18px',
                                                   fontFamily: localStorage.getItem('fnt'),
                                                   //fontWeight: 'bold',
                                                   // colors: undefined
                                               }
                                           },
                                           fill: {
                                               type: 'gradient',
                                           },
                                           tooltip: {
                                               enabled: true,
                                               fillSeriesColor: true
                                           },
                                           colors: config.w.config.colors,
                                           legend: {
                                               show: false,
                                               colors: [],
                                               formatter: function (val, opts) {
                                                   return val + " - " + opts.w.globals.series[opts.seriesIndex]
                                               }
                                           },
                                           title: {
                                               text: 'Camparaison by Entity Month: ' + config.w.globals.categoryLabels[config.dataPointIndex] + ' (Actions Planned (Nos.))'
                                           },

                                       };
                                       var options_avg = {

                                           series: lbls_avg,//series[config.dataPointIndex].data,
                                           labels: arrNames,// [JSON.stringify(series[config.dataPointIndex].name)],
                                           //colors: JSON.parse('[' + (cp_color_array) + ']'),
                                           chart: {
                                               //width: undefined,
                                               //height:undefined,
                                               type: 'donut',
                                           },
                                           plotOptions: {
                                               pie: {
                                                   startAngle: -90,
                                                   endAngle: 270
                                               }
                                           },
                                           dataLabels: {
                                               enabled: true,
                                               style: {
                                                   fontSize: '18px',
                                                   fontFamily: localStorage.getItem('fnt'),
                                                   //fontWeight: 'bold',
                                                   // colors: undefined
                                               },
                                           },
                                           fill: {
                                               colors: config.w.config.colors,//JSON.parse('[' + (cp_color_array) + ']'),

                                           },
                                           //legend:legend,
                                           legend: {
                                               show: false,
                                               colors: [],
                                               formatter: function (val, opts) {
                                                   return val + " - " + opts.w.globals.series[opts.seriesIndex]
                                               }
                                           },
                                           title: {
                                               text: 'Comparaison by Entity Month: ' + config.w.globals.categoryLabels[config.dataPointIndex]
                                           },

                                       };

                                       var chart = new ApexCharts(document.querySelector("#echart_"), options_p);

                                       chart.render().then(() => {
                                           $('#echart_1').hide();
                                       });
                                       window.dispatchEvent(new Event('resize'));
                                       var chart_avg = new ApexCharts(document.querySelector("#echart_1"), options_avg);

                                       chart_avg.render();
                                   }
                     },
                     id: 'mychart',
                     dropShadow: {
                         enabled: true,
                         color: "#000",//JSON.parse('[' + (cp_color_array) + ']'),//"#000",
                         top: 5,
                         left: 5,
                         blur: 5,
                         ////    (max) => {
                         ////    max = Math.max(...options["series"][x]["data"]);
                         ////    console.log("Max:", max);
                         ////    return max;
                         ////},
                         opacity: 0.35,
                         //enabled: true,
                         //blur: 5,
                         //opacity: .45,
                         //colors: JSON.parse('[' + (cp_color_array) + ']')
                     },
                     height: 550,
                     stacked: true,
                     group: 'chrt_a',
                     toolbar: {
                         tools: {
                             download: '<img src="https://upload.wikimedia.org/wikipedia/commons/9/9d/Circle-icons-download.svg"; width="20px";height="20px"/>',
                             selection: false,
                             zoom: true,
                             zoomin: true,
                             zoomout: true,
                             pan: true,
                             reset: true,
                             customIcons: [
                             {
                                 icon: '<span style="margin:"20px""><img src="https://upload.wikimedia.org/wikipedia/commons/d/de/Blue_-_Squared_-_Delete_icon_%28Wikiproject_icons%29.svg"; class="imgpadding"/></span>',
                                 class: 'custom-icon',

                                 click: function (chartContext) {
                                     //chart1.clearAnnotations();
                                     localStorage.setItem("param_ann", '{"X":"NA","Y":0,"text":""},');

                                     //eval(document.getElementById('columnchrt').innerHTML);
                                     var yann = []
                                     var xann = []
                                     var pann = []
                                     chartContext.updateOptions({
                                         annotations: {
                                             yaxis: yann,
                                             xaxis: xann,
                                             points: pann

                                         },
                                     });
                                     alert(" Annotations Cleared");
                                 },
                                 width: 7,
                                 height: 7,
                                 padding: 2,

                                 appendTo: 'left',
                                 title: 'Clear Annotations',

                             },  //Clear annotations

                             {
                                 id: 'download_annotations_to_xlsx',
                                 icon: '<img src="https://upload.wikimedia.org/wikipedia/commons/3/34/Microsoft_Office_Excel_%282019%E2%80%93present%29.svg"; class="imgpadding"/>',
                                 class: 'custom-icon',

                                 click: function () {
                                     //chart1.update();
                                     try {
                                         filename = 'reports.xlsx';
                                         data = param_ann;
                                         var ws = XLSX.utils.json_to_sheet(data);
                                         var wb = XLSX.utils.book_new();
                                         XLSX.utils.book_append_sheet(wb, ws, "People");
                                         XLSX.writeFile(wb, filename);
                                     }
                                     catch (ex) {
                                         alert(ex)
                                     }
                                     //alert("Annotations Downlaoded!")
                                 },
                                 width: 7,
                                 height: 7,
                                 padding: 2,
                                 appendTo: 'left',

                                 title: 'Export Annotations to XLSX file',

                             }, //Export Annotations to XLSX file
                             {
                                 id: 'to_xlsx',
                                 icon: '<img src="https://upload.wikimedia.org/wikipedia/commons/4/4b/Bw-fullscreen.svg"; class="imgpadding"/>',
                                 class: 'custom-icon',

                                 click:
                                     function (chartContext) {


                                         var chrt1 = document.getElementById('#radarchart');
                                         var chrtline = document.getElementById('#linechart');
                                         var chrtclm = document.getElementById('columnchart');

                                  
                                       
                                        
                                         $('#frame').height(400);
                                         $("#div_principal").append(chrtclm);
                                         $("#graph_div").append(chrtline);
                                         $("#graph_div").append(document.getElementById('frame'));
                                         $('#columnchart').height(1500)

                                         chartContext.updateOptions({
                                             chart: {
                                                 height: 1500,
                                                 fontSize: '40px'
                                             },
                                             dataLabels: {
                                                 enabled: true,
                                                 formatter: function (val, index) {
                                                     return val;
                                                 },
                                                 style: {
                                                     fontSize: "40px",
                                                     fontFamily: "Helvetica, Arial, sans-serif",
                                                     fontWeight: "bold"
                                                 },
                                                 offsetY: -10
                                             },
                                             legend: {
                                                 show: true,
                                                 horizontalAlign: 'left',
                                             },
                                                                                 
                                         });
                                         window.dispatchEvent(new Event('resize'));
                                         var chart1 = new ApexCharts(document.getElementById("#linechart"), options_line);


                                         chart1.render()
                                       
                                         chart1.appendSeries({
                                         
                                             name: 'Target',
                                             data: [15, 15, 15, 15, 15],
                                             type: 'line',
                                             color: 'red'

                                         });
                                       









                                         
                                     }
                                 ,
                                 width: 7,
                                 height: 7,
                                 padding: 2,
                                 appendTo: 'left',
                                 title: 'Enlarge Chart',
                             },//Enlarge Chart
                             {
                                 id: 'to_xlsx',
                                 icon: '<img src="https://upload.wikimedia.org/wikipedia/commons/f/f3/Bw-exit-fullscreen.svg"; class="imgpadding"/>',// src="https://upload.wikimedia.org/wikipedia/commons/b/b4/Icons8_flat_delete_database.svg">',
                                 class: 'custom-icon',

                                 click: function (chartContext) {


                                    
                                     var chrtline = document.getElementById('#linechart');
                                     var chrtclm = document.getElementById('columnchart');
                                     $("#graph_div").append(chrtclm)
                                     $("#columnchart").after(chrtline);


                                     chartContext.updateOptions({
                                         chart: {
                                             height: 350,
                                             fontSize: '18px'
                                         },
                                         dataLabels: {
                                             enabled: true,
                                             formatter: function (val, index) {
                                                 return val;
                                             },
                                             style: {
                                                 fontSize: "16px",
                                                 fontFamily: "Helvetica, Arial, sans-serif",
                                                 fontWeight: "bold"
                                             },
                                             offsetY: -10
                                         },
                                         legend: {
                                             show: false,
                                             horizontalAlign: 'left',
                                         },

                                       
                                     });

                                     $("#div_principal").append($('#frame'));
                                     $('#frame').height(1400);
                                     $('#columnchart').height(350)
                                     window.dispatchEvent(new Event('resize'));


                                 },
                                 width: 7,
                                 height: 7,
                                 padding: 2,
                                 title: 'Shrink Chart',
                                 appendTo: 'left'
                             },//shrink chart
                       
                          
                           

                            
                             {
                                 id: 'btn_help',
                                 icon: '<svg xmlns="http://www.w3.org/2000/svg" width="25" height="25" fill="currentColor" class="bi bi-question-circle-fill imgpadding" viewBox="0 0 16 16">' +
             '<path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0zM5.496 6.033h.825c.138 0 .248-.113.266-.25.09-.656.54-1.134 1.342-1.134.686 0 1.314.343 1.314 1.168 0 .635-.374.927-.965 1.371-.673.489-1.206 1.06-1.168 1.987l.003.217a.25.25 0 0 0 .25.246h.811a.25.25 0 0 0 .25-.25v-.105c0-.718.273-.927 1.01-1.486.609-.463 1.244-.977 1.244-2.056 0-1.511-1.276-2.241-2.673-2.241-1.267 0-2.655.59-2.75 2.286a.237.237 0 0 0 .241.247zm2.325 6.443c.61 0 1.029-.394 1.029-.927 0-.552-.42-.94-1.029-.94-.584 0-1.009.388-1.009.94 0 .533.425.927 1.01.927z"/>' +
             '</svg>',
                                 //class: 'btn btn-secondary',

                                 title: "Help",
                                 //"class": 'btn btn-primary',
                                 click: function (chartContext) {
                                     alert('help btn clicked')

                                     var txt3 = document.createElement("div");   // Create with DOM
                                     txt3.id = "dial_div";

                                     $("#columnchart").append(txt3),
                                 $("#dial_div").dialog({
                                     title: "Help",
                                     autoOpen: false,
                                     height: 800,
                                     width: 1200,
                                     classes: {
                                         "ui-dialog": "highlight"
                                     },
                                     position: { my: "center", at: "center" },
                                     //show: {
                                     //    effect: "blind",
                                     //    duration: 1000
                                     //},
                                     hide: {
                                         effect: "explode",
                                         duration: 600
                                     },
                                     modal: false,
                                     buttons: [

                                                    {
                                                        text: "Close",
                                                        "class": 'btn btn-warning',
                                                        click: function () {


                                                            $(this).dialog("close");
                                                            //eval(document.getElementById('columnchrt').innerHTML);
                                                        }
                                                    },
                                     ]
                                 })
                                     $("#dial_div").dialog("open");
                                     txt3.innerHTML = "HELP TEXT GOES HERE"
                                     //$("#columnchart").after(txt3);
                                 }



                             },//help
                             ],

                         },
                         offsetX: -300
                     },

                     zoom: {
                         enabled: true
                     },
                     foreColor: localStorage.getItem('frc'),
                    
                     background: 'url()',
                     opacity: 0.99,
                 },
                 responsive: [{
                     breakpoint: 480,
                     options: {
                         legend: {
                             position: 'right',
                             offsetX: -10,
                             offsetY: 0
                         }
                     }
                 }],
                 plotOptions: {
                     bar:
                         {
                             horizontal: false,
                             borderRadius: 20,
                             dataLabels: {
                                 total: {
                                     enabled: true,
                                     style: {
                                         fontSize: '18px',
                                         fontWeight: 900,
                                         fontFamily: localStorage.getItem('fnt')
                                     },
                                     offsetY: -20
                                 },
                                 style: {
                                     fontSize: '18px',
                                     fontWeight: 400
                                 }

                             }
                         }
                 },
                 xaxis: {
                     //crosshairs: {
                     //    fill: {
                     //        type: 'gradient',
                     //        gradient: {
                     //            colorFrom: localStorage.getItem('bck'),
                     //            colorTo: localStorage.getItem('frc'),
                     //            stops: [0, 100],
                     //            opacityFrom: 0.4,
                     //            opacityTo: 0.5,
                     //        }
                     //    }
                     //},
                     labels: {
                         show: true,
                         //rotate: 0,
                         //rotateAlways: true,
                         hideOverlappingLabels: true,
                         showDuplicates: false,
                         trim: false,
                         minHeight: undefined,
                         //maxHeight: 120,
                         style: {
                             colors: [],
                             fontSize: '18px',
                             fontFamily: localStorage.getItem('fnt'),
                             fontWeight: 400,
                             cssClass: 'apexcharts-xaxis-label',
                         },
                         offsetX: 0,
                         offsetY: 2,
                         format: undefined,
                         formatter: undefined,

                     },
                     type: 'string',
                     categories: categories,// ['01/01/2011 GMT', '01/02/2011 GMT', '01/03/2011 GMT', '01/04/2011 GMT','01/05/2011 GMT', '01/06/2011 GMT'],
                 },

                 gradient: {
                     shade: 'dark',
                     type: "horizontal",
                     shadeIntensity: 0.5,
                     gradientToColors: undefined, // optional, if not defined - uses the shades of same color in series
                     inverseColors: true,
                     opacityFrom: 1,
                     opacityTo: 1,
                     stops: [0, 50, 100],
                     colorStops: JSON.parse('[' + (cp_color_array) + ']')
                 },

                 tooltip: {
                     enabled: true,
                     //enabledOnSeries: undefined,
                     shared: false,
                     followCursor: true,
                     intersect: false,
                     inverseOrder: false,
                     custom: undefined,
                     fillSeriesColor: true,
                     theme: false,
                     style: {
                         fontSize: '18px',
                         fontFamily: localStorage.getItem('fnt'),
                         fontColor: localStorage.getItem('frc'),
                         backgroundColor: localStorage.getItem('bck')

                     },
                     y: {
                         formatter: function (value, options) {
                             return options.seriesIndex;
                         }
                     }
                 },
                 dataLabels: {
                     enabled: true,
                     enabledOnSeries: undefined,
                     formatter: function (val, opts) {
                         return val
                     },
                     textAnchor: 'middle',
                     distributed: false,
                     offsetX: 0,
                     offsetY: 0,
                     style: {
                         fontSize: '18px',
                         fontFamily: localStorage.getItem('frc'),
                         fontWeight: 'bold',
                         colors: JSON.parse('[' + (cp_color_array) + ']'),
                         backdropcolor: JSON.parse('[' + (cp_color_array) + ']')
                     },
                     background: {
                         enabled: true,
                         foreColor: '#fff',
                         align: 'middle',
                         padding: 4,
                         borderRadius: 2,
                         borderWidth: 1,
                         borderColor: '#fff',
                         opacity: 0.9,
                         dropShadow: {
                             enabled: false,
                             top: 1,
                             left: 1,
                             blur: 1,
                             color: '#000',
                             opacity: 0.45
                         }
                     },
                     dropShadow: {
                         enabled: false,
                         top: 1,
                         left: 1,
                         blur: 1,
                         color: '#000',
                         opacity: 0.45
                     }
                 }
             };

             var options_add = {
                 theme: {
                     mode: 'dark',
                     palette: JSON.parse('[' + (cp_color_array) + ']'),
                     monochrome: {
                         enabled: false,
                         colors: JSON.parse('[' + (cp_color_array) + ']'),
                         shadeTo: 'light',
                         shadeIntensity: 0.65
                     },
                 },
                 chart: {
                     height: 550,
                     type: "line",
                     stacked: false
                 },
                 dataLabels: {
                     enabled: false
                 },
                 colors: JSON.parse('[' + (cp_color_array) + ']'),
                 series:
                     series,
                 //    [
                 //  {
                 //      name: "Series A",
                 //      data: [1.4, 2, 2.5, 1.5, 2.5, 2.8, 3.8, 4.6]
                 //  },
                 //  {
                 //      name: "Series B",
                 //      data: [20, 29, 37, 36, 44, 45, 50, 58]
                 //  }
                 //],
                 stroke: {
                     width: [4, 4]
                 },
                 plotOptions: {
                     bar: {
                         columnWidth: "20%"
                     }
                 },
                 xaxis: {
                     categories: categories,// [2009, 2010, 2011, 2012, 2013, 2014, 2015, 2016]
                 },
                 yaxis: [
                   {
                       axisTicks: {
                           show: true
                       },
                       axisBorder: {
                           show: true,
                           color: "#FF1654"
                       },
                       labels: {
                           style: {
                               colors: "#FF1654"
                           }
                       },
                       title: {
                           text: "Series A",
                           style: {
                               color: "#FF1654"
                           }
                       }
                   },
                   {
                       opposite: true,
                       axisTicks: {
                           show: true
                       },
                       axisBorder: {
                           show: true,
                           color: "#247BA0"
                       },
                       labels: {
                           style: {
                               colors: "#247BA0"
                           }
                       },
                       title: {
                           text: "Series B",
                           style: {
                               color: "#247BA0"
                           }
                       }
                   }
                 ],
                 tooltip: {
                     shared: false,
                     intersect: true,
                     x: {
                         show: false
                     }
                 },
                 legend: {
                     horizontalAlign: "left",
                     offsetX: 40
                 }
             };

             const el = document.querySelector("#columnchart");

             var chart2 = new ApexCharts(el, options);
             chart2.render().then(() => {
                 $('#echart_').hide();
                 let yx = []
                 let yx_1 = []
                 yx_1 = [{
                     labels: {
                         style: {
                             colors: [],
                             fontSize: '18px',
                             fontFamily: localStorage.getItem('fnt'),
                             fontWeight: 400,
                             cssClass: 'apexcharts-yaxis-label',
                         },
                     },
                     seriesName: 'cumulative',
                     opposite: true,

                 }]
                 let ser_pie = []
                 for (let j = 0; j < chart2.w.config.series.length - 1; j++) {

                     {

                         yx.push({
                             show: false,
                             labels: {
                                 style: {
                                     colors: [],
                                     fontSize: '18px',
                                     fontFamily: localStorage.getItem('fnt'),
                                     fontWeight: 400,
                                     cssClass: 'apexcharts-yaxis-label',
                                 },
                             },
                             seriesName: chart2.w.config.series[j].name,
                             opposite: false,

                             max: 30
                         })
                     }


                 }
                 chart2.updateOptions({

                     yaxis: yx.concat(yx_1)
                 });
                 //pie_chart








             });
             let dat = (JSON.stringify(series).replace('[', '')).replace(']', '');

             chart2.appendSeries({
                 //function() {
                 //    return {
                 //  series: [
                 //{
                 name: 'cumulative',
                 data: JSON.parse('[' + jsn[0].tot_act_cum + ']'),//[x].data,//JSON.parse(jsn[x].avg_c)
                 type: 'area',
                 //}],
                 //        yaxis:{
                 //            opposite:true
                 //}
                 //    }
                 //}

             });
           
             let username;
             //Linechart
             const img2 = "img/output-onlinepngtools.png";
             const img1 = "img/800px-Eo_circle_purple_arrow-down.svg.png";
             var param_ann;

             if (localStorage.getItem("param_ann") === null || localStorage.getItem("param_ann") === '[object Object],[object Object],[object Object],[object Object]') {
                 localStorage.setItem("param_ann", '{"X":"NA","Y":0,"text":""},')
             }
             else if (localStorage.getItem("param_ann").endsWith(',') === true) {
                 param_ann = JSON.parse('[' + localStorage.getItem("param_ann").slice(0, -1) + ']');
             }
             else {
                 param_ann = JSON.parse(localStorage.getItem("param_ann"));
             }
             var jsonObj = param_ann;
             function setUsername(id, y, newUsername) {
                 for (var i = 0; i < jsonObj.length; i++) {
                     if (jsonObj[i].X === id && jsonObj[i].Y === y) {
                         jsonObj[i].text = newUsername;
                         return;
                     }
                 }
             }



             let pan = [];
             let panx = [];
             let pany = [];
             function annotations_fnc(jsonstr) {
                 for (let l = 0; l < jsonstr.length; l++) {
                     if (jsonstr[l].X === "NA") {
                         pany.push({

                             y: JSON.parse(jsonstr[l].Y),
                             // y2: 15 - JSON.parse(param_ann[l].Y),
                             opacity: 0.45,
                             borderColor: "#00E396",
                             label: {
                                 borderColor: "#00E396",
                                 style: {
                                     color: "#fff",
                                     background: "#00E396",
                                     fontSize: '18px',
                                     fontFamily: localStorage.getItem('fnt'),
                                 },
                                 text: jsonstr[l].text,
                                 offsetY: 0,
                                 fontFamily: localStorage.getItem('fnt')
                             },
                             image: {
                                 path: JSON.parse(jsonstr[l].Y) > 15 ? img_gd : img_bd,

                                 width: undefined,
                                 height: undefined,
                                 offsetX: 0,
                                 offsetY: 0
                             }
                         });
                     }
                     else if (jsonstr[l].Y === "0") {
                         panx.push({
                             x: jsonstr[l].X,


                             strokeDashArray: 0,
                             borderColor: "#775DD0",
                             label: {
                                 borderColor: "#775DD0",
                                 style: {
                                     color: "#fff",
                                     background: "#775DD0",
                                     fontSize: '18px',
                                     fontFamily: localStorage.getItem('fnt'),
                                 },
                                 text: jsonstr[l].text,
                             }
                         });
                     }
                     else {
                         pan.push({
                             x: jsonstr[l].X,
                             y: JSON.parse(jsonstr[l].Y),

                             label: {
                                 borderColor: jsonstr[l].Y > 15 ? "#00E396" : "red",
                                 style: {
                                     color: JSON.parse(jsonstr[l].Y) > 15 ? "#000" : "#fff",
                                     background: JSON.parse(jsonstr[l].Y) > 15 ? "#00E396" : "red",
                                     fontSize: '18px',
                                     fontFamily: localStorage.getItem('fnt'),
                                     opacity: 0.5
                                 },
                                 text: jsonstr[l].text,
                                 offsetY: 0,

                             },
                             image: {
                                 path: JSON.parse(jsonstr[l].Y) > 15 ? img_gd : img_bd,

                                 width: undefined,
                                 height: undefined,
                                 offsetX: 0,
                                 offsetY: 0
                             }
                         });
                     }

                 }
             }
             annotations_fnc(param_ann);
             var options_line = {
                 theme: {
                     mode: 'light',
                     palette: JSON.parse('[' + (cp_color_array) + ']'),
                     monochrome: {
                         enabled: false,
                         color: '#255aee',
                         shadeTo: 'light',
                         shadeIntensity: 0.65
                     },
                 },
                 series: data_cum,
                 chart: {
                     animations: {
                         enabled: true,
                         easing: 'easeinout',
                         speed: 800,
                         animateGradually: {
                             enabled: true,
                             delay: 150
                         },
                         dynamicAnimation: {
                             enabled: true,
                             speed: 350
                         }
                     },
                     foreColor: localStorage.getItem('frc'),
                     selection: {
                         enabled: true,
                         type: 'xy',
                         fill: {
                             color: '#24292e',
                             opacity: 0.1
                         },
                         stroke: {
                             width: 1,
                             dashArray: 3,
                             color: '#24292e',
                             opacity: 0.4
                         },
                     },
                     id: "line_chrt_id",
                     height: 550,
                     background: 'transparent',
                     dropShadow: {
                         enabled: true,
                         top: 15,
                         left: 15,
                         blur: 15,
                         opacity: 0.45,
                         color: '#000'
                     },
                     group: 'chrt_a1',
                     toolbar: {
                         tools: {
                             download: '<img src="https://upload.wikimedia.org/wikipedia/commons/9/9d/Circle-icons-download.svg"; width="20px";height="20px"/>',
                             selection: false,
                             zoom: true,
                             zoomin: true,
                             zoomout: true,
                             pan: true,
                             reset: true,
                             customIcons: [
                             {
                                 icon: '<span style="margin:"20px""><img src="https://upload.wikimedia.org/wikipedia/commons/d/de/Blue_-_Squared_-_Delete_icon_%28Wikiproject_icons%29.svg"; class="imgpadding"/></span>',
                                 class: 'custom-icon',

                                 click: function (chartContext) {
                                     //chart1.clearAnnotations();
                                     localStorage.setItem("param_ann", '{"X":"NA","Y":0,"text":""},');

                                     //eval(document.getElementById('columnchrt').innerHTML);
                                     var yann = []
                                     var xann = []
                                     var pann = []
                                     chartContext.updateOptions({
                                         annotations: {
                                             yaxis: yann,
                                             xaxis: xann,
                                             points: pann

                                         },
                                     });
                                     alert(" Annotations Cleared");
                                 },
                                 width: 7,
                                 height: 7,
                                 padding: 2,

                                 appendTo: 'left',
                                 title: 'Clear Annotations',

                             },  //Clear annotations

                             {
                                 id: 'download_annotations_to_xlsx',
                                 icon: '<img src="https://upload.wikimedia.org/wikipedia/commons/3/34/Microsoft_Office_Excel_%282019%E2%80%93present%29.svg"; class="imgpadding"/>',
                                 class: 'custom-icon',

                                 click: function () {
                                     //chart1.update();
                                     try {
                                         filename = 'reports.xlsx';
                                         data = param_ann;
                                         var ws = XLSX.utils.json_to_sheet(data);
                                         var wb = XLSX.utils.book_new();
                                         XLSX.utils.book_append_sheet(wb, ws, "People");
                                         XLSX.writeFile(wb, filename);
                                     }
                                     catch (ex) {
                                         alert(ex)
                                     }
                                     //alert("Annotations Downlaoded!")
                                 },
                                 width: 7,
                                 height: 7,
                                 padding: 2,
                                 appendTo: 'left',

                                 title: 'Export Annotations to XLSX file',

                             }, //Export Annotations to XLSX file
                             {
                                 id: 'to_xlsx',
                                 icon: '<img src="https://upload.wikimedia.org/wikipedia/commons/4/4b/Bw-fullscreen.svg"; class="imgpadding"/>',
                                 class: 'custom-icon',

                                 click:
                                     function (chartContext) {

                                        
                                         var chrt1 = document.getElementById('#radarchart');
                                         var chrtline = document.getElementById('#linechart');
                                         var chrtclm = document.getElementById('columnchart');
                                      
                                         //chartContext.updateOptions({
                                         //    chart: {
                                         //        height: 1500,
                                         //        fontSize: '40px'
                                         //    },
                                         //    dataLabels: {
                                         //        enabled: true,
                                         //        formatter: function (val, index) {
                                         //            return val;
                                         //        },
                                         //        style: {
                                         //            fontSize: "40px",
                                         //            fontFamily: "Helvetica, Arial, sans-serif",
                                         //            fontWeight: "bold"
                                         //        },
                                         //        offsetY: -10
                                         //    },
                                         //    legend: {
                                         //        fontSize: "40px",
                                         //        fontFamily: "Helvetica, Arial, sans-serif",
                                         //        fontWeight: "bold"
                                         //    },
  //    yaxis: {
                                         //        fontSize: "40px",
                                         //        fontFamily: "Helvetica, Arial, sans-serif",
                                         //        fontWeight: "bold"
                                         //    }
                                         //});
                                         //$('.linchrt').fullscreen();
                                         //$('.linchrt').keyup(function (e) {
                                         //    if (e.keyCode === 27 || e.key === 'Escape' || e.keyCode === 90 || e.key === 'z') {
                                         //        chartContext.updateOptions({
                                         //            chart: {
                                         //                height: 650,
                                         //                fontSize: '15px'
                                         //            },
                                         //            dataLabels: {
                                         //                enabled: true,
                                         //                formatter: function (val, index) {
                                         //                    return val;
                                         //                },
                                         //                style: {
                                         //                    fontSize: "15px",
                                         //                    fontFamily: "Helvetica, Arial, sans-serif",
                                         //                    fontWeight: "bold"
                                         //                },
                                         //                offsetY: -10
                                         //            },
                                         //            legend: {
                                         //                fontSize: "15px",
                                         //                fontFamily: "Helvetica, Arial, sans-serif",
                                         //                fontWeight: "bold"
                                         //            },
    //            yaxis: {
                                         //                fontSize: "15px",
                                         //                fontFamily: "Helvetica, Arial, sans-serif",
                                         //                fontWeight: "bold"
                                         //            }
                                         //        });
                                         //    }
                                         //})
                                         $('#radarchart').hide();
                                             var txt3 = document.createElement("div");   // Create with DOM
                                             txt3.id = "dial_div";
                                             $('#frame').height(400);
                                             $("#div_principal").append(chrtline);
                                           
                                             
                                             chartContext.updateOptions({
                                                 chart: {
                                                     height: 1500,
                                                     fontSize: '40px'
                                                 },
                                                 dataLabels: {
                                                     enabled: true,
                                                     formatter: function (val, index) {
                                                         return val;
                                                     },
                                                     style: {
                                                         fontSize: "40px",
                                                         fontFamily: "Helvetica, Arial, sans-serif",
                                                         fontWeight: "bold"
                                                     },
                                                     offsetY: -10
                                                 },
                                                 legend: {
                                                     show:true,
                                                     horizontalAlign: 'left',
                                                     fontSize: '26px',
                                                 },

                                                 yaxis: {
                                                     fontSize: "40px",
                                                     fontFamily: "Helvetica, Arial, sans-serif",
                                                     fontWeight: "bold"
                                                 }
                                             });
                                             $("#graph_div").append(chrtclm);
                                       
                                             $("#graph_div").append(document.getElementById('frame'));
                                             $('#linechart').height( 1000 )
                                         $("#main_div").append(txt3),
                                         $("#dial_div").dialog({
                                             title: "Add Action to RECOVER the defect",
                                             autoOpen: false,
                                             height: 800,
                                             width: 1200,
                                             classes: {
                                                 "ui-dialog": "highlight"
                                             },
                                             position: { my: "center", at: "center" },
                                             closeOnEscape: true,
        
                                             //show: {
                                             //    effect: "blind",
                                             //    duration: 1000
                                             //},
                                             hide: {
                                                 effect: "explode",
                                                 duration: 600
                                             },
                                             modal: false,
                                             buttons: [

                                                            {
                                                                text: "Close",
                                                                "class": 'btn btn-warning',
                                                                click: function () {


                                                                    $(this).dialog("close");
                                                                    //eval(document.getElementById('columnchrt').innerHTML);
                                                                }
                                                            },
                                             ]
                                         })

                                       


                  
                                       






                                         window.dispatchEvent(new Event('resize'));
                                     }
                                 ,
                                 width: 7,
                                 height: 7,
                                 padding: 2,
                                 appendTo: 'left',
                                 title: 'Enlarge Chart',
                             },//Enlarge Chart
                             {
                                 id: 'to_xlsx',
                                 icon: '<img src="https://upload.wikimedia.org/wikipedia/commons/f/f3/Bw-exit-fullscreen.svg"; class="imgpadding"/>',// src="https://upload.wikimedia.org/wikipedia/commons/b/b4/Icons8_flat_delete_database.svg">',
                                 class: 'custom-icon',

                                 click: function (chartContext) {


                                     //var chrt1 = document.getElementById('#radarchart');
                                     //var chrtline = document.getElementById('#linechart');
                                     //var chrtclm = document.getElementById('columnchart');
                                     //// Show/hide modal on click by toggling the class
                                     ////chrt1.style.display = "none";
                                     //chrtclm.style.display = "flex";
                                     //chrtline.classList.remove("col-md-12");
                                     //chrtline.classList.add("col-md-6");
                                     //$('.linchrt').appendTo('.div_chrts');
                                     //$('#linechart').insertAfter('#columnchart')
                                     //$('#main').css({display:"none"})
                                     //$('.linchrt').css({
                                     //    background:'transparent',
                                     //    position: 'unset',
                                     //    top:'0px',
                                     //    right:'0px',
                                     //    bottom:'0px',
                                     //    left: '0px',
                                     //    width: '100%',
                                     //    height:'100%'
                                     //})
                                                                          //$('.linchrt').exitfullscreen();
                                     //chartContext.updateOptions({
                                     //    chart: {
                                     //        height: 650,
                                                                          //    },
                                     //    dataLabels: {
                                     //        enabled: false,
                                     //        formatter: function (val, index) {
                                     //            return val.toFixed(2) + '%';
                                     //        },
                                     //        style: {
                                     //            fontSize: "15px",
                                     //            fontFamily: "Helvetica, Arial, sans-serif",
                                     //            fontWeight: "bold"
                                     //        }
                                     //    },
                                     //    legend: {
                                     //        fontSize: "15px",
                                     //        fontFamily: "Helvetica, Arial, sans-serif",
                                     //        fontWeight: "bold"
                                     //    }
                                     //});
                                     var chrtline = document.getElementById('#linechart');
                                     var chrtclm = document.getElementById('columnchart');
                                     $("#graph_div").append(chrtline)
                                     $("#columnchart").before(chrtline);
                                   

                                     chartContext.updateOptions({
                                         chart: {
                                             height: 350,
                                             fontSize: '18px'
                                         },
                                         dataLabels: {
                                             enabled: true,
                                             formatter: function (val, index) {
                                                 return val;
                                             },
                                             style: {
                                                 fontSize: "16px",
                                                 fontFamily: "Helvetica, Arial, sans-serif",
                                                 fontWeight: "bold"
                                             },
                                             offsetY: -10
                                         },
                                         legend: {
                                             show: false,
                                             horizontalAlign: 'left',
                                         },

                                         yaxis: {
                                             fontSize: "18px",
                                             fontFamily: "Helvetica, Arial, sans-serif",
                                             fontWeight: "bold"
                                         }
                                     });

                                     $("#div_principal").append($('#frame'));
                                     $('#frame').height(1400);
                                     $('#linechart').height(350);
                                     return false;
                                     window.dispatchEvent(new Event('resize'));

                                    
                                 },
                                 width: 7,
                                 height: 7,
                                 padding: 2,
                                 title: 'Shrink Chart',
                                 appendTo: 'left'
                             },//shrink chart
                             {
                                 id: 'to_xlsx_1',
                                 icon: '<svg xmlns="http://www.w3.org/2000/svg" width="25" padding="4" height="25" fill="currentColor" class="bi bi-pencil-square imgpadding" viewBox="0 0 16 16">' +
             '<path d="M15.502 1.94a.5.5 0 0 1 0 .706L14.459 3.69l-2-2L13.502.646a.5.5 0 0 1 .707 0l1.293 1.293zm-1.75 2.456-2-2L4.939 9.21a.5.5 0 0 0-.121.196l-.805 2.414a.25.25 0 0 0 .316.316l2.414-.805a.5.5 0 0 0 .196-.12l6.813-6.814z"/>' +
             '<path fill-rule="evenodd" d="M1 13.5A1.5 1.5 0 0 0 2.5 15h11a1.5 1.5 0 0 0 1.5-1.5v-6a.5.5 0 0 0-1 0v6a.5.5 0 0 1-.5.5h-11a.5.5 0 0 1-.5-.5v-11a.5.5 0 0 1 .5-.5H9a.5.5 0 0 0 0-1H2.5A1.5 1.5 0 0 0 1 2.5v11z"/>' +
             '</svg>',
                                 class: 'custom-icon',

                                 click:
                                     function (chartContext, config) {
                                         console.log(config.config.annotations.points)
                                         var px = [];
                                         var py = [];
                                         var pt = [];
                                         //for (let n = 0; n < (config.config.annotations.points).length; n++) {
                                         //    px += "X:" + config.config.annotations.points[n].x;
                                         //    py += "Y:"+config.config.annotations.points[n].y + ',';
                                         //    pt += "Text: "+config.config.annotations.points[n].label.text + ','
                                         //}
                                         //console.log(("{" + px + "},\n" + "{" + py + "},\n" + "{" + pt + "}").replace(',}', '}').replace(',}', '}'))
                                         $("#name").val(JSON.stringify(param_ann).replace('[', '').replace(']', '') + ',')
                                         //$("#dialog").addClass("btn btn-danger");

                                         $("#dialog").dialog({
                                             autoOpen: false,
                                             height: 800,
                                             width: 900,
                                             position: { my: "center", at: "center", of: window },
                                             show: {
                                                 effect: "blind",
                                                 duration: 1000
                                             },
                                             hide: {
                                                 effect: "explode",
                                                 duration: 1000
                                             },
                                             modal: false,
                                             buttons: [
                                                        {
                                                            text: "Cancel",
                                                            "class": 'btn btn-success',
                                                            click: function () {
                                                                $(this).dialog("close");
                                                            }
                                                        },
                                                        {
                                                            text: "Save",
                                                            "class": 'btn btn-warning',
                                                            click: function () {
                                                                var fn_str = ($("#name").val());
                                                                console.log(fn_str);
                                                                localStorage.setItem("param_ann", fn_str);
                                                                $(this).dialog("close");
                                                                //eval(document.getElementById('columnchrt').innerHTML);
                                                            }
                                                        }
                                             ],





                                         });
                                         $("#dialog").dialog("open");


                                     },
                                 //    function () {
                                 //    var tbm_par =prompt("Modify Annotations",'<textarea id="story" name="story" rows="5" cols="33">'+JSON.stringify(param_ann)+'</textarea>')
                                 //    var v1 = prompt(("X"));
                                 //    var v2 = prompt(("Y"));
                                 //    var v3 = prompt(("txt"));
                                 //    // Call as
                                 //    setUsername(v1, v2, v3)

                                 //    var fn_str = JSON.stringify(jsonObj).replace('[','').replace(']','') + ','
                                 //    console.log(fn_str)
                                 //    localStorage.setItem("param_ann", fn_str)


                                 //},
                                 width: 7,
                                 height: 7,
                                 padding: 2,
                                 title: 'Update Annotation',
                                 appendTo: 'left'
                             },//update annotations
                             {
                                 id: 'to_xlsx_100',
                                 icon: '<svg xmlns="http://www.w3.org/2000/svg" width="25" height="25"  fill="currentColor" class="bi bi-x-octagon-fill imgpadding" viewBox="0 0 16 16">' +
             '<path d="M11.46.146A.5.5 0 0 0 11.107 0H4.893a.5.5 0 0 0-.353.146L.146 4.54A.5.5 0 0 0 0 4.893v6.214a.5.5 0 0 0 .146.353l4.394 4.394a.5.5 0 0 0 .353.146h6.214a.5.5 0 0 0 .353-.146l4.394-4.394a.5.5 0 0 0 .146-.353V4.893a.5.5 0 0 0-.146-.353L11.46.146zm-6.106 4.5L8 7.293l2.646-2.647a.5.5 0 0 1 .708.708L8.707 8l2.647 2.646a.5.5 0 0 1-.708.708L8 8.707l-2.646 2.647a.5.5 0 0 1-.708-.708L7.293 8 4.646 5.354a.5.5 0 1 1 .708-.708z"/>' +
             '</svg>',// src="https://upload.wikimedia.org/wikipedia/commons/b/b4/Icons8_flat_delete_database.svg">',
                                 class: 'custom-icon',

                                 click:
                                     function (chartContext, config) {

                                         eval(document.getElementById('charts').innerHTML);
                                     },

                                 width: 7,
                                 height: 7,
                                 padding: '2px',
                                 title: 'Clear Series Filter',
                                 appendTo: 'left'
                             },//Clear Series Filter
                             {
                                 id: 'to_xlsx_100',
                                 icon: '<svg xmlns="http://www.w3.org/2000/svg" width="25" height="25" fill="currentColor" class="bi bi-pie-chart-fill imgpadding" viewBox="0 0 16 16">' +
             '<path d="M15.985 8.5H8.207l-5.5 5.5a8 8 0 0 0 13.277-5.5zM2 13.292A8 8 0 0 1 7.5.015v7.778l-5.5 5.5zM8.5.015V7.5h7.485A8.001 8.001 0 0 0 8.5.015z"/>' +
             '</svg>',
                                 //class: 'btn btn-secondary',

                                 title: "Switch to radar chart",
                                 //"class": 'btn btn-primary',
                                 click: function (chartContext) {
                                     chartContext.updateOptions({
                                         chart: {
                                             type: 'radar'

                                         },
                                         fill: {
                                             opacity: 0.25
                                         },
                                         plotOptions: {
                                             radar: {

                                                 polygons: {
                                                     strokeColors: '#e9e9e9',
                                                     fill: {
                                                         colors: ['#f8f8f8', '#fff']
                                                     }
                                                 }
                                             }
                                         },
                                     })
                                 }
                             },//Switch to stacked bar chart

                             {
                                 id: 'line_chrt_sw',
                                 icon: '<svg xmlns="http://www.w3.org/2000/svg" width="25" height="25" fill="currentColor" class="bi bi-graph-up  imgpadding" viewBox="0 0 16 16">' +
             '<path fill-rule="evenodd" d="M0 0h1v15h15v1H0V0Zm14.817 3.113a.5.5 0 0 1 .07.704l-4.5 5.5a.5.5 0 0 1-.74.037L7.06 6.767l-3.656 5.027a.5.5 0 0 1-.808-.588l4-5.5a.5.5 0 0 1 .758-.06l2.609 2.61 4.15-5.073a.5.5 0 0 1 .704-.07Z"/>' +
             '</svg>',
                                 //class: 'btn btn-secondary',

                                 title: "Switch to line chart",
                                 //"class": 'btn btn-primary',
                                 click: function (chartContext) {
                                     chartContext.updateOptions({
                                         chart: {
                                             type: 'line'

                                         },
                                         fill: {
                                             opacity: 1
                                         },
                                         //plotOptions: {
                                         //    radar: {

                                         //        polygons: {
                                         //            strokeColors: '#e9e9e9',
                                         //            fill: {
                                         //                colors: ['#f8f8f8', '#fff']
                                         //            }
                                         //        }
                                         //    }
                                         //},
                                     })
                                 }
                             },//Switch to line bar chart
                             {
                                 id: 'btn_help',
                                 icon: '<svg xmlns="http://www.w3.org/2000/svg" width="25" height="25" fill="currentColor" class="bi bi-question-circle-fill imgpadding" viewBox="0 0 16 16">' +
             '<path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0zM5.496 6.033h.825c.138 0 .248-.113.266-.25.09-.656.54-1.134 1.342-1.134.686 0 1.314.343 1.314 1.168 0 .635-.374.927-.965 1.371-.673.489-1.206 1.06-1.168 1.987l.003.217a.25.25 0 0 0 .25.246h.811a.25.25 0 0 0 .25-.25v-.105c0-.718.273-.927 1.01-1.486.609-.463 1.244-.977 1.244-2.056 0-1.511-1.276-2.241-2.673-2.241-1.267 0-2.655.59-2.75 2.286a.237.237 0 0 0 .241.247zm2.325 6.443c.61 0 1.029-.394 1.029-.927 0-.552-.42-.94-1.029-.94-.584 0-1.009.388-1.009.94 0 .533.425.927 1.01.927z"/>' +
             '</svg>',
                                 //class: 'btn btn-secondary',

                                 title: "Help",
                                 //"class": 'btn btn-primary',
                                 click: function (chartContext) {
                                     alert('help btn clicked')

                                     var txt3 = document.createElement("div");   // Create with DOM
                                     txt3.id = "dial_div";

                                     $("#columnchart").append(txt3),
                                 $("#dial_div").dialog({
                                     title: "Help",
                                     autoOpen: false,
                                     height: 800,
                                     width: 1200,
                                     classes: {
                                         "ui-dialog": "highlight"
                                     },
                                     position: { my: "center", at: "center" },
                                     //show: {
                                     //    effect: "blind",
                                     //    duration: 1000
                                     //},
                                     hide: {
                                         effect: "explode",
                                         duration: 600
                                     },
                                     modal: false,
                                     buttons: [

                                                    {
                                                        text: "Close",
                                                        "class": 'btn btn-warning',
                                                        click: function () {


                                                            $(this).dialog("close");
                                                            //eval(document.getElementById('columnchrt').innerHTML);
                                                        }
                                                    },
                                     ]
                                 })
                                     $("#dial_div").dialog("open");
                                     txt3.innerHTML = "HELP TEXT GOES HERE"
                                     //$("#columnchart").after(txt3);
                                 }



                             },//help
                             ],

                         },
                         offsetX: -300
                     },

                     events: {
                         dataPointSelection:
                             function (event, chartContext, config, w) {

                                
                                 var ix = config.seriesIndex;

                                 sn = config.w.globals.categoryLabels[config.dataPointIndex]
                                 dta = config.w.config.series[ix]["data"][config.dataPointIndex]
                                 var ser_name = config.w.config.series[ix]["name"]
                                 //alert(ix + '_' + sn + '_' + dta + '_' + ser_name)
                              
                                 try {
                                     $("#x_v").val(sn);
                                     $("#y_v").val(dta);
                                     $("#anno_v").val(ser_name + ': ');
                     
                                     $("#annot_dialog").dialog({

                                         title: "Add Annotations to the point: " + sn + " (" + dta + ") Entity: " + ser_name,
                                         autoOpen: false,
                                         height: 600,
                                         width: 1200,
                                         classes: {
                                             "ui-dialog": "highlight",
                                             "position":"absolute"
                                         },
                                         position: { my: "center", at: "center" },
                                         //show: {
                                         //    effect: "blind",
                                         //    duration: 1000
                                         //},
                                         hide: {
                                             effect: "explode",
                                             duration: 1000
                                         },
                                         modal: false,
                                         buttons: [

                                                    {
                                                        text: "Add Point Annotation",
                                                        "class": 'btn btn-warning',
                                                        click: function () {

                                                            var para = JSON.parse(JSON.stringify('{"X":"' + sn + '","Y":"' + dta + '","text":"' + $("#anno_v").val() + '"},'));
                                                            //localStorage.setItem("param_ann", para);
                                                            var lcl_str = localStorage.getItem("param_ann");// JSON.parse("["+JSON.stringify(localStorage.getItem("param_ann"))+"]");
                                                            //const arr = JSON.parse(localStorage.getItem("param_ann")) || [];
                                                            //const data = arr.push({para});// [[arr], ...[para]];
                                                            var para1 = (para.concat(lcl_str));
                                                            localStorage.setItem("param_ann", para1);


                                                            sessionStorage.setItem('Annotation', myname);
                                                            sessionStorage.setItem('cat_X', sn);
                                                            sessionStorage.setItem('data_Y', dta);
                                                            chartContext.addPointAnnotation({
                                                                id: 'p_' + sn.replace(' ', '') + dta,
                                                                x: sn,
                                                                y: dta,

                                                                label: {
                                                                    borderColor: dta > 15 ? "#00E396" : "red",
                                                                    style: {
                                                                        color: dta > 15 ? "#000" : "#fff",
                                                                        background: dta > 15 ? "#00E396" : "red",
                                                                        fontSize: '18px',
                                                                        opacity: 0.5
                                                                    },
                                                                    formatter: function (value) {
                                                                        if (value.length > 20)
                                                                            return substring(value, 0, 20) + "\n" + substring(value, 20);
                                                                    },
                                                                    text: $("#anno_v").val(),
                                                                    offsetY: 0,
                                                                    fontFamily: localStorage.getItem('fnt')
                                                                },
                                                                image: {
                                                                    path: dta > 15 ? img_gd : img_bd,

                                                                    width: undefined,
                                                                    height: undefined,
                                                                    offsetX: 0,
                                                                    offsetY: 0
                                                                }
                                                            }),
                                                             $(this).dialog("close");
                                                            //eval(document.getElementById('columnchrt').innerHTML);
                                                        }
                                                    },//Add Point Annotation
                                                    {
                                                        text: "Add X axis Annotation",
                                                        "class": 'btn btn-primary',
                                                        click: function () {
                                                            var para = JSON.parse(JSON.stringify('{"X":"' + sn + '","Y":"' + 0 + '","text":"' + $("#anno_v").val() + '"},'));
                                                            //localStorage.setItem("param_ann", para);
                                                            var lcl_str = localStorage.getItem("param_ann");// JSON.parse("["+JSON.stringify(localStorage.getItem("param_ann"))+"]");
                                                            //const arr = JSON.parse(localStorage.getItem("param_ann")) || [];
                                                            //const data = arr.push({para});// [[arr], ...[para]];
                                                            var para1 = (para.concat(lcl_str));
                                                            localStorage.setItem("param_ann", para1);
                                                            chartContext.addXaxisAnnotation({
                                                                id: 'x_' + sn.replace(' ', '') + dta,
                                                                x: sn,


                                                                label: {
                                                                    borderColor: dta > 15 ? "#00E396" : "red",
                                                                    style: {
                                                                        color: dta > 15 ? "#000" : "#fff",
                                                                        background: dta > 15 ? "#00E396" : "red",
                                                                        fontSize: '18px',
                                                                        opacity: 0.5
                                                                    },
                                                                    formatter: function (value) {
                                                                        if (value.length > 20)
                                                                            return substring(value, 0, 20) + "\n" + substring(value, 20);
                                                                    },
                                                                    text: $("#anno_v").val(),
                                                                    offsetY: 0,
                                                                    fontFamily: localStorage.getItem('fnt')
                                                                },
                                                                image: {
                                                                    path: dta > 15 ? img_gd : img_bd,

                                                                    width: undefined,
                                                                    height: undefined,
                                                                    offsetX: 0,
                                                                    offsetY: 0
                                                                }

                                                            });
                                                            $(this).dialog("close");
                                                            //eval(document.getElementById('columnchrt').innerHTML);
                                                        }
                                                    },//Add X axis Annotation
                                                    {
                                                        text: "Add Y axis Annotation",
                                                        "class": 'btn btn-info',
                                                        click: function () {
                                                            var fn_str = ($("#name").val());
                                                            var para = JSON.parse(JSON.stringify('{"X":"' + "NA" + '","Y":"' + dta + '","text":"' + $("#anno_v").val() + '"},'));
                                                            //localStorage.setItem("param_ann", para);
                                                            var lcl_str = localStorage.getItem("param_ann");// JSON.parse("["+JSON.stringify(localStorage.getItem("param_ann"))+"]");
                                                            //const arr = JSON.parse(localStorage.getItem("param_ann")) || [];
                                                            //const data = arr.push({para});// [[arr], ...[para]];
                                                            var para1 = (para.concat(lcl_str));
                                                            localStorage.setItem("param_ann", para1);
                                                            chartContext.addYaxisAnnotation({
                                                                id: 'y_' + sn.replace(' ', '') + dta,
                                                                y: dta,
                                                                y2: 15,

                                                                label: {
                                                                    borderColor: dta > 15 ? "#00E396" : "red",
                                                                    style: {
                                                                        color: dta > 15 ? "#000" : "#fff",
                                                                        background: dta > 15 ? "#00E396" : "red",
                                                                        fontSize: '18px',
                                                                        opacity: 0.5
                                                                    },
                                                                    formatter: function (value) {
                                                                        if (value.length > 20)
                                                                            return substring(value, 0, 20) + "\n" + substring(value, 20);
                                                                    },
                                                                    text: $("#anno_v").val(),
                                                                    offsetY: 0,
                                                                    fontFamily: localStorage.getItem('fnt')
                                                                },
                                                                image: {
                                                                    path: dta > 15 ? img_gd : img_bd,

                                                                    width: undefined,
                                                                    height: undefined,
                                                                    offsetX: 0,
                                                                    offsetY: 0
                                                                }

                                                            });
                                                            $(this).dialog("close");
                                                            //eval(document.getElementById('columnchrt').innerHTML);
                                                        }
                                                    },//Add Y axis Annotation
                                                    {
                                                        text: "Close",
                                                        "class": 'btn btn-success',
                                                        click: function () {
                                                            $(this).dialog("close");
                                                        }
                                                    },//Close

                                                    {
                                                        text: "Filter Current Serie",
                                                        "class": 'btn alert-secondary',
                                                        click: function () {
                                                            var json = config.w.config.series
                                                            var as = $(json).filter(function (i, n) { return n.name === ser_name });//  $("#anno_v").val() });
                                                            var asb = $(series).filter(function (i, n) { return n.name === ser_name });
                                                            var fltr_b = []
                                                            //console.log(config.config);
                                                            console.log(as);
                                                            for (var i = 0; i < as.length; i++) {
                                                                flt_ser = as[i]
                                                            }
                                                            for (var i = 0; i < asb.length; i++) {
                                                                fltr_b = asb[i]
                                                            }
                                                            var fltr_b1 = [];
                                                            //fltr_b1=fltr_b.push({ name: 'cumulative', data: JSON.parse('[' + jsn[0].avgc + ']') })
                                                            //console.log(flt_ser);
                                                            chartContext.updateSeries([{

                                                                name: flt_ser.name,
                                                                data: JSON.parse('[' + flt_ser.data + ']'),
                                                                type: 'bar'

                                                            }]);
                                                            chart2.updateSeries([{

                                                                name: fltr_b.name,
                                                                data: JSON.parse('[' + fltr_b.data + ']'),


                                                            }]);
                                                            //chartContext.removeAnnotation('p_Sep229');
                                                            chartContext.updateOptions({
                                                                chart: {
                                                                    events: {
                                                                        xAxisLabelClick: function (event, chartContext, config) {
                                                                            var txt3 = document.createElement("div");   // Create with DOM
                                                                            txt3.id = "dial_div";

                                                                            $("#columnchart").append(txt3),
                                                                            $("#dial_div").dialog({
                                                                                title: " Entity: " + ser_name,//+" point: " + sn + " (" + dta + ")",
                                                                                autoOpen: false,
                                                                                height: 800,
                                                                                width: 1200,
                                                                                classes: {
                                                                                    "ui-dialog": "highlight"
                                                                                },
                                                                                position: { my: "center", at: "center" },
                                                                                //show: {
                                                                                //    effect: "blind",
                                                                                //    duration: 1000
                                                                                //},
                                                                                hide: {
                                                                                    effect: "explode",
                                                                                    duration: 600
                                                                                },
                                                                                modal: false,
                                                                                buttons: [

                                                                                               {
                                                                                                   text: "Close",
                                                                                                   "class": 'btn btn-warning',
                                                                                                   click: function () {


                                                                                                       $(this).dialog("close");
                                                                                                       //eval(document.getElementById('columnchrt').innerHTML);
                                                                                                   }
                                                                                               },
                                                                                ]
                                                                            })
                                                                            $("#dial_div").dialog("open");
                                                                            //$("#columnchart").after(txt3);
                                                                        }

                                                                    }
                                                                },
                                                                plotOptions: {
                                                                    bar: {
                                                                        distributed: false,
                                                                        horizontal: false,
                                                                        startingShape: "flat",
                                                                        endingShape: "rounded",
                                                                        dataLabels: {
                                                                            position: 'bottom',
                                                                        },
                                                                    }
                                                                },

                                                                subtitle: {
                                                                    text: ser_name,
                                                                    align: 'left',
                                                                    margin: 10,
                                                                    offsetX: 100,
                                                                    offsetY: 100,
                                                                    floating: false,
                                                                    style: {
                                                                        fontSize: '18px',
                                                                        fontWeight: 600,
                                                                        fontFamily: localStorage.getItem('fnt'),
                                                                        color: '#9699a2'
                                                                    },
                                                                },
                                                                fill: {
                                                                    type: 'solid',
                                                                    image: {
                                                                        src: ["https://www.amcharts.com/lib/images/faces/A04.png", "https://www.amcharts.com/lib/images/faces/D02.png", "https://www.amcharts.com/lib/images/faces/A04.png", "https://www.amcharts.com/lib/images/faces/D02.png", "https://www.amcharts.com/lib/images/faces/A04.png", "https://www.amcharts.com/lib/images/faces/D02.png"],//'url(https://upload.wikimedia.org/wikipedia/commons/8/8e/A_colored_battery_indicator_symbol_0.svg)',//["/img/pngegg.png", "/img/pngegg.png","/img/pngegg.png", "/img/pngegg.png", "/img/pngegg.png"],// 
                                                                        width: undefined,
                                                                        imagedHeight: JSON.parse('[' + flt_ser.data + ']')
                                                                    },
                                                                }

                                                            });
                                                            chart2.updateOptions({



                                                                fill: {
                                                                    type: 'pattern',
                                                                    pattern: {
                                                                        style: 'verticalLines',
                                                                        width: 6,
                                                                        height: 6,
                                                                        strokeWidth: 2,
                                                                    },
                                                                }

                                                            });
                                                            console.log(config.config);
                                                            $(this).dialog("close");
                                                        }
                                                    },//filter current series


                                         ],





                                     });
                                     $("#annot_dialog").dialog("open");
                                    

                                 }
                                 catch (e) {
                                     alert("PROBLEM");
                                 }
                             },
                         //mounted:
                         //    function () {
                         //        var svg_ = document.querySelectorAll('svg');
                         //        svg_.height = 25;
                         //        svg_.width = 25
                         //    }

                     }




                 },
                 colors:  JSON.parse('[' + (cp_color_array) + ']'),
                 dataLabels: {
                     enabled: false,
                     formatter: function (val, index) {
                         return val.toFixed(2) + '%';
                     }
                 },
                 stroke: {
                     curve: "smooth",
                     
                 },
                 title: {
                     text: "Monthly Average Compliance",
                     align: "left"
                 },
                 grid: {
                     borderColor: "#e7e7e7",
                     row: {
                         colors: ["#f3f3f3", "transparent"], // takes an array which will be repeated on columns
                         opacity: 0.4
                     }
                 },
                 markers: {
                     size: 5,

                     cssClass: 'fa fa-pie-chart',
                     onDblClick:
                         function (e) {
                         alert('marker clicked') // do something on marker double click
                     }
                 },
                 xaxis: {

                     labels: {
                         show: true,
                         //rotate: 0,
                         //rotateAlways: true,
                         hideOverlappingLabels: true,
                         showDuplicates: false,
                         trim: false,
                         minHeight: undefined,
                         //maxHeight: 120,
                         style: {
                             colors: [localStorage.getItem('frc')],
                             fontSize: '18px',
                             fontFamily: localStorage.getItem('fnt'),
                             fontWeight: 400,
                             cssClass: 'apexcharts-xaxis-label',
                         },
                         offsetX: 0,
                         offsetY: 2,
                         format: undefined,
                         formatter: undefined,

                     },
                     type: 'string',
                     categories: categories,// ['01/01/2011 GMT', '01/02/2011 GMT', '01/03/2011 GMT', '01/04/2011 GMT','01/05/2011 GMT', '01/06/2011 GMT'],
                 },
                 yaxis: {
                     labels: {
                         /**
                         * Allows users to apply a custom formatter function to yaxis labels.
                         *
                         * @param { String } value - The generated value of the y-axis tick
                         * @param { index } index of the tick / currently executing iteration in yaxis labels array
                         */
                         style: {
                             colors: [],
                             fontSize: '18px',
                             fontFamily: localStorage.getItem('fnt'),
                             fontWeight: 400,
                             cssClass: 'apexcharts-yaxis-label',
                         },
                         formatter: function (val, index) {
                             return val.toFixed(0);
                         }
                     },
                     min: 0,
                     //max: auto
                 },
                 legend: {
                     show: false
                 },
                 tooltip: {

                     enabled: true,
                     enabledOnSeries: undefined,
                     shared: false,
                     followCursor: true,
                     intersect: true,
                     inverseOrder: false,
                     custom: undefined,
                     fillSeriesColor: true,
                     theme: false,
                     style: {
                         fontSize: '18px',
                         fontFamily: localStorage.getItem('fnt'),
                         fontColor: localStorage.getItem('frc'),
                         //backgroundColor:  localStorage.getItem('bck')

                     },

                 },
                 annotations: {
                     yaxis: pany,
                     xaxis: panx,
                     points: pan

                 },
             };

             var chart1 = new ApexCharts(document.getElementById("#linechart"), options_line);

          
             chart1.render().then(() => {


             });
             chart1.appendSeries({
                 //function() {
                 //    return {
                 //  series: [
                 //{
                 name: 'Target',
                 data: [15, 15, 15, 15, 15],// JSON.parse('[' + jsn[0].tot_act_cum + ']'),//[x].data,//JSON.parse(jsn[x].avg_c)
                 type: 'line',
                 color: 'red'


                 //}],
                 //        yaxis:{
                 //            opposite:true
                 //}
                 //    }
                 //}

             });
             //radarchart
             var options_radar = {
                 theme: {
                     mode: 'light',
                     palette: JSON.parse('[' + (cp_color_array) + ']'),
                     monochrome: {
                         enabled: false,
                         colors: JSON.parse('[' + (cp_color_array) + ']'),
                         shadeTo: 'light',
                         shadeIntensity: 0.65
                     },
                 },
                 colors: JSON.parse('[' + (cp_color_array) + ']'),
                 series: series_rdr,
                 chart: {
                     id: "radar_id",
                     height: 500,
                     group: 'chrt_a',
                     type: "radar",
                     dropShadow: {
                         enabled: true,
                         blur: 10,
                         left: 1,
                         top: 1
                     }
                 },
                 title: {
                     text: "Monthly Action Plan Average Progress - by Entity"
                 },
                 stroke: {
                     width: 2
                 },
                 fill: {
                     opacity: 0.8
                 },
                 markers: {
                     size: 0
                 },
                 xaxis: {
                     categories: categories,// JSON.parse("[" + cp_mnth_chrt + "]"),// ["2011", "2012", "2013", "2014", "2015", "2016"]
                 },
                 tooltip: {
                     enabled: false,
                     //enabledOnSeries: undefined,
                     shared: false,
                     followCursor: true,
                     intersect: false,
                     inverseOrder: false,
                     custom: undefined,
                     fillSeriesColor: true,
                     theme: false,
                     style: {
                         fontSize: '18px',
                         fontFamily: localStorage.getItem('fnt'),
                         fontColor: localStorage.getItem('frc'),
                         backgroundColor: '#0aa2d6'// localStorage.getItem('bck')

                     },

                 },
                 legend: {
                     show:false
                 },

             };
           
             var options_spline_area = {
                 series: [{
                     name: 'series1',
                     data: [31, 40, 28, 51, 42, 109, 100]
                 }, {
                     name: 'series2',
                     data: [11, 32, 45, 32, 34, 52, 41]
                 }],
                 chart: {
                     height: 450,
                     type: 'area'
                 },
                 dataLabels: {
                     enabled: false
                 },
                 stroke: {
                     curve: 'smooth'
                 },
                 xaxis: {
                     type: 'datetime',
                     categories: ["2018-09-19T00:00:00.000Z", "2018-09-19T01:30:00.000Z", "2018-09-19T02:30:00.000Z", "2018-09-19T03:30:00.000Z", "2018-09-19T04:30:00.000Z", "2018-09-19T05:30:00.000Z", "2018-09-19T06:30:00.000Z"]
                 },
                 tooltip: {
                     x: {
                         format: 'dd/MM/yy HH:mm'
                     },
                 },
             };
             var options_halfPie = {
                 series: [44, 55, 41, 17, 15],
                 chart: {
                     type: 'donut',
                     height:400
                 },
                 plotOptions: {
                     pie: {
                         startAngle: -90,
                         endAngle: 90,
                         offsetY: 10
                     }
                 },
                 grid: {
                     padding: {
                         bottom: -80
                     }
                 },
                 responsive: [{
                     breakpoint: 480,
                     options: {
                         chart: {
                             width: 200
                         },
                         legend: {
                             position: 'bottom'
                         }
                     }
                 }],
                 dataLabels: {
                     enabled: true,
                     enabledOnSeries: undefined,
                     //formatter: function (val, opts) {
                     //    return val
                     //},
                     textAnchor: 'middle',
                     distributed: false,
                     offsetX: 0,
                     offsetY: 0,
                     style: {
                         fontSize: '28px',
                         fontFamily: localStorage.getItem('frc'),
                         fontWeight: 'bold',
                         //colors: JSON.parse('[' + (cp_color_array) + ']'),
                         //backdropcolor: JSON.parse('[' + (cp_color_array) + ']')
                     },
                     background: {
                         enabled: false,
                      
                         align: 'middle',
                         padding: 0,
                         borderRadius: 5,
                         borderWidth: 1,
                       
                         opacity: 0.9,
                         dropShadow: {
                             enabled: true,
                             top: 1,
                             left: 1,
                             blur: 1,
                             color: '#000',
                             opacity: 0.45
                         }
                     },
                     dropShadow: {
                         enabled: true,
                         top: 1,
                         left: 1,
                         blur: 1,
                         color: '#000',
                         opacity: 0.45
                     }
                 }
             };
             var chart = new ApexCharts(document.querySelector("#columnchart2"), options_spline_area);
             chart.render();
          
             //var chart3 = new ApexCharts(document.querySelector("#columnchart2"), options_radar);
             //chart3.render()
       
             var chart = new ApexCharts(document.getElementById("#radarchart"), options_halfPie);
             chart.render();

             //var chart_l1 = new ApexCharts(document.getElementById("#linechart1"), options_line);
             //chart_l1.render();
            

             var options_hm = {
                 chart: {
                     type: "heatmap",
                     fontSize: "16px",
                     fontFamily: "Montserrat, Arial, sans-serif",
                     height: 450,
                 },
                 dataLabels: {
                     enabled: true,
                     style: {
                         fontSize: "1.2em",
                         fontFamily: "Montserrat, Arial, sans-serif",
                         fontWeight: "700",
                         colors: ["#fff"]
                     },
                     background: {
                         enabled: true,
                         foreColor: '#333'
                     },
                     dropShadow: {
                         enabled: false
                     }
                 },
                 xaxis: {
                     labels: {
                         style: {
                             fontSize: "14px",
                             fontWeight: 700
                         }
                     }
                 },
                 yaxis: {
                     labels: {
                         style: {
                             fontSize: "14px",
                             fontWeight: 700
                         }
                     }
                 },
                 series: [
    {
        name: 'True',
        data: [
          { x: 'Q1', y: 1 },
          { x: 'Q2', y: 33 },
          { x: 'Q3', y: 81 },
          { x: 'Q4', y: 89 }
        ]
    },
    {
        name: 'False',
        data: [
          { x: 'Q1', y: 44 },
          { x: 'Q2', y: 0 },
          { x: 'Q3', y: 85 },
          { x: 'Q4', y: 97 }
        ]
    }
                 ],
             };

             var chart_hm = new ApexCharts(document.querySelector("#main"), options_hm);

             chart_hm.render();
             window.dispatchEvent(new Event('resize'));



         </script>
           <script id="sparklines_chrt" type="text/javascript">

        var chartColors = {
            red: function (context) {
                var value = context.dataset.data[context.dataIndex];
                return value < 20 ? '#ff2020'
                  : value < 70 ? '#223388'
                  : '#22cc22'
            },
            orange: 'rgb(255, 159, 64)',
            yellow: 'rgb(255, 205, 86)',
            green: 'rgb(75, 192, 192)',
            blue: 'rgb(54, 162, 235)',
            purple: 'rgb(153, 102, 255)',
            grey: 'rgb(201, 203, 207)'

        };
        var effectColors = {
            highlight: 'rgba(255, 255, 255, 0.75)',
            shadow: 'rgba(0, 0, 0, 0.5)',
            innerglow: 'rgba(255, 255, 0, 0.5)',
            outerglow: 'rgb(255, 255, 0)'
        };
        function cp(s, e) {
            return s.cpvar * 100;
        }
        function randomScalingFactor() {
            return Math.round(Math.random() * 100);
        }


      
        var lb = '';
        var lb1 = '';
        if (localStorage.getItem('cpvar1') == 'undefined' || localStorage.getItem('cpvar1').includes(',,')) {
            lb = null;
        }
        else {
            lb = localStorage.getItem('cpvar1').replace(',,', ',');

        }
        var dt = '';
        if (localStorage.getItem('cpvar') == 'undefined' || localStorage.getItem('cpvar').includes(',,')) {
            dt = null;
        }
        else {
            dt = localStorage.getItem('cpvar').replace(',,', ',');

        }
        var color = Chart.helpers.color;
        var labels1 = JSON.parse("[" + lb + "]");
        var data1 = JSON.parse("[" + dt + "]");

        var avgcomp = cpSummary;
        var ac_cnt = cp_pa;
        var ac_comp = cp_comp;
        var comp_r = (ac_comp / ac_cnt * 100).toFixed(2) + '%';
        var outputs_lbl = cp_outputs;
        //console.write(JSON.parse("[" + window.cpmnthchrt + "]"));
        cp_mnth_chrt1 = JSON.parse("[" + cp_mnth_chrt + "]");
        cp_avg_chrt1 = JSON.parse("[" + cp_avg_chrt + "]");

        var randomizeArray = function (arg) {
            var array = arg.slice();
            var currentIndex = array.length, temporaryValue, randomIndex;

            while (0 !== currentIndex) {

                randomIndex = Math.floor(Math.random() * currentIndex);
                currentIndex -= 1;

                temporaryValue = array[currentIndex];
                array[currentIndex] = array[randomIndex];
                array[randomIndex] = temporaryValue;
            }

            return array;
        }

        // data for the sparklines that appear below header area
        var sparklineData = [47, 45, 54, 38, 56, 24, 65, 31, 37, 39, 62, 51, 35, 41, 35, 27, 0, 53, 61, 27, 54, 43, 19, 46];

        // the default colorPalette for this dashboard
        //var colorPalette = ['#01BFD6', '#5564BE', '#F7A600', '#EDCD24', '#F74F58'];
        var colorPalette = ['#00D8B6', '#008FFB', '#FEB019', '#FF4560', '#775DD0']

        var tltp = {
            enabled: true,
            enabledOnSeries: undefined,
            shared: true,
            followCursor: false,
            intersect: false,
            inverseOrder: false,
            custom: undefined,
            fillSeriesColor: true,
            theme: true,
            style: {
                fontSize: '22px',
                fontFamily: localStorage.getItem('fnt'),

            }
        }

        var xax = {
            type: 'category',
            categories: [],
            tickAmount: undefined,
            tickPlacement: 'between',
            min: undefined,
            max: undefined,
            range: undefined,
            floating: false,
            decimalsInFloat: undefined,
            overwriteCategories: undefined,
            position: 'bottom',
            labels: {
                show: false,
                rotate: -45,
                rotateAlways: false,
                hideOverlappingLabels: true,
                showDuplicates: false,
                trim: false,
                minHeight: undefined,
                maxHeight: 120,
                style: {
                    colors: [],
                    fontSize: '12px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 400,
                    cssClass: 'apexcharts-xaxis-label',
                },
                offsetX: 0,
                offsetY: 0,
                format: undefined,
                formatter: undefined,
                datetimeUTC: true,
                datetimeFormatter: {
                    year: 'yyyy',
                    month: "MMM 'yy",
                    day: 'dd MMM',
                    hour: 'HH:mm',
                },
            },
            group: {
                groups: [],
                style: {
                    colors: [],
                    fontSize: '12px',
                    fontWeight: 400,
                    fontFamily: undefined,
                    cssClass: ''
                }
            },
            axisBorder: {
                show: true,
                color: '#78909C',
                height: 1,
                width: '100%',
                offsetX: 0,
                offsetY: 0
            },
            axisTicks: {
                show: true,
                borderType: 'solid',
                color: '#78909C',
                height: 6,
                offsetX: 0,
                offsetY: 0
            },

            title: {
                text: undefined,
                offsetX: 0,
                offsetY: 0,
                style: {
                    color: undefined,
                    fontSize: '12px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 600,
                    cssClass: 'apexcharts-xaxis-title',
                },
            },
            crosshairs: {
                show: true,
                width: 1,
                position: 'back',
                opacity: 0.9,
                stroke: {
                    color: '#b6b6b6',
                    width: 0,
                    dashArray: 0,
                },
                fill: {
                    type: 'solid',
                    color: '#B1B9C4',
                    gradient: {
                        colorFrom: '#D8E3F0',
                        colorTo: '#BED1E6',
                        stops: [0, 100],
                        opacityFrom: 0.4,
                        opacityTo: 0.5,
                    },
                },
                dropShadow: {
                    enabled: false,
                    top: 0,
                    left: 0,
                    blur: 1,
                    opacity: 0.4,
                },
            },
            tooltip: {
                enabled: true,
                formatter: undefined,
                offsetY: 0,
                style: {
                    fontSize: 0,
                    fontFamily: 0,
                },
            },
        }
        var strk = {
            show: true,
            curve: 'smooth',
            lineCap: 'butt',
            colors: randomizeArray(JSON.parse('[' + (cp_color_array) + ']')),
            width: 4,
            dashArray: 0,
        }
        var spark1 = {
            chart: {
                id: 'spark1',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Planned Action',
                data: cp_avg_chrt1
            }],
            labels: cp_mnth_chrt1,// [...Array(4).keys()].map(n => `2022-09-${n +1}`),//cp_mnth_chrt,//cp_mnth_chrt,
            yaxis: {
                min: 0
            },
            xaxis: {
                type: 'category',
            },

            title: {
                text: cp_pa,
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            subtitle: {
                text: 'Planned Action',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'succes succes-animation'
                }
            },
            colors: randomizeArray(JSON.parse('[' + (cp_color_array) + ']')),

            tooltip: tltp,
            dataLabels: {
                enabled: false,
                enabledOnSeries: undefined,
                formatter: function (val, opts) {
                    return val
                },
                textAnchor: 'middle',
                distributed: false,
                offsetX: 0,
                offsetY: 0,
                style: {
                    fontSize: '14px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 'bold',
                    colors: undefined
                },
                background: {
                    enabled: false,
                    foreColor: '#fff',
                    padding: 4,
                    borderRadius: 2,
                    borderWidth: 1,
                    borderColor: '#fff',
                    opacity: 0.9,
                    dropShadow: {
                        enabled: false,
                        top: 1,
                        left: 1,
                        blur: 1,
                        color: '#000',
                        opacity: 0.45
                    }
                },
                dropShadow: {
                    enabled: false,
                    top: 1,
                    left: 1,
                    blur: 1,
                    color: '#000',
                    opacity: 0.45
                }
            }
        }
       
        var spark2 = {
            chart: {
                id: 'spark2',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Action Completed (Nos.)',
                data: cp_avg_chrt1
            }],
            labels: cp_mnth_chrt1,//[...Array(4).keys()].map(n => `2018-09-0${n + 1}`),//cp_mnth_chrt,
            yaxis: {
                min: 0
            },
            xaxis: {
                type: 'category',
            },
            colors: randomizeArray(JSON.parse('[' + (cp_color_array) + ']')),
            title: {
                text: ac_comp,
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            subtitle: {
                text: 'Action Completed (Nos.)',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            tooltip: tltp,
            dataLabels: {
                enabled: false,
                enabledOnSeries: undefined,
                formatter: function (val, opts) {
                    return val
                },
                textAnchor: 'middle',
                distributed: false,
                offsetX: 0,
                offsetY: 0,
                style: {
                    fontSize: '14px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 'bold',
                    colors: undefined
                },
                background: {
                    enabled: false,
                    foreColor: '#fff',
                    padding: 4,
                    borderRadius: 2,
                    borderWidth: 1,
                    borderColor: '#fff',
                    opacity: 0.9,
                    dropShadow: {
                        enabled: false,
                        top: 1,
                        left: 1,
                        blur: 1,
                        color: '#000',
                        opacity: 0.45
                    }
                },
                dropShadow: {
                    enabled: false,
                    top: 1,
                    left: 1,
                    blur: 1,
                    color: '#000',
                    opacity: 0.45
                }
            }
        }

        var spark3 = {
            chart: {
                id: 'sparkline3',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Outputs (Nos.) ',
                data: randomizeArray(cp_avg_chrt1)
            }],
            labels: cp_mnth_chrt1,//[...Array(4).keys()].map(n => `2018-09-0${n + 1}`),//cp_mnth_chrt,
            xaxis: {
                type: 'category',
            },
            yaxis: {
                min: 0
            },
            colors: randomizeArray(JSON.parse('[' + (cp_color_array) + ']')),
            //colors: ['#5564BE'],
            title: {
                text: outputs_lbl,
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            subtitle: {
                text: 'Outputs (Nos.) ',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            tooltip: tltp,
            dataLabels: {
                enabled: false,
                enabledOnSeries: undefined,
                formatter: function (val, opts) {
                    return val
                },
                textAnchor: 'middle',
                distributed: false,
                offsetX: 0,
                offsetY: 0,
                style: {
                    fontSize: '14px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 'bold',
                    colors: undefined
                },
                background: {
                    enabled: false,
                    foreColor: '#fff',
                    padding: 4,
                    borderRadius: 2,
                    borderWidth: 1,
                    borderColor: '#fff',
                    opacity: 0.9,
                    dropShadow: {
                        enabled: false,
                        top: 1,
                        left: 1,
                        blur: 1,
                        color: '#000',
                        opacity: 0.45
                    }
                },
                dropShadow: {
                    enabled: false,
                    top: 1,
                    left: 1,
                    blur: 1,
                    color: '#000',
                    opacity: 0.45
                }
            }
        }

        var spark4 = {
            chart: {
                id: 'sparkline4',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Actions Achieved (%)',
                data: JSON.parse("[" + cp_act_comp_rate + "]")
            }],
            labels: cp_mnth_chrt1,//[...Array(4).keys()].map(n => `2018-09-0${n + 1}`),//cp_mnth_chrt,
            xaxis: {
                type: 'category',
            },
            yaxis: {
                min: 0
            },
            colors: randomizeArray(JSON.parse('[' + (cp_color_array) + ']')),
            //colors: ['#5564BE'],
            title: {
                text: comp_r,
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            
            },
            subtitle: {
                text: 'Actions Achieved (%)',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            tooltip: tltp,
            dataLabels: {
                enabled: false,
                enabledOnSeries: undefined,
                formatter: function (val, opts) {
                    return val +'%'
                },
                textAnchor: 'middle',
                distributed: false,
                offsetX: 0,
                offsetY: 0,
                style: {
                    fontSize: '14px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 'bold',
                    colors: undefined
                },
                background: {
                    enabled: false,
                    foreColor: '#fff',
                    padding: 4,
                    borderRadius: 2,
                    borderWidth: 1,
                    borderColor: '#fff',
                    opacity: 0.9,
                    dropShadow: {
                        enabled: false,
                        top: 1,
                        left: 1,
                        blur: 1,
                        color: '#000',
                        opacity: 0.45
                    }
                },
                dropShadow: {
                    enabled: false,
                    top: 1,
                    left: 1,
                    blur: 1,
                    color: '#000',
                    opacity: 0.45
                }
            }
        }

        var spark5 = {
            chart: {
                id: 'sparkline5',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Average Compliance ',
                data: randomizeArray(cp_avg_chrt1)
            }],
            labels: cp_mnth_chrt1,//[...Array(4).keys()].map(n => `2018-09-0${n + 1}`),//cp_mnth_chrt,
            xaxis: {
                type: 'category',
            },
            yaxis: {
                min: 0
            },
            colors: randomizeArray(JSON.parse('[' + (cp_color_array) + ']')),
            //colors: ['#5564BE'],
            title: {
                text: '$135,965',
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            subtitle: {
                text: 'Average Compliance ',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            tooltip: tltp
        }

        var spark6 = {
            chart: {
                id: 'sparkline6',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Actions Achieved (%)',
                data: randomizeArray(cp_avg_chrt1)
            }],
            labels: cp_mnth_chrt1,//[...Array(4).keys()].map(n => `2018-09-0${n + 1}`),//cp_mnth_chrt,
            xaxis: {
                type: 'category',
            },
            yaxis: {
                min: 0
            },
            colors: randomizeArray(JSON.parse('[' + (cp_color_array) + ']')),
            //colors: ['#5564BE'],
            title: {
                text: comp_r,
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            subtitle: {
                text: 'Actions Completed (%)',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            tooltip: tltp
        }


        var chrt1 = new ApexCharts(document.querySelector("#spark1"), spark1);
        chrt1.render();
        var chrt2 = new ApexCharts(document.querySelector("#spark2"), spark2);
        chrt2.render();
        var chrt3 = new ApexCharts(document.querySelector("#spark3"), spark3);
        chrt3.render();
        var chrt4 = new ApexCharts(document.querySelector("#spark4"), spark4);
        chrt4.render();
        var chrt5 = new ApexCharts(document.querySelector("#spark11"), spark5);
        chrt5.render();
        var chrt6 = new ApexCharts(document.querySelector("#spark21"), spark6);
        chrt6.render();
        window.dispatchEvent(new Event('resize'))

        function updateChartSeries() {
            //var data = randData();
            // Replace data to existing Chart
            chrt1.updateSeries([
              {

                  data: [100, 20, 23, 53, 56, 15]
              }
            ]);
        }
    
    </script>

  <script id="data_animation">
   
      $(function () {

          var counter = 0,
              divs = $(' #sparkline, #data_div');

          function showDiv() {
              divs.hide() // hide all divs
                  .filter(function (index) { return index == counter % 2; }) // figure out correct div to show
                  .show(2000); // and show it

              counter++;
          }; // function to loop through divs and show correct div

          showDiv(); // show first div    

          setInterval(function () {
              showDiv(); // show next div
          }, 20 * 1000); // do this every 10 seconds    

      });
    
  </script>
          <script type="text/javascript" id="news_bar">
            //$("#example").eocjsNewsticker({
            //    type: 'ajax',
            //    source: [{ 1: "SARPI", 2: "SPA", 3: "JSON.stringify(jsn)" }],
            //        // animation speed
            //        //speed: 20,

            //        // time to wait before starting
            //    timeout: 1,
            //    // divider between news
            //    divider: '<img src="img/output-onlinepngtools.png" width="20px" heigth="20px"/>',
            //});
            //$("#example").eocjsNewsticker({

            //    // animation speed
            //    speed: 20,

            //    // time to wait before starting
            //    timeout: 1,

            //    // divider between news
            //    divider: '<img src="img/output-onlinepngtools.png" width="20px" heigth="20px"/>',

            //    // or 'ajax'
            //    type: 'ajax'

            //  });
      
            
             $('#example').eocjsNewsticker({

                 speed:      10,
                 divider:    '<img src="img/output-onlinepngtools.png" width="20px" heigth="20px"/>',
                 type:       'ajax',
                 source: 'test.json',
                 fetch:      true,
                 interval:   10
             });
        </script>
     
     <script id="charts_animation">
  
      
         $(function () {

             var counter = 0,
                 divs = $(' #mn_chrt, #clm_chrt,#rdr_chrt');

             function showDiv() {
                 divs.fadeOut(1200)
                     .filter(function (index) { return index == counter % 3; }) // figure out correct div to show
                     .show('slide', {
                         direction: 'left'
                     }, 1200);

                 counter++;
             }; // function to loop through divs and show correct div

             showDiv(); // show first div    

             setInterval(function () {
                 showDiv(); // show next div
             }, 20 * 1000); // do this every 10 seconds    

         });
  </script>

      <script id="bottom_1_animation">
  
      
         $(function () {

             var counter = 0,
                 divs = $('.milestones1,.milestones2');
             var lgth
            
             if ($('.milestones1').show()) {
                 lgth = $('.milestones1').text().length
             }
             else if ($('.milestones2').show()) {
                 lgth = $('.milestones2').text().length
             }
        
             function showDiv() {
                 divs.fadeOut(1200)
                     .filter(function (index) { return index == counter % 2; }) // figure out correct div to show
                     .show('slide', {
                         direction: 'left'
                     }, 1200);

                 counter++;
             }; // function to loop through divs and show correct div

             showDiv(); // show first div    

             window.setTimeout(function () {
                 showDiv(); // show next div
                 
             }, lgth * 100 ); // do this every 10 seconds    

         });
  </script>
    <script id="float_divs">

  //      $(document).ready(function () {
  //          $('<div>').prop('id', '_currentDialog').dialog(
  //    {
  //        title: "Input Error",
  //        close: function () {
  //            $('#_currentDialog').remove();
  //            $('#_currentDialog').text('<i class="fa fa-envelope-open" aria-hidden="true"></i>')
  //        }
  //    }
  //);
  //      }
  //  )
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   
</asp:Content>

