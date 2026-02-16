using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Queries.Inferface;
using Infrastructure.Persistence;
using System.Threading;



namespace Application.Services.Cases.GetAllPoint
{
    public class GetPointsHandler : IRequestHandler<GetPointsCommand, int>
    {
        private readonly SynapseContext _context;

        public GetPointsHandler(SynapseContext context)
        {
            _context = context;
        }

        public async Task<int> Handle(GetPointsCommand request, CancellationToken cancellationToken)
        {
            var point = await _context.Points
                .Where(p => p.UserId == request.UserId)
                .Select(p => new
                {
                    TotalPoints = p.CollectedPointsSum - p.GiftedPointsSum
                })
                .FirstOrDefaultAsync(cancellationToken);

            return point?.TotalPoints ?? 0;
        }
    }
}
