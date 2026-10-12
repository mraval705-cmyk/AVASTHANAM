using System;
using System.Web.UI;

namespace AVASTHANAM
{
    /// <summary>
    /// Clears the signed-in user's session and returns to the public home page.
    /// </summary>
    public partial class Logout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Guest/Home.aspx");
        }
    }
}
