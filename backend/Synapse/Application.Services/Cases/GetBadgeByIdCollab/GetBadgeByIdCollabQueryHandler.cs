using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetBadgeByIdCollab
{
    public class GetBadgeByIdCollabQueryHandler : IRequestHandler<GetBadgeByIdCollabQuery, object>
    {
        private readonly ISynapseContext _synapseContext;
        private readonly IConnecteurService _connecteurService;

        public GetBadgeByIdCollabQueryHandler(ISynapseContext synapseContext, IConnecteurService connecteurService)
        {
            _synapseContext = synapseContext;
            _connecteurService = connecteurService;
        }

        public async Task<object> Handle(GetBadgeByIdCollabQuery request, CancellationToken cancellationToken)
        {
            var badgelist = await _synapseContext.Badges.Where(x => x.IdUser == request.IdUser).ToListAsync(cancellationToken);
            var resultat = new List<BadgeRow>();
            foreach(var badge in badgelist)
            {
                var skill = await _synapseContext.Skills.Where(x => x.Id == badge.IdSkill).SingleOrDefaultAsync(cancellationToken);
                var bdg = new BadgeRow()
                {

                    icon = skill.Icon != null ? await _connecteurService.GetUrlFile(skill.Icon) : ""
                };
                resultat.Add(bdg) ;
            }
            return resultat;
        }
        public class BadgeRow
        {
            public string icon { get; set; }
        }
    }
}
