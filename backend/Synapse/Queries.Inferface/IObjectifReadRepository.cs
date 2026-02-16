using Domain.Entities;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface IObjectifReadRepository
    {
        Task<IEnumerable<Objectif>> GetAllObjectifs(CancellationToken cancelatioToken);
        Task<Objectif> GetObjectifById(Guid Id,CancellationToken cancelatioToken);
        Task<List<Objectif>> GetObjectifByIdCollab(Guid Id, CancellationToken cancelatioToken);
        Task<List<Objectif>> GetObjectifByIdManager(Guid Id, CancellationToken cancelatioToken);


        Task<TaskDetails> GetTaskDetailsByIdTask(Guid TaskId, CancellationToken cancelatioToken);




    }
}
