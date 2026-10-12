namespace AVASTHANAM.Models
{
    /// <summary>
    /// A room (bed inventory) that belongs to a <see cref="Property"/>.
    /// </summary>
    public class Room
    {
        public int Id { get; set; }
        public int PropertyId { get; set; }
        public string PropertyName { get; set; }
        public string Number { get; set; }
        public string Type { get; set; }        // Single / Double Sharing / Triple Sharing
        public int Capacity { get; set; }
        public int Occupied { get; set; }
        public decimal Rent { get; set; }
        public string Status { get; set; }      // Available / Partial / Full / Maintenance

        public int Available { get { return Capacity - Occupied; } }
        public string RentText { get { return "\u20B9" + Rent.ToString("N0"); } }
        public string StatusClass { get { return Status.ToLower(); } }
    }
}
