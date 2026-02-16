using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class UserAuthRepository : Repository<UserAuth>, IUserAuthRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public UserAuthRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
