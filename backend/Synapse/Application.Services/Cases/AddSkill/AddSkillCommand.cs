using MediatR;
using Microsoft.AspNetCore.Http;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.AddSkill
{
    public class AddSkillCommand :IRequest<Guid>
    {
        public IFormFile icon { get; set; }
        public string titre { get; set; }
        public string Description { get; set; }
        public List<AddtaskRow> tasks { get; set; }
    }
    public class AddtaskRow
    {
        public string Description { get; set; }
        public string Points { get; set; }
    }
}
