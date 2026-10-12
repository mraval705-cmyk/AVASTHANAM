using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Saved places page: keeps a small list of saved property ids in ViewState.
    public partial class SavedPlaces : Page
    {
        // The saved ids live in ViewState so they survive the Remove postback.
        private List<int> SavedIds
        {
            get
            {
                List<int> list = ViewState["SavedIds"] as List<int>;
                if (list == null)
                {
                    list = new List<int>();
                    ViewState["SavedIds"] = list;
                }
                return list;
            }
            set { ViewState["SavedIds"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Start with the first three properties as a demo "saved" set.
                if (SavedIds.Count == 0)
                {
                    SavedIds = SampleData.Properties.Take(3).Select(p => p.Id).ToList();
                }
                BindSaved();
            }
        }

        private void BindSaved()
        {
            List<int> ids = SavedIds;

            // Custom PropertyFilter delegate decides which properties are saved.
            PropertyFilter isSaved = delegate (Property p) { return ids.Contains(p.Id); };
            List<Property> list = SampleData.FilterProperties(isSaved);

            rptSaved.DataSource = list;
            rptSaved.DataBind();
            lblCount.Text = list.Count.ToString();
        }

        protected void rptSaved_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                int id = int.Parse(e.CommandArgument.ToString());
                List<int> ids = SavedIds;
                ids.Remove(id);
                SavedIds = ids;

                BindSaved();
                lblMessage.Text = "Property removed from your saved places.";
            }
        }
    }
}
