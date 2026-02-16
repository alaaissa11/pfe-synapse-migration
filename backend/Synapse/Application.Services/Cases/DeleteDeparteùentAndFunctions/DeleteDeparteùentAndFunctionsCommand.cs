using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.DeleteDeparteùentAndFunctions
{
    public class DeleteDeparteùentAndFunctionsCommand :IRequest<DepartementDetailsResponseBody>
    {
        public Guid Id { get; set; }

        public DeleteDeparteùentAndFunctionsCommand(Guid id)
        {
            Id = id;
        }
    }
}
