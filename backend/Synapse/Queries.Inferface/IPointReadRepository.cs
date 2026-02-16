
using Domain.Entities;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface IPointReadRepository
    {
        Task<Point> GetPointbyUserId(Guid userId, CancellationToken cancellationToken);
        Task<Point> GetPoints(Guid userId, CancellationToken cancellationToken);
        Task<List<Point>> GetPointsbyUsersId(List<Guid> userId, CancellationToken cancellationToken);
        Task<GivebalePoint> GetGivebalePoint( CancellationToken cancellationToken);
        Task<IEnumerable<UserPointRow>> GetTopAppreciated(int? Month , int? Year, CancellationToken cancellationToken); 
        Task<IEnumerable<UserPointRow>> GetTopGenerous(int? Month, int? Year, CancellationToken cancellationToken); 
        Task<IEnumerable<UserRow>> ListRecentlyRecognized( CancellationToken cancellationToken); 
        Task<IEnumerable<GiftedPointRow>> GetHistoricPoint(Guid userId, CancellationToken cancellationToken); 
    }
}
