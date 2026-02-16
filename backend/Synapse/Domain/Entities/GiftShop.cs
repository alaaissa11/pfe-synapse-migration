using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    /// <summary>
    /// GiftShop class
    /// </summary>
    public partial class GiftShop : Entity, IAuditable
    {
        /// <summary>
        /// Gets or sets the Id
        /// </summary>
        /// <value>
        /// The Id.
        /// </value>
        public System.Guid Id { get; set; }

        /// <summary>
        /// Gets or sets the Libelle
        /// </summary>
        /// <value>
        /// The Libelle.
        /// </value>
        public string Libelle { get; set; }

        /// <summary>
        /// Gets or sets the Icon
        /// </summary>
        /// <value>
        /// The Icon.
        /// </value>
        public string Icon { get; set; }

        /// <summary>
        /// Gets or sets the Point
        /// </summary>
        /// <value>
        /// The Point.
        /// </value>
        public int Point { get; set; }

        /// <summary>
        /// Gets or sets the Deadline
        /// </summary>
        /// <value>
        /// The Deadline.
        /// </value>
        public Nullable<System.DateTimeOffset> Deadline { get; set; }
        /// <summary>
        /// Gets or sets the Quantity
        /// </summary>
        /// <value>
        /// The Quantity.
        /// </value>
        public string Quantity { get; set; }
        /// <summary>
        /// Gets or sets the IsDeleted
        /// </summary>
        /// <value>
        /// The IsDeleted.
        /// </value>
        public Boolean IsDeleted { get; set; }

        public virtual ICollection<DemandeGiftShop> DemandeGiftShopes { get; set; }
        #region IAuditable

        /// <summary>
        /// Gets or sets the created date.
        /// </summary>
        /// <value>
        /// The created date.
        /// </value>
        [Required]
        public DateTimeOffset CreatedDate { get; set; }

        /// <summary>
        /// Gets or sets the created by.
        /// </summary>
        /// <value>
        /// The created by.
        /// </value>
        public string CreatedBy { get; set; }

        /// <summary>
        /// Gets or sets the created by identifier.
        /// </summary>
        /// <value>
        /// The created by identifier.
        /// </value>
        public string CreatedById { get; set; }

        /// <summary>
        /// Gets or sets the modified date.
        /// </summary>
        /// <value>
        /// The modified date.
        /// </value>
        public DateTimeOffset? ModifiedDate { get; set; }

        /// <summary>
        /// Gets or sets the modified by.
        /// </summary>
        /// <value>
        /// The modified by.
        /// </value>
        public string ModifiedBy { get; set; }

        /// <summary>
        /// Gets or sets the modified by identifier.
        /// </summary>
        /// <value>
        /// The modified by identifier.
        /// </value>
        public string ModifiedById { get; set; }

        #endregion
    }
}
