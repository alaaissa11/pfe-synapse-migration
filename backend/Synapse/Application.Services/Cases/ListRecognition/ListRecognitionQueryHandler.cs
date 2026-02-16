using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.ListRecognition
{
    public class ListRecognitionQueryHandler : IRequestHandler<ListRecognitionQuery, List<RecognitionFeedRow> >
    {
        private readonly IRecognitionReadRepository  _recognitionReadRepository;

        public ListRecognitionQueryHandler(IRecognitionReadRepository recognitionReadRepository)
        {
            _recognitionReadRepository = recognitionReadRepository;
        }

        public async  Task<List<RecognitionFeedRow>> Handle(ListRecognitionQuery request, CancellationToken cancellationToken)
        {
            return await _recognitionReadRepository.GetAllRecognitions(request.UserId,cancellationToken);
          
        }
    }
}
