using Domain.Entities;
using Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Queries.Inferface;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Services
{
    public class DeviceReadRepository : ReadOnlyRepository<Device>, IDeviceReadRepository
    {
        private ISynapseContext _synapseContext;

        public DeviceReadRepository(ISynapseContext synapseContext) : base(synapseContext)
        {
            _synapseContext = synapseContext;
        }

        public  async Task<Device> GetDeviceByTokenAndUserId(string DeviceCode,Guid UserId, CancellationToken cancellationToken)
        {
            return   _synapseContext.Devices
                .Include(x=>x.UserAuth)
                .Where(x => x.Token.Equals(DeviceCode) && x.UserAuth.UserId== UserId)
                .FirstOrDefault();
        }

        public async  Task<List<Device>> GetDivicesByUserId(Guid UserId, CancellationToken cancellationToken)
        {
            return await _synapseContext.Devices
                 .Include(x => x.UserAuth).ThenInclude(x => x.User)

                 .Where(x => x.UserAuth.UserId == UserId)
                 .ToListAsync(cancellationToken);
        }

        public async Task<List<Device>> GetDivicesByUsersId(List<Guid> UsersIds, CancellationToken cancellationToken)
        {
            return await _synapseContext.Devices
                 .Include(x => x.UserAuth).ThenInclude(x=>x.User)

                 .Where(x => UsersIds.Contains( x.UserAuth.UserId) )
                 .ToListAsync();
        }
    }
}
