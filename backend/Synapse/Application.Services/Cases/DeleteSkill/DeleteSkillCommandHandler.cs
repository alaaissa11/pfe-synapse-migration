using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.DeleteSkill
{
    public class DeleteSkillCommandHandler : IRequestHandler<DeleteSkillCommand, Guid>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private ISynapseContext _synapseContext;

        public DeleteSkillCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, ISynapseContext synapseContext)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _synapseContext = synapseContext;
        }

        public async Task<Guid> Handle(DeleteSkillCommand request, CancellationToken cancellationToken)
        {
            Skill entity = await _synapseContext.Skills
                .Include(x => x.Tasks).Where(x => x.Id == request.Id).FirstOrDefaultAsync(cancellationToken);
            List<TaskObjectif> taskObjectifs = _synapseContext.TaskObjectifs.Include(x=>x.Task).Where(x => x.Task.SkillId == request.Id).ToList();
            List<Badge> badges = await _synapseContext.Badges.Where(x => x.IdSkill == request.Id).ToListAsync(cancellationToken);
            if (taskObjectifs.Count >0 || badges.Count >0)
            {
                return Guid.Empty;
            }
            else
            {
                _synapseUnitOfWork.SkillRepository.Remove(entity);
                await _synapseUnitOfWork.SaveAsync(cancellationToken);
                return entity.Id;

            }
        }
    }
}
