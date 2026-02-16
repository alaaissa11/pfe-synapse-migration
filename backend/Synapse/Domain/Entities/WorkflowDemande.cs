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
    /// WorkflowDemande class
    /// </summary>
    public partial class WorkflowDemande : Entity, IAuditable
    {
        /// <summary>
        /// Gets or sets the Id
        /// </summary>
        /// <value>
        /// The Id.
        /// </value>
        public System.Guid Id { get; set; }

        /// <summary>
        /// Gets or sets the DemandeGiftShopId
        /// </summary>
        /// <value>
        /// The DemandeGiftShopId.
        /// </value>
        public System.Guid DemandeGiftShopId { get; set; }

        /// <summary>
        /// Gets or sets the StatusDemandeId
        /// </summary>
        /// <value>
        /// The StatusDemandeId.
        /// </value>
        public System.Guid StatusDemandeId { get; set; }


        /// <summary>
        /// Gets or sets the DemandeGiftShop
        /// </summary>
        /// <value>
        /// The DemandeGiftShop.
        /// </value>
        public virtual DemandeGiftShop DemandeGiftShop { get; set; }

        /// <summary>
        /// Gets or sets the StatusDemande
        /// </summary>
        /// <value>
        /// The StatusDemande.
        /// </value>
        public virtual StatusDemande StatusDemande { get; set; }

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
