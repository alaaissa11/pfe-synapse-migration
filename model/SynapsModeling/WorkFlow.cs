using  SynapsModeling.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    /// <summary>
    /// WorkFlow class
    /// </summary>
    public partial class WorkFlow : Entity, IAuditable
    {
        /// <summary>
        /// Gets or sets the Id
        /// </summary>
        /// <value>
        /// The Id.
        /// </value>
        public System.Guid Id { get; set; }
    
        /// <summary>
        /// Gets or sets the StatutId
        /// </summary>
        /// <value>
        /// The StatutId.
        /// </value>
        public System.Guid StatutId { get; set; }
    
        /// <summary>
        /// Gets or sets the ObjectifId
        /// </summary>
        /// <value>
        /// The ObjectifId.
        /// </value>
        public System.Guid ObjectifId { get; set; }
    
    
        /// <summary>
        /// Gets or sets the Statut
        /// </summary>
        /// <value>
        /// The Statut.
        /// </value>
        public virtual Statut Statut { get; set; }
    
        /// <summary>
        /// Gets or sets the Objectif
        /// </summary>
        /// <value>
        /// The Objectif.
        /// </value>
        public virtual Objectif Objectif { get; set; }
    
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
