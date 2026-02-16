using Synapse.Application.Core;
using System;
using System.ComponentModel.DataAnnotations;

namespace Domain.Entities
{
    public partial class UserForgetPassword : Entity, IAuditable
    {
        public Guid Id { get; set; }
        public string GenCode { get; set; }
        public DateTimeOffset Expired_At { get; set; }
        public Guid UserId { get; set; }
        public virtual User user { get; set; }
        [Required]
        public DateTimeOffset CreatedDate { get; set; }
        public string CreatedBy { get; set; }
        public string CreatedById { get; set; }
        public DateTimeOffset? ModifiedDate { get; set; }
        public string ModifiedBy { get; set; }
        public string ModifiedById { get; set; }
    }
}
