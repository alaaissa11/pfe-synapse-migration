using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListGiftFiltred
{
    public class GetListGiftFiltredQueryHandler : IRequestHandler<GetListGiftFiltredQuery, object>
    {
        private readonly ISynapseContext _synapseContext;
        private readonly IGiftReadRepository  _giftReadRepository;

        public GetListGiftFiltredQueryHandler(ISynapseContext synapseContext, IGiftReadRepository giftReadRepository)
        {
            _synapseContext = synapseContext;
            _giftReadRepository = giftReadRepository;
        }

        public async Task<object> Handle(GetListGiftFiltredQuery request, CancellationToken cancellationToken)
        {
            return await _giftReadRepository.GetListGiftFiltred(cancellationToken);
           
        }
    }
 
}
