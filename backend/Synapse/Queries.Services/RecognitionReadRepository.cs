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
    public class RecognitionReadRepository : ReadOnlyRepository<Recognition>, IRecognitionReadRepository
    {
        private ISynapseContext _synapseContext;
        private IConfiguration _configuration;
        private IRecognitionTypeReadRepository _recognitionTypeReadRepository;
        private IUserReadRepository _userReadRepository;
        private readonly IConnecteurService _connecteurService;

        public RecognitionReadRepository(ISynapseContext synapseContext, IConfiguration configuration,
                 IRecognitionTypeReadRepository recognitionTypeReadRepository, IUserReadRepository userReadRepository,
                 IConnecteurService connecteurService) : base(synapseContext)
        {
            _synapseContext = synapseContext;
            _configuration = configuration;
            _recognitionTypeReadRepository = recognitionTypeReadRepository;
            _userReadRepository = userReadRepository;
            _connecteurService = connecteurService;
        }

        public async Task<List<RecognitionFeedRow>> GetAllRecognitions(Guid? userId, CancellationToken cancellationToken)
        {
            List<RecognitionTypeRow> listeTypesRecognitions = await _recognitionTypeReadRepository.GetAllRecognitionType(cancellationToken);
            List<RecognitionFeedRow> ResultList = new List<RecognitionFeedRow>();
            List<RecognitionFeedRow> MultipleRec = new List<RecognitionFeedRow>();
            Boolean _userId = userId != null;
            List<SimpleUser> AllUsers = await _userReadRepository.GetUserDetails(cancellationToken);
            List<ListObjects> ListOfRecFiels = await _connecteurService.GetListlFile(EnvirementVarriableHelper.GetPath(_configuration, "R"));
            List<RecognitionFeedRow> recognitions = await _synapseContext.Recognitions
              .Include(x => x.RecognitionEvents).ThenInclude(y => y.EventType)
              .Include(x => x.Files)
              .Include(x => x.User).ThenInclude(y => y.Point).ThenInclude(z => z.GiftedPoints)
              .Include(x => x.User).ThenInclude(y => y.AuthUser)
              .Include(x => x.User).ThenInclude(y => y.Function).ThenInclude(z => z.Department)
              .OrderByDescending(x => x.CreatedDate)
              .Select(x => new RecognitionFeedRow
              {
                  Id = x.Id,
                  Code = x.CodeRecognition,
                  DateCreation = x.CreatedDate.ToString(),
                  Recepiants = GetUserRecpiant(x.User, AllUsers),
                  PointNumber = x.PointsNumber,
                  Visible = x.Visible,
                  RecognitionType = new RecognitionTypeRow
                  {
                      Id = x.RecognitionTypeId,
                      Code = x.RecognitionType.Code,
                      Libelle = x.RecognitionType.Libelle,
                      IconPath = x.RecognitionType.IconPath,
                      Url = GetRecTypeUrl(listeTypesRecognitions, x.RecognitionType.IconPath),
                  },
                  Sender = GetRecogntitonSender(x.SenderId.Value, AllUsers),
                  Message = x.Message,
                  UrlFiles = x.Files.Count > 0 ? GetRecFilesUrl(ListOfRecFiels, x.Files.Select(f => f.Id).ToList()) : new List<string>(),
                  UserLikes = x.RecognitionEvents.Where(z => z.EventType.Code == "L").Select(y => y.Sender.Value).ToList(),
                  UserLikesInfo = x.RecognitionEvents.Where(z => z.EventType.Code == "L").Count() != 0 ? GetRecognitionUserInfosLikes(x.RecognitionEvents.Where(z => z.EventType.Code == "L").Select(y => y.Sender.Value).ToList(), AllUsers) : new List<UserRecognitionFeedRow>(),
                  Comments = GetComments(x.RecognitionEvents.Where(z => z.EventType.Code == "C").OrderByDescending(y => y.CreatedDate).ToList(), AllUsers)
              })
              .ToListAsync(cancellationToken);
            // Comp Rec
            List<Guid> codesRec = recognitions
                .Where(x => x.Code != Guid.Empty)
                .OrderBy(x => x.Code)
                .Select(x => x.Code.Value).Distinct().ToList();

            foreach (var code in codesRec)
            {
                List<RecognitionFeedRow> mutliRec = recognitions.Where(x => x.Code == code).ToList();
                RecognitionFeedRow recs = new RecognitionFeedRow
                {

                    Id = mutliRec.Select(x => x.Id).FirstOrDefault(),
                    Code = mutliRec.Select(x => x.Code).FirstOrDefault(),
                    DateCreation = mutliRec.Select(x => x.DateCreation).FirstOrDefault(),
                    Message = mutliRec.Select(x => x.Message).FirstOrDefault(),
                    Comments = mutliRec.SelectMany(y => y.Comments).ToList(),
                    UserLikes = mutliRec.SelectMany(y => y.UserLikes).ToList(),
                    PointNumber = mutliRec.Select(x => x.PointNumber).FirstOrDefault(),
                    RecognitionType = mutliRec.Select(x => x.RecognitionType).FirstOrDefault(),
                    UrlFiles = mutliRec.SelectMany(y => y.UrlFiles).ToList(),
                    Visible = mutliRec.Select(x => x.Visible).FirstOrDefault(),
                    Sender = mutliRec.Select(x => x.Sender).FirstOrDefault(),
                    Recepiants = mutliRec.SelectMany(y => y.Recepiants).ToList(),
                    UserLikesInfo = mutliRec.SelectMany(y => y.UserLikesInfo).ToList()


                };

                MultipleRec.Add(recs);
            }
            List<RecognitionFeedRow> simpleRec = recognitions.Where(x => x.Code == Guid.Empty).ToList();

            ResultList = simpleRec.Concat(MultipleRec).ToList();
            if (_userId)
            {
                ResultList = ResultList.Where(x => x.Visible
                || x.Sender.UserId == userId.Value
                                                || x.Recepiants.Select(y => y.UserId).ToList().Contains(userId.Value))
                                                    .ToList();
            }
            return ResultList.OrderByDescending(x => x.DateCreation).ToList();
        }


        //-----------------------------
        public static List<UserRecognitionFeedRow> GetRecognitionUserInfosLikes(List<Guid> usersLikes, List<SimpleUser> AllUsers)
        {
            var users = AllUsers.Where(x => usersLikes.Contains(x.UserId)).ToList();
            List<UserRecognitionFeedRow> list = new List<UserRecognitionFeedRow>();
            foreach (var user in users)
            {
                var obj = new UserRecognitionFeedRow
                {
                    UserId = user.UserId,
                    Nom = user.Nom,
                    Prenom = user.Prenom,
                    UrlPhotoProfile = user.ProfilePicture,
                    Function = user.Function
                };
                list.Add(obj);
            }

            return list;
        }


        public static UserRecognitionFeedRow GetRecogntitonSender(Guid senderId, List<SimpleUser> AllUsers)
        {
            var user = AllUsers.Where(x => x.UserId == senderId).FirstOrDefault();
            return new UserRecognitionFeedRow
            {
                UserId = user.UserId,
                Nom = user.Nom,
                Prenom = user.Prenom,
                Function = user.Function,
                UrlPhotoProfile = GetUserPicture(senderId, AllUsers)
            };

        }
        public static List<UserRecognitionFeedRow> GetUserRecpiant(User user, List<SimpleUser> AllUsers)
        {
            List<UserRecognitionFeedRow> usersList = new List<UserRecognitionFeedRow>();

            UserRecognitionFeedRow obj = new UserRecognitionFeedRow
            {
                UserId = user.Id,
                Function = user.Function.Description,
                Nom = user.Nom,
                Prenom = user.Prenom,
                UrlPhotoProfile = GetUserPicture(user.Id, AllUsers)
            };
            usersList.Add(obj);
            return usersList;
        }
        public static string GetRecTypeUrl(IEnumerable<RecognitionTypeRow> listeTypesRecognitions, string path)
        {
            foreach (RecognitionTypeRow item in listeTypesRecognitions)
            {
                if (item.IconPath.Equals(path))
                {
                    return item.Url;
                }
            }
            return "";
        }
        public static List<string> GetRecFilesUrl(List<ListObjects> listObjects, List<Guid> paths)
        {
            List<string> result = new List<string>();
            foreach (Guid p in paths)
            {
                string url = listObjects.Where(x => x.Id == p).Select(x => x.Url).FirstOrDefault();
                if (url != null)
                {
                    result.Add(url);
                }
            }
            return result;
        }
        public static string GetUserPicture(Guid UserId, List<SimpleUser> Users)
        {

            foreach (SimpleUser item in Users)
            {
                if (item.UserId == UserId)
                {
                    return item.ProfilePicture;
                }
            }
            return "";
        }
        public static SimpleUser GetUserData(Guid UserId, List<SimpleUser> Users)
        {

            foreach (SimpleUser u in Users)
            {
                if (u.UserId == UserId)
                {
                    return new SimpleUser
                    {
                        UserId = u.UserId,
                        Nom = u.Nom,
                        Prenom = u.Prenom,
                        ProfilePicture = u.ProfilePicture
                    };
                }
            }
            return new SimpleUser(); ;
        }
        public static List<RecognitionEventRow> GetComments(List<RecognitionEvent> events, List<SimpleUser> AllUsers)
        {
            List<RecognitionEventRow> Result = new List<RecognitionEventRow>();
            foreach (RecognitionEvent e in events)
            {
                var user = GetUserData(e.Sender.Value, AllUsers);
                var rec = new RecognitionEventRow
                {
                    Date = e.CreatedDate,
                    WriterId = e.Sender.Value,
                    PictureUrl = user.ProfilePicture,
                    Nom = user.Nom,
                    Prenom = user.Prenom,
                    Code = e.EventType.Code,
                    Libelle = e.EventType.Libelle,
                    Comment = e.CommentMessage

                };
                Result.Add(rec);
            }
            return Result;
        }


    }
}
