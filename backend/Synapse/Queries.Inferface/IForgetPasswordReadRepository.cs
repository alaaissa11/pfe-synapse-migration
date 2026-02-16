using System;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface IForgetPasswordReadRepository
    {
        Task<Boolean> IsValideGencode(string genCode, Guid UserId, CancellationToken cancellationToken);
        Task<Boolean> IsValideDefaultPassword(string DefaultPassword, Guid UserId, CancellationToken cancellationToken);
    }
}
