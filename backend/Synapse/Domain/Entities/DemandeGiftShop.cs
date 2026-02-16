using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Domain.Entities
{
    /// <summary>
    /// DemandeGiftShop class
    /// </summary>
    public partial class DemandeGiftShop : Entity, IAuditable
    {
        /// <summary>
        /// Initializes a new instance of the <see cref="DemandeGiftShop"/> class.
        /// </summary>
        public DemandeGiftShop()
        {
            WorkflowDemandes = new HashSet<WorkflowDemande>();
        }

        /// <summary>
        /// Gets or sets the Id
        /// </summary>
        /// <value>
        /// The Id.
        /// </value>
        public System.Guid Id { get; set; }

        /// <summary>
        /// Gets or sets the UsersId
        /// </summary>
        /// <value>
        /// The UsersId.
        /// </value>
        public System.Guid UserId { get; set; }

        /// <summary>
        /// Gets or sets the GiftShopId
        /// </summary>
        /// <value>
        /// The GiftShopId.
        /// </value>
        public System.Guid GiftShopId { get; set; }

        /// <summary>
        /// Gets or sets the Quantity
        /// </summary>
        /// <value>
        /// The Quantity.
        /// </value>
        public string Quantity { get; set; }
        /// <summary>
        /// Gets or sets the User
        /// </summary>
        /// <value>
        /// The User.
        /// </value>
        public virtual User  User { get; set; }

        /// <summary>
        /// Gets or sets the GiftShop
        /// </summary>
        /// <value>
        /// The GiftShop.
        /// </value>
        public virtual GiftShop GiftShop { get; set; }

        /// <summary>
        /// Gets or sets the WorkflowDemandes
        /// </summary>
        /// <value>
        /// The WorkflowDemandes.
        /// </value>
        public virtual ICollection<WorkflowDemande> WorkflowDemandes { get; set; }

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
