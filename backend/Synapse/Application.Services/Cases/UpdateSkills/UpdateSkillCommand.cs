using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Application.Services.Cases.AddSkill;
using MediatR;

namespace Application.Services.Cases.UpdateSkills
{
    public class UpdateSkillCommand : IRequest<Guid>
    {
        public Guid Id { get; set; }
        public string icon { get; set; }
        public string titre { get; set; }
        public string Description { get; set; }
        public List<AddtaskRow>? Newtasks { get; set; }
        public List<UpdateTaskRow>? UpdatedTasks { get; set; }
        public List<Guid> DeletedTasksId { get; set; }

    }
    public class UpdateTaskRow
    {
        public Guid IdTask { get; set; }
        public string Description { get; set; }
        public string Points { get; set; }
    }

}
