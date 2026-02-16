
using Domain.Entities;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface IRecognitionTypeReadRepository
    {
        Task<RecognitionTypeRow> GetRecognitionTypeById(Guid recognitionTypeId, CancellationToken cancellationToken); 
        Task<List<RecognitionTypeRow>> GetAllRecognitionType(CancellationToken cancellationToken);
        Task<Guid> GetTypeEventByCode(string code, CancellationToken cancellationToken);


    }
}
