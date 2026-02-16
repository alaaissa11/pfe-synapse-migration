using Domain.Entities;
using Infrastructure.Persistence;
using Queries.Inferface;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;


namespace Queries.Services
{
    public class UserAuthReadRepository : ReadOnlyRepository<UserAuth>, IUserAuthReadRepository
    {
        private readonly ISynapseContext _synapseContext;

        public UserAuthReadRepository(ISynapseContext synapseContext) : base(synapseContext)
        {
            _synapseContext = synapseContext;
        }

        public async Task<UserAuth> GetUserAuthByEmailAsync(string email, CancellationToken cancellationToken)
        {
            return await _synapseContext.UsersAuth
           .FirstOrDefaultAsync(x => x.Email == email, cancellationToken);
        }

    }


}
