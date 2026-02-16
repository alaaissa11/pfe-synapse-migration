using Domain.Entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using Synapse.Application.Core;

namespace Queries.Inferface
{
    public interface IUserAuthReadRepository
    {
        Task<UserAuth> GetUserAuthByEmailAsync(string email, CancellationToken cancellationToken);
    }
}
