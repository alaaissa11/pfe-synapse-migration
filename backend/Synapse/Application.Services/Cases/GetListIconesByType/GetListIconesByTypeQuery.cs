using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListIconesByType
{
    public class GetListIconesByTypeQuery : IRequest <List<IconModel>>
    {
        public string type { get; set; }

        public GetListIconesByTypeQuery(string type)
        {
            this.type = type;
        }
    }
}
