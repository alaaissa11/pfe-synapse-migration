using Synapse.Application.Core;
using System;
using System.Collections.Generic;

namespace Domain.Entities
{
    public partial class User : Entity, IAuditable, ISoftDelete
    {

        public User()
        {
            userForgetPasswords = new HashSet<UserForgetPassword>();
        }

        public System.Guid Id { get; set; }
        public string Nom { get; set; }
        public string Prenom { get; set; }
        public string PhotoProfile { get; set; }
        public string Bio { get; set; }
        public string PhoneNumber { get; set; }
        public System.Guid? FunctionId { get; set; }
       

        /// <summary>
        /// represente le manager ID Si l'utilisateur est un employee
        /// </summary>
        public System.Guid? UserId { get; set; }


        public DateTimeOffset? StartMute { get; set; }
        public DateTimeOffset? EndMute { get; set; }

        public virtual ICollection<User> Employees { get; set; }
        public virtual ICollection<Recognition> Recognitions { get; set; }
        public virtual ICollection<Objectif> Objectfs { get; set; }
        public virtual UserAuth? AuthUser { get; set; }
        public virtual ICollection<Notification> Notifications { get; set; }
        public virtual ICollection<UserForgetPassword> userForgetPasswords { get; set; }
        public virtual Point Point { get; set; }
        public virtual Function? Function { get; set; }

        #region softDelete
        public bool IsDeleted { get; set; } = false; 
        public DateTimeOffset? DeletedDate { get; set; }
        #endregion


        #region Auditable
        public DateTimeOffset CreatedDate { get; set; }
        public string CreatedBy { get; set; }
        public string CreatedById { get; set; }
        public DateTimeOffset? ModifiedDate { get; set; }
        public string ModifiedBy { get; set; }
        public string ModifiedById { get; set; }

        #endregion
    }
}
