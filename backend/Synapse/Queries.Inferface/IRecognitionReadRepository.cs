using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
   public interface IRecognitionReadRepository
    {
        Task<List<RecognitionFeedRow>> GetAllRecognitions(Guid? userId, CancellationToken cancellationToken);
    }
}
