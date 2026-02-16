using  SynapsModeling.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    /// <summary>
    /// Statut class
    /// </summary>
    public partial class Statut : Entity, IAuditable
    {
        /// <summary>
        /// Initializes a new instance of the <see cref="Statut"/> class.
        /// </summary>
        public Statut()
        {
            WorkFlows = new HashSet<WorkFlow>();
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
        /// Gets or sets the Name
        /// </summary>
        /// <value>
        /// The Name.
        /// </value>
        public string Name { get; set; }
    
    
        /// <summary>
        /// Gets or sets the WorkFlows
        /// </summary>
        /// <value>
        /// The WorkFlows.
        /// </value>
        public virtual ICollection<WorkFlow> WorkFlows { get; set; }
    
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
