using Domain.Entities;
using MediatR;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetlistSkill
{
    public class GetListSkillCommandHandler : IRequestHandler<GetListSkillCommand, GetListSkillRow>
    {
        private readonly ISkillReadRepository _skillReadRepository;

        public GetListSkillCommandHandler(ISkillReadRepository skillReadRepository)
        {
            _skillReadRepository = skillReadRepository;
        }

        public async  Task<GetListSkillRow> Handle(GetListSkillCommand request, CancellationToken cancellationToken)
        {
            return await  _skillReadRepository.GetSkillById(request.Id, cancellationToken);
        }
    }
}
