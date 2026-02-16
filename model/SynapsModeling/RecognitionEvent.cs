using  SynapsModeling.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    /// <summary>
    /// RecognitionEvent class
    /// </summary>
    public partial class RecognitionEvent : Entity, IAuditable
    {
        /// <summary>
        /// Gets or sets the Id
        /// </summary>
        /// <value>
        /// The Id.
        /// </value>
        public System.Guid Id { get; set; }
    
        /// <summary>
        /// Gets or sets the RecognitionId
        /// </summary>
        /// <value>
        /// The RecognitionId.
        /// </value>
        public Nullable<System.Guid> RecognitionId { get; set; }
    
        /// <summary>
        /// Gets or sets the CommentMessage
        /// </summary>
        /// <value>
        /// The CommentMessage.
        /// </value>
        public string CommentMessage { get; set; }
    
        /// <summary>
        /// Gets or sets the EventTypeId
        /// </summary>
        /// <value>
        /// The EventTypeId.
        /// </value>
        public System.Guid EventTypeId { get; set; }
    
    
        /// <summary>
        /// Gets or sets the Recognition
        /// </summary>
        /// <value>
        /// The Recognition.
        /// </value>
        public virtual Recognition Recognition { get; set; }
    
        /// <summary>
        /// Gets or sets the EventType
        /// </summary>
        /// <value>
        /// The EventType.
        /// </value>
        public virtual EventType EventType { get; set; }
    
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
