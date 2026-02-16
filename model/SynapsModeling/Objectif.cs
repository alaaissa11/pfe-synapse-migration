using  SynapsModeling.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    /// <summary>
    /// Objectif class
    /// </summary>
    public partial class Objectif : Entity, IAuditable
    {
        /// <summary>
        /// Initializes a new instance of the <see cref="Objectif"/> class.
        /// </summary>
        public Objectif()
        {
            Tasks = new HashSet<Task>();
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
        /// Gets or sets the Description
        /// </summary>
        /// <value>
        /// The Description.
        /// </value>
        public string Description { get; set; }
    
        /// <summary>
        /// Gets or sets the Note
        /// </summary>
        /// <value>
        /// The Note.
        /// </value>
        public string Note { get; set; }
    
        /// <summary>
        /// Gets or sets the Points
        /// </summary>
        /// <value>
        /// The Points.
        /// </value>
        public string Points { get; set; }
    
        /// <summary>
        /// Gets or sets the Comment
        /// </summary>
        /// <value>
        /// The Comment.
        /// </value>
        public string Comment { get; set; }
    
        /// <summary>
        /// Gets or sets the UsersId
        /// </summary>
        /// <value>
        /// The UsersId.
        /// </value>
        public Nullable<System.Guid> UsersId { get; set; }
    
    
        /// <summary>
        /// Gets or sets the User
        /// </summary>
        /// <value>
        /// The User.
        /// </value>
        public virtual Users User { get; set; }
    
        /// <summary>
        /// Gets or sets the Tasks
        /// </summary>
        /// <value>
        /// The Tasks.
        /// </value>
        public virtual ICollection<Task> Tasks { get; set; }
    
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
