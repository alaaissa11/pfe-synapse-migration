using Infrastructure.Persistence;
using MediatR;
using Queries.Inferface;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetAllSkills
{
    public class GetAllSkillsQueryHandler : IRequestHandler<GetAllSkillsQuery, object>
    {

        private readonly ISkillReadRepository _skillReadRepository;
        private readonly ISynapseContext _synapseContext;

        public GetAllSkillsQueryHandler(ISkillReadRepository skillReadRepository, ISynapseContext synapseContext)
        {
            _skillReadRepository = skillReadRepository;
            _synapseContext = synapseContext;
        }
        public async Task<object> Handle(GetAllSkillsQuery request, CancellationToken cancellationToken)
        {
            return await _skillReadRepository.GetAllSkills(cancellationToken);
        }
    }
}
