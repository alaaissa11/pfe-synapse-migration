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
    /// StatusDemande class
    /// </summary>
    public partial class StatusDemande : Entity, IAuditable
    {
        /// <summary>
        /// Initializes a new instance of the <see cref="StatusDemande"/> class.
        /// </summary>
        public StatusDemande()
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
        /// Gets or sets the Code
        /// </summary>
        /// <value>
        /// The Code.
        /// </value>
        public string Code { get; set; }

        /// <summary>
        /// Gets or sets the Libelle
        /// </summary>
        /// <value>
        /// The Libelle.
        /// </value>
        public string Libelle { get; set; }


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
