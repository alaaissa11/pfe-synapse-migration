using Domain.Entities;
using Domain.Interfaces;
using Microsoft.EntityFrameworkCore;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Infrastructure.Persistence.Repository
{
    public class SkillRepository : Repository<Skill>, ISkillRepository
    {

        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public SkillRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }

        /*public async Task<Boolean> UpdateTaskSkill(List<Domain.Entities.Task> listTask,Guid IdSkill, CancellationToken cancellationToken)
        {
            var list =await _context.Tasks.Where(x => x.SkillId == IdSkill).ToListAsync(cancellationToken);
            foreach(var task in listTask)
            {
                var item=list.Where(x => x.Id == task.Id).SingleOrDefault();
                if(item!=null)
                {
                    //remove item from list
                    item.Description = task.Description;
                    item.Points = task.Points;
                    _context.Tasks.Update(item);
                    await _context.SaveChangesAsync(cancellationToken);
                    
                }
                else
                {
                    list.Remove(task);
                    var tasktoAdd = new Domain.Entities.Task()
                    {
                        Description = task.Description,
                        Points = task.Points
                    };
                 
                    _context.Tasks.Add(tasktoAdd);
                    await _context.SaveChangesAsync(cancellationToken);
                    
                }
            }
                      return false;
        }*/
    }


}
