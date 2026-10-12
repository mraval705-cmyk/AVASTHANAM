using System;

namespace AVASTHANAM.Models
{
    /// <summary>
    /// An accommodation request/booking sent by a student to a property owner.
    /// </summary>
    public class Booking
    {
        public int Id { get; set; }
        public string Code { get; set; }
        public string StudentName { get; set; }
        public string StudentEmail { get; set; }
        public string StudentPhone { get; set; }
        public string StudentCollege { get; set; }
        public string StudentCourse { get; set; }
        public string PropertyName { get; set; }
        public string OwnerName { get; set; }
        public string RoomType { get; set; }
        public decimal Rent { get; set; }
        public DateTime RequestDate { get; set; }
        public DateTime MoveInDate { get; set; }
        public string Status { get; set; }      // Pending / Accepted / Rejected / Cancelled
        public string Message { get; set; }
        public string Guardian { get; set; }
        public string Duration { get; set; }

        public string RentText { get { return "\u20B9" + Rent.ToString("N0"); } }
        public string RequestDateText { get { return RequestDate.ToString("dd MMM yyyy"); } }
        public string RequestDateShort { get { return RequestDate.ToString("dd MMM"); } }
        public string MoveInText { get { return MoveInDate.ToString("dd MMM yyyy"); } }
        public string StatusClass { get { return Status.ToLower(); } }
        public string Initial { get { return string.IsNullOrEmpty(StudentName) ? "?" : StudentName.Substring(0, 1).ToUpper(); } }
    }
}
