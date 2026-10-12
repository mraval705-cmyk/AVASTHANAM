using System;
using System.Web.UI;

namespace AVASTHANAM
{
    /// <summary>
    /// Standalone layout used only by the authentication screens
    /// (Student/Owner login, student/owner signup and admin login).
    /// It deliberately has no public header or footer, matching the Figma design.
    /// </summary>
    public partial class AuthMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }
    }
}
