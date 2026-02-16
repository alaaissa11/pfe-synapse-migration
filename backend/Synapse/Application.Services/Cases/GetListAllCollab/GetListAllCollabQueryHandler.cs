using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListAllCollab
{
    public class GetListAllCollabQueryHandler : IRequestHandler<GetListAllCollabQuery, object>
    {
        private readonly ISynapseContext _synapseContext;

        public GetListAllCollabQueryHandler(ISynapseContext synapseContext)
        {
            _synapseContext = synapseContext;
        }
        public async Task<object> Handle(GetListAllCollabQuery request, CancellationToken cancellationToken)
        {
            var Listuser = await _synapseContext.Users.Where(x=> !x.IsDeleted)
                  .ToListAsync(cancellationToken);
            var resultat = new List<CollabRow>();
            foreach (var u in Listuser)
            {
                var res = new CollabRow()
                {
                    Fullname = u.Nom+" "+u.Prenom,
                    Id = u.Id
                };
                resultat.Add(res);
            }
            return resultat;
        }
    }
    public class CollabRow
    {
        public Guid Id { get; set; }
        public string Fullname { get; set; }
    }
}
