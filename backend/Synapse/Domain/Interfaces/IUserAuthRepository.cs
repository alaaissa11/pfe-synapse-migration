using Domain.Entities;
using Synapse.Application.Core;
using System.Threading.Tasks;
using System.Threading;

namespace Domain.Interfaces
{
    public interface IUserAuthRepository : IRepository<UserAuth>
    {
        
    }
}
