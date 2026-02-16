using Domain.Entities;
using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;

namespace Application.Services.Cases.HistoriquePoint
{
    public class HistoriquePointQuery : IRequest<IEnumerable<GiftedPointRow>>
    {
        public Guid UserId { get; set; }

        public HistoriquePointQuery(Guid userId)
        {
            UserId = userId;
        }
    }
}
