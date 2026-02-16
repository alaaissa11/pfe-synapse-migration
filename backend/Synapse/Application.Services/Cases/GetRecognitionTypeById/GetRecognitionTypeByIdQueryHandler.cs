using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetRecognitionTypeById
{
    public class GetRecognitionTypeByIdQueryHandler : IRequestHandler<GetRecognitionTypeByIdQuery, RecognitionTypeRow>
    {
        private readonly IRecognitionTypeReadRepository  _recognitionTypeReadRepository ;

        public GetRecognitionTypeByIdQueryHandler(IRecognitionTypeReadRepository recognitionTypeReadRepository)
        {
            _recognitionTypeReadRepository = recognitionTypeReadRepository;
        }

        public async Task<RecognitionTypeRow> Handle(GetRecognitionTypeByIdQuery request, CancellationToken cancellationToken)
        {
            return await _recognitionTypeReadRepository.GetRecognitionTypeById(request.RecognitionTypeId, cancellationToken);
        }
    }
}
