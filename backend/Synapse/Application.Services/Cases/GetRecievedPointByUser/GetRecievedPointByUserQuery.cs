using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetRecievedPointByUser
{
    public class GetRecievedPointByUserQuery:IRequest<object>
    {
        public GetRecievedPointByUserQuery(Guid id, string year, string quarter, bool isAdmin)
        {
            Id = id;
            Year = year;
            Quarter = quarter;
            IsAdmin = isAdmin;
        }

        public Guid Id { get; set; }
        public string Year { get; set; }
        public string Quarter { get; set; }
        public Boolean IsAdmin { get; set; }
    }
}
