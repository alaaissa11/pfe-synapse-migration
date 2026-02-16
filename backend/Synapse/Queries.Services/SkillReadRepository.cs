using Domain.Entities;
using Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Services
{
    public class SkillReadRepository : ReadOnlyRepository<Skill>, ISkillReadRepository
    {
        private ISynapseContext _synapseContext;
        private readonly IConnecteurService _connecteurService;
        private IConfiguration _configuration;


        public SkillReadRepository(ISynapseContext synapseContext, IConfiguration configuration, IConnecteurService connecteurService) : base(synapseContext)
        {
            _synapseContext = synapseContext;
            _configuration = configuration;
            _connecteurService = connecteurService;
        }

        public async Task<IEnumerable<GetListSkillRow>> GetAllSkills(CancellationToken cancelatioToken)
        {
            List<GetListSkillRow> skills = await _synapseContext.Skills.Include(x => x.Tasks)
                  .Select(obj => new GetListSkillRow
                  {
                      Id = obj.Id,
                      Description = obj.Description,
                      Icon = obj.Icon,
                      titre = obj.Titre,
                      Tasks = obj.Tasks.Select(ts => new TaskRow
                      {
                          Id = ts.Id,
                          Description = ts.Description,
                          Points = ts.Points
                      }).ToList()
                  })
                  .ToListAsync(cancelatioToken);
            List<ListObjects> ListOfPictures = await _connecteurService.GetListlFile(EnvirementVarriableHelper.GetPath(_configuration, "IS"));

            foreach (var item in skills)
            {
                ListObjects Icon = ListOfPictures.Where(x => x.FilePath == item.Icon).FirstOrDefault();
                if (Icon != null)
                {
                    item.Icon = Icon.Url;
                    item.IconPath = Icon.FilePath;

                }

            }
            return skills;

        }

        public async Task<GetListSkillRow> GetSkillById(Guid SkillId, CancellationToken cancellationToken)
        {

            Skill skill = await _synapseContext.Skills.Include(x => x.Tasks).Where(x => x.Id == SkillId).SingleOrDefaultAsync(cancellationToken);
            List<TaskRow> list = new List<TaskRow>();
            foreach (var ts in skill.Tasks)
            {
                TaskRow res = new TaskRow()
                {
                    Id = ts.Id,
                    Description = ts.Description,
                    Points = ts.Points
                };
                list.Add(res);
            }
            string url = await _connecteurService.GetUrlFile(skill.Icon);
            if (url != null)
            {
                skill.Icon = url;
            }
            return new GetListSkillRow()
            {
                Id = skill.Id,
                Icon = skill.Icon,
                Description = skill.Description,
                titre = skill.Titre,
                Tasks = list

            };
        }
    }
}
