using MediatR;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetFunctionById
{
    public class GetFunctionByIdQueryHandler : IRequestHandler<GetFunctionByIdQuery, FunctionData>
    {

        private readonly IFunctionReadRepository _functionReadRepository;

        public GetFunctionByIdQueryHandler(IFunctionReadRepository functionReadRepository)
        {
            _functionReadRepository = functionReadRepository;
        }

        public async Task<FunctionData> Handle(GetFunctionByIdQuery request, CancellationToken cancellationToken)
        {
            return await _functionReadRepository.GetFunctionById(request.Id, cancellationToken);
        }
    }
}
