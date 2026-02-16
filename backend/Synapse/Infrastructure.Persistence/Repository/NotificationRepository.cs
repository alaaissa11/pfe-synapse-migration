using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class NotificationRepository
   : Repository<Notification>, INotificationRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public NotificationRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
