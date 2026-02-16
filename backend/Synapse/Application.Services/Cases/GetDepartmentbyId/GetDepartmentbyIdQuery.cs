using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;

namespace Application.Services.Cases.GetDepartmentbyId
{
    public class GetDepartmentbyIdQuery : IRequest<DepartmentRow> 
    {
        public Guid DepartmentId { get; set; }

        public GetDepartmentbyIdQuery(Guid departmentId)
        {
            DepartmentId = departmentId;
        }
    }
}
