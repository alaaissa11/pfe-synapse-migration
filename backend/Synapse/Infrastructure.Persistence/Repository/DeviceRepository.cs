using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Infrastructure.Persistence.Repository
{
    public class DeviceRepository : Repository<Device>, IDeviceRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public DeviceRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
