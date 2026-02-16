using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.CollabRecievedPoints
{
    public class CollabRecievedPointsQuery : IRequest<object>
    {
        public CollabRecievedPointsQuery(Guid id, int type, string year, string quarter)
        {
            Id = id;
            Type = type;
            Year = year;
            Quarter = quarter;
        }

        public Guid Id { get; set; }
        public int Type { get; set; }
        public string Year { get; set; }
        public string Quarter { get; set; }
    }
}
