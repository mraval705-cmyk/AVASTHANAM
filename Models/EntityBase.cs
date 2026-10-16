using System;

namespace AVASTHANAM.Models
{
    /// <summary>
    /// Abstract base class for core entities in the AVASTHANAM application.
    /// Demonstrates the object-oriented concept of Abstract Classes as required
    /// by the college assignment.
    /// </summary>
    public abstract class EntityBase
    {
        public int Id { get; set; }

        /// <summary>
        /// Derived classes must provide a human-readable summary of the entity.
        /// </summary>
        public abstract string GetSummary();
    }
}
