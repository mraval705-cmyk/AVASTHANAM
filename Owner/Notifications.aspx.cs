using System;
using System.Collections.Generic;
using System.Web.UI;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class Notifications : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindNotifications();
            }
        }

        private void BindNotifications()
        {
            List<NotificationItem> list = SampleData.GetNotifications("Owner");
            rptNotifications.DataSource = list;
            rptNotifications.DataBind();
        }
    }
}
