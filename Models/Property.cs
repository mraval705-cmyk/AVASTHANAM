using System;
using System.Collections.Generic;

namespace AVASTHANAM.Models
{
    /// <summary>
    /// A single accommodation listing (hostel, PG or co-living space).
    /// This is a shared model used by Guest, Student, Owner and Admin pages.
    /// Implements the interfaces shown on the Advanced Concepts page.
    /// </summary>
    public class Property : EntityBase, ISearchable, IDisplayable, IComparable<Property>
    {
        public string Name { get; set; }
        public string City { get; set; }
        public string Area { get; set; }
        public string Address { get; set; }
        public string Type { get; set; }        // PG / Hostel / Co-Living
        public string Gender { get; set; }      // Male / Female / Co-ed
        public decimal Rent { get; set; }
        public decimal Deposit { get; set; }
        public string Distance { get; set; }    // e.g. "1.8 km from LDCE"
        public string NearbyCollege { get; set; }
        public double Rating { get; set; }
        public int ReviewCount { get; set; }
        public bool IsVerified { get; set; }
        public bool IsActive { get; set; }      // Admin can deactivate a listing
        public string OwnerName { get; set; }
        public string Description { get; set; }
        public string ImageClass { get; set; }  // CSS helper class (r1, r2, ...) or uploaded image filename
        public string GalleryImages { get; set; } // Comma-separated list of uploaded gallery images

        public string ImageUrl
        {
            get
            {
                if (string.IsNullOrEmpty(ImageClass))
                    return "~/Images/properties/r1.jpg";
                if (ImageClass.StartsWith("~") || ImageClass.StartsWith("/") || ImageClass.Contains("/"))
                    return ImageClass;
                if (ImageClass.EndsWith(".jpg", StringComparison.OrdinalIgnoreCase) ||
                    ImageClass.EndsWith(".jpeg", StringComparison.OrdinalIgnoreCase) ||
                    ImageClass.EndsWith(".png", StringComparison.OrdinalIgnoreCase) ||
                    ImageClass.EndsWith(".webp", StringComparison.OrdinalIgnoreCase))
                {
                    return "~/Images/properties/" + ImageClass;
                }
                return "~/Images/properties/" + ImageClass + ".jpg";
            }
        }

        public List<string> GalleryImageList
        {
            get
            {
                List<string> list = new List<string>();
                if (!string.IsNullOrEmpty(GalleryImages))
                {
                    var parts = GalleryImages.Split(new[] { ',', ';' }, StringSplitOptions.RemoveEmptyEntries);
                    foreach (var p in parts)
                    {
                        string item = p.Trim();
                        if (!string.IsNullOrEmpty(item))
                        {
                            if (item.StartsWith("~") || item.StartsWith("/"))
                                list.Add(item);
                            else if (item.EndsWith(".jpg", StringComparison.OrdinalIgnoreCase) ||
                                     item.EndsWith(".jpeg", StringComparison.OrdinalIgnoreCase) ||
                                     item.EndsWith(".png", StringComparison.OrdinalIgnoreCase) ||
                                     item.EndsWith(".webp", StringComparison.OrdinalIgnoreCase))
                                list.Add("~/Images/properties/" + item);
                            else
                                list.Add("~/Images/properties/" + item + ".jpg");
                        }
                    }
                }

                if (list.Count == 0)
                {
                    string main = ImageUrl;
                    list.Add(main);
                    string[] defaults = { "~/Images/properties/r2.jpg", "~/Images/properties/r3.jpg", "~/Images/properties/r4.jpg", "~/Images/properties/r5.jpg" };
                    foreach (var d in defaults)
                    {
                        if (list.Count >= 5) break;
                        if (!list.Contains(d)) list.Add(d);
                    }
                }

                while (list.Count < 5)
                {
                    list.Add(list[list.Count % Math.Max(1, list.Count)]);
                }

                return list;
            }
        }
        public List<string> Facilities { get; set; }

        // Handy display helpers so pages do not repeat formatting logic.
        public string RentText { get { return "\u20B9" + Rent.ToString("N0"); } }
        public string DepositText { get { return "\u20B9" + Deposit.ToString("N0"); } }
        public string FacilityText { get { return Facilities == null ? "" : string.Join("  ", Facilities); } }
        public string StatusText { get { return IsActive ? "Active" : "Deactivated"; } }
        public string RatingText { get { return Rating.ToString("0.0"); } }

        // --- ISearchable ---
        public bool Matches(string keyword)
        {
            if (string.IsNullOrEmpty(keyword)) return true;
            keyword = keyword.ToLower();
            return (Name != null && Name.ToLower().Contains(keyword))
                || (City != null && City.ToLower().Contains(keyword))
                || (Type != null && Type.ToLower().Contains(keyword));
        }

        // --- IDisplayable ---
        public string GetDisplayText()
        {
            return Name + " (" + City + ")";
        }

        // --- IComparable<Property> : sort by monthly rent (used in Compare logic) ---
        public int CompareTo(Property other)
        {
            if (other == null) return 1;
            return Rent.CompareTo(other.Rent);
        }

        // --- EntityBase override ---
        public override string GetSummary()
        {
            return Name + " - " + City + " (" + RentText + "/mo)";
        }
    }
}
