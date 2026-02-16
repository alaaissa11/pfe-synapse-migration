using  SynapsModeling.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    /// <summary>
    /// UserAuth class
    /// </summary>
    public partial class UserAuth : Entity, IAuditable
    {
        /// <summary>
        /// Gets or sets the Id
        /// </summary>
        /// <value>
        /// The Id.
        /// </value>
        public System.Guid Id { get; set; }
    
        /// <summary>
        /// Gets or sets the Email
        /// </summary>
        /// <value>
        /// The Email.
        /// </value>
        public string Email { get; set; }
    
        /// <summary>
        /// Gets or sets the Password
        /// </summary>
        /// <value>
        /// The Password.
        /// </value>
        public string Password { get; set; }
    
        /// <summary>
        /// Gets or sets the Role
        /// </summary>
        /// <value>
        /// The Role.
        /// </value>
        public string Role { get; set; }
    
        /// <summary>
        /// Gets or sets the UsersId
        /// </summary>
        /// <value>
        /// The UsersId.
        /// </value>
        public System.Guid UsersId { get; set; }
    
        /// <summary>
        /// Gets or sets the UserForgetPasswordId
        /// </summary>
        /// <value>
        /// The UserForgetPasswordId.
        /// </value>
        public System.Guid UserForgetPasswordId { get; set; }
    
    
        /// <summary>
        /// Gets or sets the User
        /// </summary>
        /// <value>
        /// The User.
        /// </value>
        public virtual Users User { get; set; }
    
        /// <summary>
        /// Gets or sets the UserForgetPassword
        /// </summary>
        /// <value>
        /// The UserForgetPassword.
        /// </value>
        public virtual UserForgetPassword UserForgetPassword { get; set; }
    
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
