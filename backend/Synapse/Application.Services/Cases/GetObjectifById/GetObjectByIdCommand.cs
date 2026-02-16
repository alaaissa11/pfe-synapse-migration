using Domain.Entities;
using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetObjectifById
{
    public class GetObjectByIdCommand : IRequest<ObjectRow>
    {
        public GetObjectByIdCommand(Guid id)
        {
            Id = id;
        }

        public Guid Id { get; set; }
    }
}
