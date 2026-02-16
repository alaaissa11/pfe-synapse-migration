using  SynapsModeling.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    /// <summary>
    /// GiftedPoint class
    /// </summary>
    public partial class GiftedPoint : Entity, IAuditable
    {
        /// <summary>
        /// Gets or sets the Id
        /// </summary>
        /// <value>
        /// The Id.
        /// </value>
        public System.Guid Id { get; set; }
    
        /// <summary>
        /// Gets or sets the SenderID
        /// </summary>
        /// <value>
        /// The SenderID.
        /// </value>
        public string SenderID { get; set; }
    
        /// <summary>
        /// Gets or sets the RecepientID
        /// </summary>
        /// <value>
        /// The RecepientID.
        /// </value>
        public string RecepientID { get; set; }
    
        /// <summary>
        /// Gets or sets the PointId
        /// </summary>
        /// <value>
        /// The PointId.
        /// </value>
        public System.Guid PointId { get; set; }
    
        /// <summary>
        /// Gets or sets the PointsNumber
        /// </summary>
        /// <value>
        /// The PointsNumber.
        /// </value>
        public int PointsNumber { get; set; }
    
    
        /// <summary>
        /// Gets or sets the Point
        /// </summary>
        /// <value>
        /// The Point.
        /// </value>
        public virtual Point Point { get; set; }
    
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
