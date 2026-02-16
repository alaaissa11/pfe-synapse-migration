using  SynapsModeling.Core;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    /// <summary>
    /// Users class
    /// </summary>
    public partial class Users : Entity, IAuditable
    {
        /// <summary>
        /// Initializes a new instance of the <see cref="Users"/> class.
        /// </summary>
        public Users()
        {
            UserForgetPasswords1 = new HashSet<UserForgetPassword>();
            UserAuths = new HashSet<UserAuth>();
            Points = new HashSet<Point>();
            Users1 = new HashSet<Users>();
            Notifications = new HashSet<Notification>();
            Recognitions = new HashSet<Recognition>();
            Objectifs = new HashSet<Objectif>();
            DemandeGiftShops = new HashSet<DemandeGiftShop>();
        }
    
        /// <summary>
        /// Gets or sets the Id
        /// </summary>
        /// <value>
        /// The Id.
        /// </value>
        public System.Guid Id { get; set; }
    
        /// <summary>
        /// Gets or sets the Nom
        /// </summary>
        /// <value>
        /// The Nom.
        /// </value>
        public string Nom { get; set; }
    
        /// <summary>
        /// Gets or sets the Prenom
        /// </summary>
        /// <value>
        /// The Prenom.
        /// </value>
        public string Prenom { get; set; }
    
        /// <summary>
        /// Gets or sets the PhotoProfile
        /// </summary>
        /// <value>
        /// The PhotoProfile.
        /// </value>
        public string PhotoProfile { get; set; }
    
        /// <summary>
        /// Gets or sets the Bio
        /// </summary>
        /// <value>
        /// The Bio.
        /// </value>
        public string Bio { get; set; }
    
        /// <summary>
        /// Gets or sets the UsersId
        /// </summary>
        /// <value>
        /// The UsersId.
        /// </value>
        public System.Guid UsersId { get; set; }
    
        /// <summary>
        /// Gets or sets the function
        /// </summary>
        /// <value>
        /// The function.
        /// </value>
        public string function { get; set; }
    
        /// <summary>
        /// Gets or sets the PhoneNumber
        /// </summary>
        /// <value>
        /// The PhoneNumber.
        /// </value>
        public string PhoneNumber { get; set; }
    
        /// <summary>
        /// Gets or sets the DepartmentId
        /// </summary>
        /// <value>
        /// The DepartmentId.
        /// </value>
        public System.Guid DepartmentId { get; set; }
    
    
        /// <summary>
        /// Gets or sets the UserForgetPasswords1
        /// </summary>
        /// <value>
        /// The UserForgetPasswords1.
        /// </value>
        public virtual ICollection<UserForgetPassword> UserForgetPasswords1 { get; set; }
    
        /// <summary>
        /// Gets or sets the UserAuths
        /// </summary>
        /// <value>
        /// The UserAuths.
        /// </value>
        public virtual ICollection<UserAuth> UserAuths { get; set; }
    
        /// <summary>
        /// Gets or sets the Points
        /// </summary>
        /// <value>
        /// The Points.
        /// </value>
        public virtual ICollection<Point> Points { get; set; }
    
        /// <summary>
        /// Gets or sets the Users1
        /// </summary>
        /// <value>
        /// The Users1.
        /// </value>
        public virtual ICollection<Users> Users1 { get; set; }
    
        /// <summary>
        /// Gets or sets the User
        /// </summary>
        /// <value>
        /// The User.
        /// </value>
        public virtual Users User { get; set; }
    
        /// <summary>
        /// Gets or sets the Notifications
        /// </summary>
        /// <value>
        /// The Notifications.
        /// </value>
        public virtual ICollection<Notification> Notifications { get; set; }
    
        /// <summary>
        /// Gets or sets the Recognitions
        /// </summary>
        /// <value>
        /// The Recognitions.
        /// </value>
        public virtual ICollection<Recognition> Recognitions { get; set; }
    
        /// <summary>
        /// Gets or sets the Objectifs
        /// </summary>
        /// <value>
        /// The Objectifs.
        /// </value>
        public virtual ICollection<Objectif> Objectifs { get; set; }
    
        /// <summary>
        /// Gets or sets the Department
        /// </summary>
        /// <value>
        /// The Department.
        /// </value>
        public virtual Department Department { get; set; }
    
        /// <summary>
        /// Gets or sets the DemandeGiftShops
        /// </summary>
        /// <value>
        /// The DemandeGiftShops.
        /// </value>
        public virtual ICollection<DemandeGiftShop> DemandeGiftShops { get; set; }
    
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
