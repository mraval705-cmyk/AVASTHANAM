using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using System.Threading;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Guest
{
    public partial class AdvancedConcepts : Page
    {
        // Custom delegate used to demonstrate events.
        private event PropertyAction BookingRequested;

        // 1. Interfaces: Property implements ISearchable, IDisplayable and IComparable<Property>.
        protected void btnInterface_Click(object sender, EventArgs e)
        {
            Property property = SampleData.GetProperty(1);

            string display = property.GetDisplayText();          // IDisplayable
            bool matches = property.Matches("ahmedabad");         // ISearchable

            // IComparable<Property> used through the Comparison<T> delegate.
            List<Property> cheapestFirst = SampleData.SortProperties(SampleData.Properties,
                delegate (Property a, Property b) { return a.CompareTo(b); });

            lblInterface.Text = "IDisplayable: " + display +
                " | ISearchable('ahmedabad'): " + matches +
                " | cheapest: " + cheapestFirst.First().Name;
        }

        // 2. Events: the custom PropertyAction delegate powers a simple event.
        protected void btnEvent_Click(object sender, EventArgs e)
        {
            string log = string.Empty;
            BookingRequested = null;

            BookingRequested += delegate (Property p)
            {
                log += "Handler 1: booking requested for " + p.Name + ". ";
            };
            BookingRequested += delegate (Property p)
            {
                log += "Handler 2: owner " + p.OwnerName + " was notified.";
            };

            Property property = SampleData.GetProperty(2);
            if (BookingRequested != null)
            {
                BookingRequested(property);
            }

            lblEvent.Text = log;
        }

        // 3. Indexer: the custom PropertyCollection exposes "collection[0]".
        protected void btnIndexer_Click(object sender, EventArgs e)
        {
            PropertyCollection collection = new PropertyCollection();
            foreach (Property p in SampleData.Properties)
            {
                collection.Add(p);
            }

            lblIndexer.Text = "collection[0] = " + collection[0].GetDisplayText() +
                " | collection[2] = " + collection[2].GetDisplayText() +
                " | Count = " + collection.Count;
        }

        // 4. Lambda expressions: a short filter rule passed to SampleData.
        protected void btnLambda_Click(object sender, EventArgs e)
        {
            Func<Property, bool> predicate = p => p.Rent < 8000;
            List<Property> affordable = SampleData.FilterProperties(predicate);
            lblLambda.Text = affordable.Count + " properties under ₹8,000: " +
                string.Join(", ", affordable.Select(p => p.Name));
        }

        // 5. Regular expressions: validate an email address.
        protected void btnRegex_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            if (email.Length == 0)
            {
                lblRegex.Text = "Enter an email address to validate.";
                return;
            }

            bool valid = Regex.IsMatch(email, @"^\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$");
            lblRegex.Text = valid ? "Valid email: " + email : "Invalid email: " + email;
        }

        // 6. Multi-threading: run a task on a background thread.
        protected void btnThread_Click(object sender, EventArgs e)
        {
            string result = string.Empty;
            Thread worker = new Thread(delegate ()
            {
                result = "Background thread " + Thread.CurrentThread.ManagedThreadId +
                    " read " + SampleData.Properties.Count + " properties.";
            });
            worker.Start();
            worker.Join();
            lblThread.Text = result;
        }

        // 7. Collections: generic List<T>/Dictionary<K,V> and the PropertyFilter delegate.
        protected void btnCollections_Click(object sender, EventArgs e)
        {
            List<Property> all = SampleData.Properties;                 // generic List<T>

            // Custom delegate (PropertyFilter) used as a real filter rule.
            PropertyFilter verifiedOnly = delegate (Property p) { return p.IsVerified; };
            List<Property> verified = SampleData.FilterProperties(verifiedOnly);

            Dictionary<string, int> byCity = SampleData.CountPropertiesByCity(); // Dictionary<K,V>

            ArrayList legacyList = new ArrayList();                     // non-generic collection
            legacyList.Add("PG");
            legacyList.Add("Hostel");

            lblCollections.Text = "List<Property>: " + all.Count +
                " | PropertyFilter(verified): " + verified.Count +
                " | Dictionary cities: " + byCity.Count +
                " | ArrayList: " + legacyList.Count;
        }

        // 8. LINQ: group, project and aggregate the property list.
        protected void btnLINQ_Click(object sender, EventArgs e)
        {
            var perCity = SampleData.Properties
                .Where(p => p.IsActive)
                .GroupBy(p => p.City)
                .Select(g => g.Key + " (" + g.Count() + ")");

            decimal averageRent = SampleData.Properties.Average(p => p.Rent);

            lblLINQ.Text = "Cities via LINQ: " + string.Join(", ", perCity) +
                " | Average rent: ₹" + averageRent.ToString("N0");
        }
    }
}
