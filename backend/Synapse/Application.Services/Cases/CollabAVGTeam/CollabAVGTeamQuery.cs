using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.CollabAVGTeam
{
    public class CollabAVGTeamQuery :IRequest<object>
    {
        public CollabAVGTeamQuery(Guid id, int type, string year, string quarter)
        {
            Id = id;
            this.type = type;
            Year = year;
            Quarter = quarter;
        }
        public Guid Id { get; set; }
        public int type { get; set; }
        public string Year { get; set; }
        public string Quarter { get; set; }
    }
}
