using  SynapsModeling.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    /// <summary>
    /// UserForgetPassword class
    /// </summary>
    public partial class UserForgetPassword : Entity, IAuditable
    {
        /// <summary>
        /// Initializes a new instance of the <see cref="UserForgetPassword"/> class.
        /// </summary>
        public UserForgetPassword()
        {
            UserAuths = new HashSet<UserAuth>();
        }
    
        /// <summary>
        /// Gets or sets the Id
        /// </summary>
        /// <value>
        /// The Id.
        /// </value>
        public System.Guid Id { get; set; }
    
        /// <summary>
        /// Gets or sets the GenCode
        /// </summary>
        /// <value>
        /// The GenCode.
        /// </value>
        public string GenCode { get; set; }
    
        /// <summary>
        /// Gets or sets the Expired_At
        /// </summary>
        /// <value>
        /// The Expired_At.
        /// </value>
        public System.DateTimeOffset Expired_At { get; set; }
    
        /// <summary>
        /// Gets or sets the UsersId
        /// </summary>
        /// <value>
        /// The UsersId.
        /// </value>
        public System.Guid UsersId { get; set; }
    
    
        /// <summary>
        /// Gets or sets the User
        /// </summary>
        /// <value>
        /// The User.
        /// </value>
        public virtual Users User { get; set; }
    
        /// <summary>
        /// Gets or sets the UserAuths
        /// </summary>
        /// <value>
        /// The UserAuths.
        /// </value>
        public virtual ICollection<UserAuth> UserAuths { get; set; }
    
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
