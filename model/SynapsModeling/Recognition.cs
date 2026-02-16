using  SynapsModeling.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    /// <summary>
    /// Recognition class
    /// </summary>
    public partial class Recognition : Entity, IAuditable
    {
        /// <summary>
        /// Initializes a new instance of the <see cref="Recognition"/> class.
        /// </summary>
        public Recognition()
        {
            Files = new HashSet<File>();
            RecognitionEvents = new HashSet<RecognitionEvent>();
        }
    
        /// <summary>
        /// Gets or sets the Id
        /// </summary>
        /// <value>
        /// The Id.
        /// </value>
        public System.Guid Id { get; set; }
    
        /// <summary>
        /// Gets or sets the Visible
        /// </summary>
        /// <value>
        /// The Visible.
        /// </value>
        public bool Visible { get; set; }
    
        /// <summary>
        /// Gets or sets the PointsNumber
        /// </summary>
        /// <value>
        /// The PointsNumber.
        /// </value>
        public int PointsNumber { get; set; }
    
        /// <summary>
        /// Gets or sets the Message
        /// </summary>
        /// <value>
        /// The Message.
        /// </value>
        public string Message { get; set; }
    
        /// <summary>
        /// Gets or sets the UsersId
        /// </summary>
        /// <value>
        /// The UsersId.
        /// </value>
        public System.Guid UsersId { get; set; }
    
        /// <summary>
        /// Gets or sets the RecognitionTypeId
        /// </summary>
        /// <value>
        /// The RecognitionTypeId.
        /// </value>
        public System.Guid RecognitionTypeId { get; set; }
    
        /// <summary>
        /// Gets or sets the SenderId
        /// </summary>
        /// <value>
        /// The SenderId.
        /// </value>
        public System.Guid SenderId { get; set; }
    
    
        /// <summary>
        /// Gets or sets the User
        /// </summary>
        /// <value>
        /// The User.
        /// </value>
        public virtual Users User { get; set; }
    
        /// <summary>
        /// Gets or sets the Files
        /// </summary>
        /// <value>
        /// The Files.
        /// </value>
        public virtual ICollection<File> Files { get; set; }
    
        /// <summary>
        /// Gets or sets the RecognitionEvents
        /// </summary>
        /// <value>
        /// The RecognitionEvents.
        /// </value>
        public virtual ICollection<RecognitionEvent> RecognitionEvents { get; set; }
    
        /// <summary>
        /// Gets or sets the RecognitionType
        /// </summary>
        /// <value>
        /// The RecognitionType.
        /// </value>
        public virtual RecognitionType RecognitionType { get; set; }
    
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
