using System;

namespace AVASTHANAM.Models
{
    /// <summary>
    /// A student review left for a property. Owners can reply to a review.
    /// </summary>
    public class Review
    {
        public int Id { get; set; }
        public string StudentName { get; set; }
        public string College { get; set; }
        public string PropertyName { get; set; }
        public int Rating { get; set; }         // 1..5
        public DateTime Date { get; set; }
        public string Comment { get; set; }
        public string OwnerReply { get; set; }

        public string DateText { get { return Date.ToString("dd MMM yyyy"); } }
        public string Initial { get { return string.IsNullOrEmpty(StudentName) ? "?" : StudentName.Substring(0, 1).ToUpper(); } }

        // Builds a star string such as "★★★★☆" (5 slots).
        public string Stars
        {
            get
            {
                int filled = Rating < 0 ? 0 : (Rating > 5 ? 5 : Rating);
                return new string('\u2605', filled) + new string('\u2606', 5 - filled);
            }
        }
    }
}
