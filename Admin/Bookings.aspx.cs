using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Admin
{
    public partial class Bookings : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindBookings();
            }
        }

        // Collection + filtering, then a Comparison<T> delegate for sorting.
        private void BindBookings()
        {
            string status = ddlStatus.SelectedValue;

            List<Booking> list = AVASTHANAM.DataAccess.DbHelper.GetAllBookings();
            if (list == null || list.Count == 0)
            {
                list = SampleData.Bookings;
            }
            if (!string.IsNullOrEmpty(status))
            {
                list = list.Where(b => b.Status == status).ToList();
            }

            // Comparison<T> delegate: newest requests first.
            Comparison<Booking> byDate = delegate(Booking a, Booking b)
            {
                return b.RequestDate.CompareTo(a.RequestDate);
            };

            list = new List<Booking>(list);
            list.Sort(byDate);

            rptBookings.DataSource = list;
            rptBookings.DataBind();
            litCount.Text = list.Count.ToString();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindBookings();
        }
    }
}
