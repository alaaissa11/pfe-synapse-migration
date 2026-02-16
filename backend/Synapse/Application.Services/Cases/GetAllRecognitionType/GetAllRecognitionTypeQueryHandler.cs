using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetAllRecognitionType
{
    public class GetAllRecognitionTypeQueryHandler : IRequestHandler<GetAllRecognitionTypeQuery, IEnumerable<RecognitionTypeRow>>
    {
        private readonly IRecognitionTypeReadRepository  _recognitionTypeReadRepository ;
        private readonly IConnecteurService _connecteurService;

        public GetAllRecognitionTypeQueryHandler(IRecognitionTypeReadRepository recognitionTypeReadRepository, IConnecteurService connecteurService)
        {
            _recognitionTypeReadRepository = recognitionTypeReadRepository;
            _connecteurService = connecteurService;
        }

        public async Task<IEnumerable<RecognitionTypeRow>> Handle(GetAllRecognitionTypeQuery request, CancellationToken cancellationToken)
        {
            return await _recognitionTypeReadRepository.GetAllRecognitionType( cancellationToken);
        }
    }
}
