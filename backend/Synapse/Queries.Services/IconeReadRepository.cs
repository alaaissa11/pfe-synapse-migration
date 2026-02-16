using Domain.Entities;
using Infrastructure.Persistence;
using Queries.Data;
using Queries.Inferface;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Services
{
    public class IconeReadRepository : ReadOnlyRepository<Icone>, IIconeReadRepository
    {
        private ISynapseContext _synapseContext;

        public IconeReadRepository(ISynapseContext synapseContext) : base(synapseContext)
        {
            _synapseContext = synapseContext;
        }

        public async Task<List<IconModel>> GetAllIcones(CancellationToken cancellationToken)
        {

            return _synapseContext.Icones.Select(x => new IconModel
            {
                id = x.Id,
                Name = x.Name,
                Type = x.Type,
                IconeName = x.IconeName,
                FullPath = x.Path
            }).ToList();
        }

        public async  Task<IconModel> GetIconeById(Guid id, CancellationToken cancellationToken)
        {
            return  _synapseContext.Icones
                .Where(x => x.Id == id)
                .Select(x => new IconModel
                {
                    id = x.Id,
                    Name = x.Name,
                    Type = x.Type,
                    IconeName=x.IconeName,
                    FullPath = x.Path
                }).FirstOrDefault();
        }

        public async Task<IconModel> GetIconeByNameAndType(string IconeName, string Type, CancellationToken cancellationToken)
        {
            return _synapseContext.Icones
                .Where(x => x.IconeName.Equals(IconeName)
                       && x.Type.ToUpper().Equals(Type.ToUpper()))
                .Select(x => new IconModel
                {
                    id = x.Id,
                    Name = x.Name,
                    Type = x.Type,
                    IconeName = x.IconeName,
                    FullPath = x.Path
                }).FirstOrDefault();
        }

        public async  Task<List<IconModel>> GetIconeByType(string Type, CancellationToken cancellationToken)
        {
            return _synapseContext.Icones
              .Where(x =>  x.Type.ToUpper().Equals(Type.ToUpper()))
              .Select(x => new IconModel
              {
                  id = x.Id,              
                  Type=x.Type,
                  IconeName = x.IconeName,
                 
              }).ToList();
        }
    }
}
