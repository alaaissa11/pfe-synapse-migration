using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface IIconeReadRepository
    {
        Task<IconModel> GetIconeByNameAndType(string IconeName, string Type, CancellationToken cancellationToken);
        Task<List<IconModel>> GetAllIcones(CancellationToken cancellationToken);
        Task<IconModel> GetIconeById(Guid id  , CancellationToken cancellationToken);
        Task<List<IconModel>> GetIconeByType(string Type, CancellationToken cancellationToken);
    }
}
