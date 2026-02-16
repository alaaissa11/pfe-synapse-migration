using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;
using Task = Domain.Entities.Task;

namespace Application.Services.Cases.UpdateSkills
{
    public class UpdateSkillCommandHandler : IRequestHandler<UpdateSkillCommand, Guid>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private ISynapseContext _synapseContext;

        public UpdateSkillCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, ISynapseContext synapseContext)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _synapseContext = synapseContext;
        }

        public async Task<Guid> Handle(UpdateSkillCommand request, CancellationToken cancellationToken)
        {
            var skill = await _synapseUnitOfWork.SkillRepository.FindAsync(cancellationToken, request.Id);

            skill.Titre = request.titre;
            skill.Description = request.Description;
            skill.Icon = request.icon;

            await _synapseUnitOfWork.SkillRepository.UpdateAsync(skill, cancellationToken);
            await _synapseUnitOfWork.SaveAsync(cancellationToken);
            // Add new task 
            foreach (var Newtask in request.Newtasks)
            {
                Domain.Entities.Task ts = new Domain.Entities.Task()
                {
                    Description = Newtask.Description,
                    Points = Newtask.Points,
                    SkillId = skill.Id
                };
                await _synapseUnitOfWork.taskRepository.AddAsync(ts, cancellationToken);
                await _synapseUnitOfWork.SaveAsync(cancellationToken);
            }
            // Update task 
            foreach (var Newtask in request.UpdatedTasks)
            {
                var task = await _synapseUnitOfWork.taskRepository.FindAsync(cancellationToken, Newtask.IdTask);
                task.Description = Newtask.Description;
                task.Points = Newtask.Points;


                await _synapseUnitOfWork.taskRepository.UpdateAsync(task, cancellationToken);
                await _synapseUnitOfWork.SaveAsync(cancellationToken);
            }
            // Delete task 
            foreach (var taskid in request.DeletedTasksId)
            {
                Task task = await _synapseUnitOfWork.taskRepository.FindAsync(cancellationToken, taskid);
                List<TaskObjectif> taskObjectifs = _synapseContext.TaskObjectifs
                    .Include(x => x.Task).Where(x => x.TaskId != taskid).ToList();
                if (taskObjectifs.Count < 0)
                {
                    _synapseUnitOfWork.taskRepository.Remove(task);
                    await _synapseUnitOfWork.SaveAsync(cancellationToken);
                }

            }

            return skill.Id;

        }
    }
}
