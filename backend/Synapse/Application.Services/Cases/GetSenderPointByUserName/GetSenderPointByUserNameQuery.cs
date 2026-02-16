using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetSenderPointByUserName
{
    public class GetSenderPointByUserNameQuery :IRequest<object>
    {
        public GetSenderPointByUserNameQuery(Guid id, string year, string quarter)
        {
            Id = id;
            Year = year;
            Quarter = quarter;
        }

        public Guid Id { get; set; }
        public string Year { get; set; }
        public string Quarter { get; set; }
    }
}
