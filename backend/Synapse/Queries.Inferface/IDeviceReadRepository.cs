using Domain.Entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface IDeviceReadRepository
    {
        Task<Device> GetDeviceByTokenAndUserId(string DeviceCode,Guid UserId, CancellationToken cancellationToken);
        Task<List<Device>> GetDivicesByUsersId(List<Guid> UsersIds, CancellationToken cancellationToken);
        Task<List<Device>> GetDivicesByUserId(Guid UserId, CancellationToken cancellationToken);

    }
}
