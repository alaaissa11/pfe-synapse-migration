using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.DeleteSkill
{
    public class DeleteSkillCommand :IRequest<Guid>
    {
        public DeleteSkillCommand(Guid id)
        {
            Id = id;
        }

        public Guid Id { get; set; }
    }
}
