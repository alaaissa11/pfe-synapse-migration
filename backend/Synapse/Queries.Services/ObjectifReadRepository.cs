using Domain.Entities;
using Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Queries.Data;
using Queries.Inferface;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Services
{
    public class ObjectifReadRepository : ReadOnlyRepository<Objectif>, IObjectifReadRepository
    {
        private ISynapseContext _synapseContext;

        public ObjectifReadRepository(ISynapseContext synapseContext) : base(synapseContext)
        {
            _synapseContext = synapseContext;
        }
        public async Task<IEnumerable<Objectif>> GetAllObjectifs(CancellationToken cancelatioToken)
        {
            return await _synapseContext.Objectfs.Include(x => x.TaskObjectifs).ThenInclude(x => x.Task)
                .ThenInclude(x => x.Skill).ToListAsync(cancelatioToken);
        }

        public async Task<Objectif> GetObjectifById(Guid Id, CancellationToken cancelatioToken)
        {
            return await _synapseContext.Objectfs
                .Include(x => x.TaskObjectifs).ThenInclude(x => x.Task).ThenInclude(x => x.Skill)
                .Include(x=> x.User)
                .Where(x => x.Id == Id)
                .SingleOrDefaultAsync(cancelatioToken);
        }
        public async Task<List<Objectif>> GetObjectifByIdCollab(Guid Id, CancellationToken cancelatioToken)
        {
            return await _synapseContext.Objectfs.Include(x => x.TaskObjectifs)
                .ThenInclude(x => x.Task).ThenInclude(x=>x.Skill)
                .Where(x => x.UserId == Id).ToListAsync(cancelatioToken);
        }
        public async Task<List<Objectif>> GetObjectifByIdManager(Guid Id, CancellationToken cancelatioToken)
        {
            return await _synapseContext.Objectfs.Include(x => x.TaskObjectifs)
                .ThenInclude(x => x.Task).ThenInclude(x => x.Skill)
                .Where(x => x.UserSenderId == Id).ToListAsync(cancelatioToken);
        }

        public async Task<TaskDetails> GetTaskDetailsByIdTask(Guid TaskId, CancellationToken cancelatioToken)
        {
            return await _synapseContext.TaskObjectifs
                .Include(x => x.Task).ThenInclude(x => x.Skill).ThenInclude(x=>x.Icon)
                .Include(x => x.Objectf).ThenInclude(x => x.User)
                .Where(x => x.Id == TaskId)
                .Select(x => new TaskDetails
                {
                    Id = x.Id,
                    Description = x.Task.Description,
                    Points = x.Task.Points,
                    Skill = x.Task.SkillId != null ? new SkillDetails
                    {
                        Id = x.Task.Skill.Id,
                        Description = x.Task.Skill.Description,
                        Titre = x.Task.Skill.Titre,
                    } : new SkillDetails(),
                    Employee = x.Objectf.UserId != null ? new UserNotif
                    {
                        Id = x.Objectf.UserId.Value,
                        FullName = x.Objectf.User.Nom + " " + x.Objectf.User.Nom
                    } : new UserNotif(),
                    Manager = x.Objectf.UserSenderId.Value,


                }).FirstOrDefaultAsync(cancelatioToken);



        }
    }
}
