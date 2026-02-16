using Domain.Entities;
using Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Services
{
    public class GiftReadRepository : ReadOnlyRepository<User>, IGiftReadRepository
    {
        private ISynapseContext _synapseContext;
        private readonly IConnecteurService _connecteurService;
        private IConfiguration _configuration;

        public GiftReadRepository(ISynapseContext synapseContext, IConnecteurService connecteurService, IConfiguration configuration) : base(synapseContext)
        {
            _synapseContext = synapseContext;
            _connecteurService = connecteurService;
            _configuration = configuration;


        }

        public async Task<GiftRow> GetGiftById(Guid giftId, CancellationToken cancellationToken)
        {
            return await _synapseContext.GiftShops
                 .Where(x => x.Id == giftId)
                 .Select(x => new GiftRow
                 {
                     Id = x.Id,
                     Libelle = x.Libelle,
                     Icon = x.Icon,
                     
                     Point = x.Point,
                     Deadline = x.Deadline,
                     Quantity = x.Quantity
                 })
                 .FirstOrDefaultAsync(cancellationToken);
        }


        public async Task<IEnumerable<GiftRow>> GetListGift(CancellationToken cancellationToken)
        {
            List<ListObjects> ListOfPictures = await _connecteurService.GetListlFile(EnvirementVarriableHelper.GetPath(_configuration, "G"));

            var res = await _synapseContext.GiftShops
                .Where(x => !x.IsDeleted)
                .Select(x => new GiftRow
                {
                    Id = x.Id,
                    Libelle = x.Libelle,
                    Icon = x.Icon,
                    Point = x.Point,
                    Deadline = x.Deadline,
                    Quantity = x.Quantity,
                    IconName = x.Libelle.Replace(" ", "")

                })
                .ToListAsync(cancellationToken);

            foreach (var item in res)
            {
                var icone = ListOfPictures.Where(x => x.FilePath.Equals(item.Icon)).FirstOrDefault();
                if (icone != null)
                {
                    item.Icon = icone.Url;
                    item.IconName += icone.FileName.Substring(icone.FileName.LastIndexOf('.'));
                }

            }

            return res;
        }

        public async Task<StatusDemande> GetSatusDemandeByCode(string code, CancellationToken cancellationToken)
        {
            StatusDemande v = await _synapseContext.StatusDemandes
                 .Where(x => x.Code.ToUpper() == code.ToUpper()).FirstOrDefaultAsync(cancellationToken);
            return v;
        }
        public async Task<bool> DeleteAsync(GiftShop entity, CancellationToken cancellationToken)
        {
            if (entity == null)
                return false;

            _synapseContext.GiftShops.Remove(entity);
            await _synapseContext.SaveChangesAsync(cancellationToken);

            return true;
        }

        public async Task<IEnumerable<DemandeGiftRow>> GetListDemandeEnCours(CancellationToken cancellationToken)
        {
            var l = await _synapseContext.DemandeGiftShops
                .Include(x => x.WorkflowDemandes).ThenInclude(y => y.StatusDemande)
                .Include(x => x.User)
                .Include(x => x.GiftShop)
                .OrderByDescending(x => x.CreatedDate)
                .Select(x => new DemandeGiftRow
                {
                    DemandeId = x.Id,
                    User = new UserRow
                    {
                        Nom = x.User.Nom,
                        Prenom = x.User.Prenom,
                        UserId = x.User.Id
                    },
                    Quantity = x.Quantity,
                    DateDemande = x.CreatedDate,
                    Gift = x.GiftShop.Libelle,
                    NbrePoints = x.GiftShop.Point,
                    Status = x.WorkflowDemandes.OrderByDescending(y => y.CreatedDate).Select(y => y.StatusDemande.Libelle).FirstOrDefault()
                })
               .ToListAsync(cancellationToken);
            return l.Count != 0 ? l.OrderByDescending(x => x.DateDemande).ToList() : new List<DemandeGiftRow>();
                
        }
        public async Task<List<GiftHistorique>> GetListDemandeValider(Guid Id, CancellationToken cancellationToken)
        {
            var l = await _synapseContext.DemandeGiftShops
                .Include(x => x.WorkflowDemandes).ThenInclude(y => y.StatusDemande)
                .Include(x => x.User)
                .Include(x => x.GiftShop)
                .Where(x => x.UserId == Id)
                .OrderByDescending(x => x.CreatedDate)
               .Select(x => new DemandeGiftRow
               {
                   DemandeId = x.Id,
                   User = new UserRow
                   {
                       Nom = x.User.Nom,
                       Prenom = x.User.Prenom,
                       UserId = x.User.Id
                   },
                   Quantity = x.GiftShop.Quantity,
                   DateDemande = x.CreatedDate,
                   Gift = x.GiftShop.Libelle,
                   NbrePoints = x.GiftShop.Point,
                   Status = x.WorkflowDemandes.OrderByDescending(y => y.CreatedDate).Select(y => y.StatusDemande.Libelle).FirstOrDefault()
               })
               .ToListAsync(cancellationToken);
            return l.Where(x => x.Status.ToUpper().Equals("VALIDE"))
                .OrderByDescending(x => x.DateDemande)
                 .Select(x => new GiftHistorique
                 {
                     IdHistorique = x.DemandeId,
                     Quantity = x.Quantity,
                     DateValidation = x.DateDemande,
                     Gift = x.Gift,
                     NbrePoints = x.NbrePoints,
                 }).ToList();
        }

        public async Task<object> GetListGiftFiltred(CancellationToken cancellationToken)
        {
            var res = new List<GiftShopRow>();

            try
            {
                Console.WriteLine("Début de l'exécution de GetListGiftFiltred");

                // Récupération des icônes
                List<ListObjects> ListOfPictures = await _connecteurService.GetListlFile(EnvirementVarriableHelper.GetPath(_configuration, "G"));
                Console.WriteLine($"Nombre d'icônes récupérées : {ListOfPictures.Count}");

                // Récupération des cadeaux non supprimés
                var listgift = await _synapseContext.GiftShops.Where(x => !x.IsDeleted).ToListAsync(cancellationToken);
                Console.WriteLine($"Nombre de cadeaux récupérés : {listgift.Count}");

                // Vérification des données brutes récupérées
                foreach (var gift in listgift)
                {
                    Console.WriteLine($"Cadeau : {gift.Libelle}, Deadline : {gift.Deadline}, Quantity : {gift.Quantity}");
                }

                // Filtrage : deadline > date actuelle et quantité > 0
                var listfiltred = listgift
                    .Where(x => x.Deadline > DateTime.UtcNow && int.TryParse(x.Quantity, out int quantity) && quantity > 0)
                    .ToList();

                Console.WriteLine($"Nombre de cadeaux après filtrage : {listfiltred.Count}");

                foreach (var gift in listfiltred)
                {
                    var icone = ListOfPictures.FirstOrDefault(x => x.FilePath.Equals(gift.Icon));

                    if (icone != null)
                    {
                        Console.WriteLine($"✅ Icône trouvée : {icone.Url}");
                        gift.Icon = icone.Url;
                    }
                    else
                    {
                        Console.WriteLine($"❌ Aucune icône trouvée pour : {gift.Icon}");
                    }

                    Console.WriteLine($"Cadeau : {gift.Libelle}, Icône mise à jour : {gift.Icon}");

                    var item = new GiftShopRow()
                    {
                        Id = gift.Id,
                        Libelle = gift.Libelle,
                        Deadline = gift.Deadline,
                        Icon = gift.Icon,
                        Point = gift.Point,
                        Quantity = gift.Quantity
                    };

                    Console.WriteLine($"🎁 Ajout à res : {item.Icon}");

                    res.Add(item);
                }


                Console.WriteLine($"Nombre de cadeaux retournés : {res.Count}");
                return res.OrderBy(x => x.Deadline);
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Erreur dans GetListGiftFiltred : {ex.Message}");
                return new List<GiftShopRow>(); // Retourne une liste vide en cas d'erreur
            }
        }


        public async Task<IEnumerable<DemandeGiftRow>> GetListDemandeEnCoursByGiftId(Guid GiftId, CancellationToken cancellationToken)
        {
            var l = await _synapseContext.DemandeGiftShops
               .Include(x => x.WorkflowDemandes).ThenInclude(y => y.StatusDemande)
               .Include(x => x.User)
               .Include(x => x.GiftShop)
               .Where(x => x.GiftShopId == GiftId)
               .OrderByDescending(x => x.CreatedDate)
               .Select(x => new DemandeGiftRow
               {
                   DemandeId = x.Id,
                   User = new UserRow
                   {
                       Nom = x.User.Nom,
                       Prenom = x.User.Prenom,
                       UserId = x.User.Id
                   },
                   Quantity = x.GiftShop.Quantity,
                   DateDemande = x.CreatedDate,
                   Gift = x.GiftShop.Libelle,
                   NbrePoints = x.GiftShop.Point,
                   Status = x.WorkflowDemandes.OrderByDescending(y => y.CreatedDate).Select(y => y.StatusDemande.Libelle).FirstOrDefault()
               })
              .ToListAsync(cancellationToken);
            return l.Count != 0 ? l.Where(x => x.Status.ToUpper().Equals("EN COURS"))
                .OrderByDescending(x => x.DateDemande).ToList() : new List<DemandeGiftRow>();
        }
    }
}
