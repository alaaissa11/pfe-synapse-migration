using  SynapsModeling.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    /// <summary>
    /// Point class
    /// </summary>
    public partial class Point : Entity, IAuditable
    {
        /// <summary>
        /// Initializes a new instance of the <see cref="Point"/> class.
        /// </summary>
        public Point()
        {
            GiftedPoints = new HashSet<GiftedPoint>();
            CollectedPoints = new HashSet<CollectedPoint>();
        }
    
        /// <summary>
        /// Gets or sets the Id
        /// </summary>
        /// <value>
        /// The Id.
        /// </value>
        public System.Guid Id { get; set; }
    
        /// <summary>
        /// Gets or sets the CollectedPointsSum
        /// </summary>
        /// <value>
        /// The CollectedPointsSum.
        /// </value>
        public int CollectedPointsSum { get; set; }
    
        /// <summary>
        /// Gets or sets the UsersId
        /// </summary>
        /// <value>
        /// The UsersId.
        /// </value>
        public System.Guid UsersId { get; set; }
    
        /// <summary>
        /// Gets or sets the GiftedPointsSum
        /// </summary>
        /// <value>
        /// The GiftedPointsSum.
        /// </value>
        public int GiftedPointsSum { get; set; }
    
    
        /// <summary>
        /// Gets or sets the User
        /// </summary>
        /// <value>
        /// The User.
        /// </value>
        public virtual Users User { get; set; }
    
        /// <summary>
        /// Gets or sets the GiftedPoints
        /// </summary>
        /// <value>
        /// The GiftedPoints.
        /// </value>
        public virtual ICollection<GiftedPoint> GiftedPoints { get; set; }
    
        /// <summary>
        /// Gets or sets the CollectedPoints
        /// </summary>
        /// <value>
        /// The CollectedPoints.
        /// </value>
        public virtual ICollection<CollectedPoint> CollectedPoints { get; set; }
    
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
