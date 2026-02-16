
using Domain.Entities;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface IGiftReadRepository
    {
        Task<GiftRow> GetGiftById(Guid giftId, CancellationToken cancellationToken);  
        Task<IEnumerable<GiftRow>> GetListGift( CancellationToken cancellationToken);
        Task<StatusDemande> GetSatusDemandeByCode(string code, CancellationToken cancellationToken);
        Task<IEnumerable<DemandeGiftRow>> GetListDemandeEnCours(CancellationToken cancellationToken);
        Task<List<GiftHistorique>> GetListDemandeValider(Guid Id , CancellationToken cancellationToken);
        Task<object> GetListGiftFiltred( CancellationToken cancellationToken);
        Task<IEnumerable<DemandeGiftRow>> GetListDemandeEnCoursByGiftId(Guid GiftId,CancellationToken cancellationToken);
        Task<bool> DeleteAsync(GiftShop entity, CancellationToken cancellationToken);
    }
}
