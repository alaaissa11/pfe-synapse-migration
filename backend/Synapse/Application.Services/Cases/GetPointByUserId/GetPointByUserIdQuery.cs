using Domain.Entities;
using MediatR;
using Queries.Data;
using System;

namespace Application.Services.Cases.GetPointByUserId
{
    public class GetPointByUserIdQuery : IRequest<Point>
    {
        public Guid UserId { get; set; }

        public GetPointByUserIdQuery(Guid userId)
        {
            UserId = userId;
        }
    }
}
