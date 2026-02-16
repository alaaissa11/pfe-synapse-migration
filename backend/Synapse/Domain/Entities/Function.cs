using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Domain.Entities
{
    public class Function : Entity, IAuditable
    {
        public System.Guid Id { get; set; }
        public string Description { get; set; }
        /// <summary>
        /// Representes the Responsability Level of the function  : 
        /// <para>[0] : High </para>  
        /// <para>[1] : Medium </para> 
        /// <para>[2] : Low </para> 
        /// </summary> 
        public int ResponsabiltyLevel { get; set; }
        public Nullable<System.Guid> DepartmentId { get; set; }
        public virtual ICollection<User> Users { get; set; }

        public virtual Department? Department { get; set; }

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
