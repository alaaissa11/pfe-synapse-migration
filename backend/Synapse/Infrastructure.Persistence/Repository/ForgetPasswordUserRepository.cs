using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class ForgetPasswordUserRepository : Repository<UserForgetPassword>, IForgetPasswordUserRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public ForgetPasswordUserRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
