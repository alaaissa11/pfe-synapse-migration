using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetAllPoint
{
    public class GetPointsCommand : IRequest<int>
    {

        public Guid UserId { get; }

        public GetPointsCommand(Guid userId)
        {
            UserId = userId;
        }
    }
}
