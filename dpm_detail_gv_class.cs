using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;

namespace TIM_App
{
    public class dpm_detail_gv_class : ITemplate
    {
        Control parent;
        object masterKey;
        ASPxGridView detailGrid;

        public dpm_detail_gv_class(ASPxGridView grid)
        {
            this.detailGrid = grid;

        }


        public void InstantiateIn(Control container)
        {
            parent = container;
            masterKey = ((GridViewDetailRowTemplateContainer)parent).KeyValue;
            parent.Controls.Add(detailGrid);

        }
    }
}