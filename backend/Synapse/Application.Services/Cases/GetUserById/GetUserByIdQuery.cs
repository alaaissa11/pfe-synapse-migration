using MediatR;
using Queries.Data;
using System;

namespace Application.Services.Cases.GetUserById
{
    public class GetUserByIdQuery : IRequest<UserModel>
    {
        public Guid UserId { get; set; }

        public GetUserByIdQuery(Guid userId)
        {
            UserId = userId;
        }
    }
}
