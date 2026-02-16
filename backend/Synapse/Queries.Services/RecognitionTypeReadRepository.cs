using Domain.Entities;
using Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Services
{
    public class RecognitionTypeReadRepository : ReadOnlyRepository<RecognitionType>, IRecognitionTypeReadRepository
    {
        private ISynapseContext _synapseContext;
        private readonly IConnecteurService _connecteurService;
        private IConfiguration _configuration;


        public RecognitionTypeReadRepository(IConfiguration configuration, ISynapseContext synapseContext, IConnecteurService connecteurService) : base(synapseContext)
        {
            _configuration = configuration;
            _synapseContext = synapseContext;
            _connecteurService = connecteurService;

        }

        public async Task<List<RecognitionTypeRow>> GetAllRecognitionType(CancellationToken cancellationToken)
        {
            string path = EnvirementVarriableHelper.GetPath(_configuration,"IM");
            //string path1 = "/LOCAL/ICONESD/IM/";
            List<ListObjects> ListIcones = await _connecteurService.GetListlFile(path);
            var l =  await _synapseContext.RecognitionTypes
               .OrderBy(x => x.Libelle)
               .ToListAsync(cancellationToken);

            var outputs = new List<RecognitionTypeRow>();
            foreach (var item in l)
            {
                var Output = new RecognitionTypeRow
                {
                    Id = item.Id,
                    Code = item.Code,
                    Libelle = item.Libelle,
                    IconPath= item.IconPath,
                    Url = ListIcones.Where(y =>
                    y.FilePath.Equals(item.IconPath))
                    .Select(y => y.Url)
                    .FirstOrDefault()
                };
                outputs.Add(Output);
            }
            return outputs; 
        }

        public async Task<RecognitionTypeRow> GetRecognitionTypeById(Guid recognitionTypeId, CancellationToken cancellationToken)
        {
            
            return await _synapseContext.RecognitionTypes
                           .Where(x => x.Id == recognitionTypeId)
                           .Select(x => new RecognitionTypeRow
                               {
                                   Id = x.Id,
                                   Code = x.Code,
                                   Libelle = x.Libelle,
                                   IconPath = _connecteurService.GetUrlFile(x.IconPath).Result
                               }
                           )
                           .FirstOrDefaultAsync(cancellationToken);
        }

        public async Task<Guid> GetTypeEventByCode(string code, CancellationToken cancellationToken)
        {
            return await _synapseContext.EventTypes
                 .Where(x => x.Code == code)
                 .Select(x => x.Id).FirstOrDefaultAsync(cancellationToken);
        }
    }
}
