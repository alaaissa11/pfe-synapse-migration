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
    public class PointReadRepository : ReadOnlyRepository<Point>, IPointReadRepository
    {
        private ISynapseContext _synapseContext;
        private readonly IConnecteurService _connecteurService;
        private IConfiguration _configuration;

        public PointReadRepository(IConfiguration configuration, IConnecteurService connecteurService, ISynapseContext synapseContext) : base(synapseContext)
        {
            _synapseContext = synapseContext;
            _connecteurService = connecteurService;
            _configuration = configuration;
        }
        public async Task<Point> GetPointbyUserId(Guid userId, CancellationToken cancellationToken)
        {
            return await _synapseContext.Points
                 .Where(x => x.UserId == userId)
                 .Select(x => x)
                 .FirstOrDefaultAsync(cancellationToken);
        }
        public async Task<Point> GetPoints(Guid userId, CancellationToken cancellationToken)
        {
            return await _synapseContext.Points
                .AsNoTracking()
                .FirstOrDefaultAsync(p => p.UserId == userId, cancellationToken);
        }

        public async Task<GivebalePoint> GetGivebalePoint(CancellationToken cancellationToken)
        {
            return await _synapseContext.GivebalePoints
                  .Select(x => x)
                  .FirstOrDefaultAsync(cancellationToken);
        }
        public async Task<IEnumerable<UserPointRow>> GetTopAppreciated(int? Month, int? Year, CancellationToken cancellationToken)
        {
            DateTime firstDayOfMonth = new DateTime();
            DateTime lastDayOfMonth = new DateTime();
            List<Recognition> listAllRec = new List<Recognition>();
            Boolean _dateValue = Month != 0 || Month > 0;
            List<UserPointRow> resultat = new List<UserPointRow>();
            List<ListObjects> ListOfPictures = await _connecteurService.GetListlFile(EnvirementVarriableHelper.GetPath(_configuration, "U"));

            if (_dateValue)
            {
                firstDayOfMonth = new DateTime(Year.Value, Month.Value, 1);
                lastDayOfMonth = firstDayOfMonth.AddMonths(1).AddDays(-1);
                listAllRec = await _synapseContext.Recognitions
                .Where(x => x.CreatedDate >= firstDayOfMonth && x.CreatedDate <= lastDayOfMonth)
                .ToListAsync(cancellationToken);
            }
            else
            {
                listAllRec = await _synapseContext.Recognitions
                           .ToListAsync(cancellationToken);
            }


            List<User> ListAllUser = await _synapseContext.Users
             .ToListAsync(cancellationToken);

            foreach (User user in ListAllUser)
            {
                var recReceivedPoints = listAllRec.Where(x => x.UserId == user.Id).ToList();
                var count = 0;
                foreach (var item in recReceivedPoints)
                {
                    count += item.PointsNumber;
                }
                if (count > 0)
                {
                    var u = new UserRow()
                    {
                        UserId = user.Id,
                        Nom = user.Nom,
                        Prenom = user.Prenom,
                        PhotoProfile = user.PhotoProfile != null ? GetUserPicture(user.PhotoProfile, ListOfPictures) : "",
                        Date = user.CreatedDate

                    };
                    var c = new UserPointRow()
                    {
                        User = u,
                        NumberPoint = count

                    };
                    resultat.Add(c);
                }

            }



            return resultat.OrderByDescending(x => x.NumberPoint).Take(10);

            #region old
            //if (_dateValue)
            //{
            //    firstDayOfMonth = new DateTime(Year.Value, Month.Value, 1);
            //    lastDayOfMonth = firstDayOfMonth.AddMonths(1).AddDays(-1);
            //    return await _synapseContext.Points
            //   .Include(x => x.User)
            //   .Where(x => x.CollectedPointsSum > 0)
            //        .Where(x => x.ModifiedDate >= firstDayOfMonth && x.ModifiedDate <= lastDayOfMonth)
            //     .Select(x => new UserPointRow
            //     {
            //         User = new UserRow
            //         {
            //             UserId = x.User.Id,
            //             Nom = x.User.Nom,
            //             Prenom = x.User.Prenom,
            //             PhotoProfile = x.User.PhotoProfile != null ? GetUserPicture(x.User.PhotoProfile, ListOfPictures) : "",
            //             Date = x.User.CreatedDate

            //         },
            //         NumberPoint = x.CollectedPointsSum,
            //     })
            //     .OrderByDescending(x => x.NumberPoint)
            //     .Take(10)
            //     .ToListAsync(cancellationToken);

            //    listAllRec = await _synapseContext.Recognitions
            //    .Where(x => x.CreatedDate >= firstDayOfMonth && x.CreatedDate <= lastDayOfMonth)
            //    .ToListAsync(cancellationToken);

            //}


            //return await _synapseContext.Points
            //    .Include(x => x.User)
            //    .Where(x => x.CollectedPointsSum > 0)

            //      .Select(x => new UserPointRow
            //      {
            //          User = new UserRow
            //          {
            //              UserId = x.User.Id,
            //              Nom = x.User.Nom,
            //              Prenom = x.User.Prenom,
            //              PhotoProfile = x.User.PhotoProfile != null ? GetUserPicture(x.User.PhotoProfile, ListOfPictures) : ""
            //          },
            //          NumberPoint = x.CollectedPointsSum,
            //      })
            //      .OrderByDescending(x => x.NumberPoint)
            //      .Take(10)
            //      .ToListAsync(cancellationToken);
            #endregion
        }

        public async Task<IEnumerable<UserPointRow>> GetTopGenerous(int? Month, int? Year, CancellationToken cancellationToken)
        {
            DateTime firstDayOfMonth = new DateTime();
            DateTime lastDayOfMonth = new DateTime();
            Boolean _dateValue = Month != 0 || Month > 0;
            List<ListObjects> ListOfPictures = await _connecteurService.GetListlFile(EnvirementVarriableHelper.GetPath(_configuration, "U"));
            List<Recognition> listAllRec = new List<Recognition>();
            List<UserPointRow> resultat = new List<UserPointRow>();


            if (_dateValue)
            {
                firstDayOfMonth = new DateTime(Year.Value, Month.Value, 1);
                lastDayOfMonth = firstDayOfMonth.AddMonths(1).AddDays(-1);
                listAllRec = await _synapseContext.Recognitions
                .Where(x =>  x.CreatedDate >= firstDayOfMonth && x.CreatedDate <= lastDayOfMonth)
                .ToListAsync(cancellationToken);
            }
            else
            {
                listAllRec = await _synapseContext.Recognitions
                           .ToListAsync(cancellationToken);
            }
            List<User> ListAllUser = await _synapseContext.Users
               .ToListAsync(cancellationToken);

            foreach (User user in ListAllUser)
            {
                var recSendPoint = listAllRec.Where(x => x.SenderId == user.Id).ToList();
                var count = 0;
                foreach (var item in recSendPoint)
                {
                    count += item.PointsNumber;
                }
                if (count > 0)
                {
                    var u = new UserRow()
                    {
                        UserId = user.Id,
                        Nom = user.Nom,
                        Prenom = user.Prenom,
                        PhotoProfile = user.PhotoProfile!=null ?GetUserPicture(user.PhotoProfile, ListOfPictures):"",
                        Date=user.CreatedDate

                    };
                    var c = new UserPointRow()
                    {
                        User = u,
                        NumberPoint = count

                    };
                    resultat.Add(c);
                }

            }
            return resultat.OrderByDescending(x => x.NumberPoint).Take(10);

        }

        public async Task<IEnumerable<UserRow>> ListRecentlyRecognized(CancellationToken cancellationToken)
        {
            List<ListObjects> ListOfPictures = await _connecteurService.GetListlFile(EnvirementVarriableHelper.GetPath(_configuration, "U"));

            var listuser = await _synapseContext.Users.ToListAsync(cancellationToken);
            var recs = await _synapseContext.Recognitions.OrderByDescending(x => x.CreatedDate).ToListAsync(cancellationToken);
            var res = new List<UserRow>();
            foreach (var u in listuser)
            {
                var item = recs.Where(x => x.UserId == u.Id).FirstOrDefault();
                if (item != null)
                {
                    var user = new UserRow()
                    {
                        UserId = item.User.Id,
                        Nom = item.User.Nom,
                        Prenom = item.User.Prenom,
                        PhotoProfile = item.User.PhotoProfile != null ? GetUserPicture(item.User.PhotoProfile, ListOfPictures) : "",
                        Date = item.CreatedDate,

                    };
                    res.Add(user);
                }


            }

            return res.OrderByDescending(x => x.Date).Take(5);

        }

        public async Task<IEnumerable<GiftedPointRow>> GetHistoricPoint(Guid userId, CancellationToken cancellationToken)
        {
            List<ListObjects> ListOfPictures = await _connecteurService.GetListlFile(EnvirementVarriableHelper.GetPath(_configuration, "U"));
            var points = await _synapseContext.GiftedPoints
                .Where(x => x.SenderID == userId || x.RecepientID == userId)
              .Select(x => new
              {
                  CollabId = x.SenderID == userId ? x.RecepientID : x.SenderID,
                  IsReceived = x.SenderID == userId ? false : true,
                  NumberPoint = x.PointsNumber,
                  CreatedDate = x.CreatedDate
              }).ToListAsync(cancellationToken);
            List<GiftedPointRow> result = new List<GiftedPointRow>();
            foreach (var p in points)
            {

                GiftedPointRow userPoint = _synapseContext.Users
                    .Where(x => x.Id == p.CollabId)
                    .Select(x => new GiftedPointRow
                    {
                        Collaborateur = new UserRow
                        {
                            UserId = x.Id,
                            Nom = x.Nom,
                            Prenom = x.Prenom,
                            PhotoProfile = ""
                        },
                        IsReceveid = p.IsReceived,
                        PointsNumber = p.IsReceived ? "+" + Math.Abs(p.NumberPoint).ToString() : p.NumberPoint.ToString(),
                        CreatedDate = p.CreatedDate
                    }).FirstOrDefault();
                string collbUrl = ListOfPictures.Where(y => y.Id == userPoint.Collaborateur.UserId)
                                                .Select(y => y.Url).FirstOrDefault();
                userPoint.Collaborateur.PhotoProfile = collbUrl;
                result.Add(userPoint);
            }
            return result.OrderByDescending(x=>x.CreatedDate);
        }

        public async Task<List<Point>> GetPointsbyUsersId(List<Guid> usersId, CancellationToken cancellationToken)
        {
            return await _synapseContext.Points
                .Include(x => x.User)
                .Where(x => usersId.Contains(x.UserId))
                .Select(x => x)
                .ToListAsync(cancellationToken);
        }

        public static string GetUserPicture(string pathPhoto, List<ListObjects> UsersPictures)
        {

            foreach (ListObjects item in UsersPictures)
            {
                if (pathPhoto.Equals(item.FilePath))
                {
                    return item.Url;
                }
            }
            return "";
        }


    }
}
