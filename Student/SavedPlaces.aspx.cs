using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Saved places page: keeps saved property ids in SQL Server database & Session.
    public partial class SavedPlaces : Page
    {
        private string StudentEmail
        {
            get
            {
                string email = Session["UserEmail"] as string;
                return !string.IsNullOrEmpty(email) ? email : "arjun@ldce.ac.in";
            }
        }

        // The saved ids live in Session and database so they survive cross-page navigation.
        private List<int> SavedIds
        {
            get
            {
                if (Session["StudentSavedIds"] == null)
                {
                    // Load from database if available
                    List<int> dbIds = DbHelper.GetSavedPropertyIds(StudentEmail);
                    if (dbIds != null && dbIds.Count > 0)
                    {
                        Session["StudentSavedIds"] = dbIds;
                    }
                    else
                    {
                        Session["StudentSavedIds"] = new List<int>();
                    }
                }
                return (List<int>)Session["StudentSavedIds"];
            }
            set { Session["StudentSavedIds"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int addId;
                if (int.TryParse(Request.QueryString["add"], out addId) && addId > 0)
                {
                    List<int> list = SavedIds;
                    if (!list.Contains(addId))
                    {
                        list.Add(addId);
                        SavedIds = list;
                        DbHelper.SaveProperty(StudentEmail, addId);
                    }
                }
                else if (Session["StudentSavedInitialSeed"] == null && SavedIds.Count == 0 && StudentEmail == "arjun@ldce.ac.in")
                {
                    Session["StudentSavedInitialSeed"] = true;
                    // Start with the first two properties as a demo "saved" set if none saved yet.
                    List<int> defaults = SampleData.Properties.Take(2).Select(p => p.Id).ToList();
                    SavedIds = defaults;
                    foreach (int id in defaults)
                    {
                        DbHelper.SaveProperty(StudentEmail, id);
                    }
                }
                BindSaved();
            }
        }

        private void BindSaved()
        {
            List<int> ids = SavedIds;

            // Custom PropertyFilter delegate decides which properties are saved (College OOP requirement)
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
                DbHelper.RemoveSavedProperty(StudentEmail, id);

                BindSaved();
                lblMessage.Text = "Property removed from your saved places.";
            }
        }
    }
}
