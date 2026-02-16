using Domain.Entities;
using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetlistSkill
{
    public class GetListSkillCommand : IRequest<GetListSkillRow>
    {
        public GetListSkillCommand(Guid id)
        {
            Id = id;
        }

        public Guid Id { get; set; }
    }
}
