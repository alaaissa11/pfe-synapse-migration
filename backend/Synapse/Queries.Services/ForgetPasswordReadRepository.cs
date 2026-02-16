using Domain.Entities;
using Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Queries.Inferface;
using Synapse.Application.Core;
using System;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Services
{
    public class ForgetPasswordReadRepository : ReadOnlyRepository<UserForgetPassword>, IForgetPasswordReadRepository
    {
        private ISynapseContext _synapseContext;


        public ForgetPasswordReadRepository(ISynapseContext synapseContext) : base(synapseContext)
        {
            _synapseContext = synapseContext;

        }

        public async Task<bool> IsValideDefaultPassword(string DefaultPassword, Guid UserId, CancellationToken cancellationToken)
        {
            var user = await _synapseContext.UsersAuth
                .Where(x => x.UserId == UserId && x.DefaultPassword.Equals(DefaultPassword))
                .FirstOrDefaultAsync();
            if (user == null) return false;
            return true; 
           
        }

        public async Task<Boolean> IsValideGencode(string genCode, Guid UserId, CancellationToken cancellationToken)
        {
            var obj = await _synapseContext.UserForgetPasswords.Where(x => x.UserId == UserId && x.GenCode == genCode).SingleOrDefaultAsync(cancellationToken);
            if (obj == null) return false;
            int res = DateTime.Compare(DateTime.Now, obj.Expired_At.UtcDateTime.AddMinutes(60));
            if (res < 0)
                return true;
            else
                return false;


        }


    }
}
