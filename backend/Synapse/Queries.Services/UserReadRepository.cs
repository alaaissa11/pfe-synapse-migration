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
    public class UserReadRepository : ReadOnlyRepository<User>, IUserReadRepository
    {
        private ISynapseContext _synapseContext;
        private readonly IConnecteurService _connecteurService;
        private IConfiguration _configuration;

        public UserReadRepository(ISynapseContext synapseContext, IConnecteurService connecteurService, IConfiguration configuration) : base(synapseContext)
        {
            _synapseContext = synapseContext;
            _connecteurService = connecteurService;
            _configuration = configuration;
        }

        public async Task<UserModel> GetUserById(Guid UserId, CancellationToken cancellationToken)
        {
            try
            {
                UserModel user = await _synapseContext.Users
                          .Include(x => x.AuthUser)
                         .Include(x => x.Function).ThenInclude(x => x.Department)
                         .Where(x => x.Id == UserId)
                         .Select(x => new UserModel
                         {
                             UserId = x.Id,
                             Email = x.AuthUser.Email,
                             Nom = x.Nom,
                             Prenom = x.Prenom,
                             Function = x.FunctionId != null ? new FunctionData
                             {
                                 Id = x.Function.Id,
                                 Description = x.Function.Description,
                                 ResponsabilityLevel = x.Function.ResponsabiltyLevel,
                                 department = new DepartmentRow
                                 {
                                     Id = x.Function.Department.Id,
                                     Code = x.Function.Department.Code,
                                     Libelle = x.Function.Department.Libelle,
                                 }
                             } : new FunctionData()
                             ,
                             PhoneNumber = x.PhoneNumber,
                             PhotoProfile = x.PhotoProfile  ,
                             Bio = x.Bio
                         }
                         )
                         .SingleOrDefaultAsync(cancellationToken);
                //string url = await _connecteurService.GetUrlFile(user.PhotoProfile);
                //if (url != null)
                //{
                    //user.PhotoProfile = url;
               // }
                return user;
            }

            catch (Exception)
            {

                throw;
            }
        }


        public Task<UserModel> GetUserByEmailAndPassword(string Email, string password, CancellationToken cancellationToken)
        {

            return _synapseContext.Users
                .Include(x => x.AuthUser)
                .Where(x => x.AuthUser.Email == Email && x.AuthUser.Password == password)
                .Select(x => new UserModel
                {
                    UserId = x.Id,
                    Email = x.AuthUser.Email,
                    Nom = x.Nom,
                    Prenom = x.Prenom,
                })
                .SingleOrDefaultAsync(cancellationToken);
        }
        public async Task<User> GetUserExistByEmail(string Email, CancellationToken cancellationToken)
        {
            return await _synapseContext.Users.Include(x => x.Function).ThenInclude(x => x.Department)
                                               .Include(x => x.AuthUser)
                                               .Where(x => x.AuthUser.Email == Email && !x.IsDeleted)
                                               .FirstOrDefaultAsync(cancellationToken);


        }
        public async Task<User> GetUserByEmail(string Email, CancellationToken cancellationToken)
        {
            return await _synapseContext.Users.Include(x => x.Function).ThenInclude(x => x.Department)
                                               .Include(x => x.AuthUser)
                                               .Where(x => x.AuthUser.Email == Email )
                                               .FirstOrDefaultAsync(cancellationToken);


        }
        public async Task<List<UserModel>> GetAllUsers(CancellationToken cancellationToken)
        {
            

            List< UserModel> AllUsers =  await _synapseContext.Users
                .Include(x => x.AuthUser)
                .Include(x => x.Function).ThenInclude(x => x.Department)
                .Where(x=> !x.IsDeleted)
                .Select(x => new UserModel
                {
                    UserId = x.Id,
                    Email = x.AuthUser.Email,
                    Nom = x.Nom,
                    Prenom = x.Prenom,
                    Function = x.FunctionId != null ? new FunctionData
                    {
                        Id = x.Function.Id,
                        Description = x.Function.Description,
                        ResponsabilityLevel = x.Function.ResponsabiltyLevel,
                        department = new DepartmentRow
                        {
                            Id = x.Function.Department.Id,
                            Code = x.Function.Department.Code,
                            Libelle = x.Function.Department.Libelle,
                        }
                    } : new FunctionData(),
                    PhoneNumber = x.PhoneNumber,
                    PhotoProfile = x.PhotoProfile,
                    Bio = x.Bio
                })
                .ToListAsync(cancellationToken);
            foreach (var user in AllUsers)
            {
                user.PhotoProfile = !string.IsNullOrEmpty(user.PhotoProfile)
                    ? await _connecteurService.GetUrlFile(user.PhotoProfile)
                    : null;
            }



            return AllUsers;
        }

        public Task<User> GetUserEntityById(Guid UserId, CancellationToken cancellationToken)
        {
            return _synapseContext.Users
                 .Include(x => x.AuthUser)
                         .Include(x => x.Function).ThenInclude(x => x.Department)
                         .Where(x => x.Id == UserId)
                         .FirstOrDefaultAsync(cancellationToken);

        }

        public async Task<List<UserModel>> GetListCollabByUserId(Guid Id,bool isAdmin, CancellationToken cancellationToken)
        {

            List<ListObjects> ListOfPictures = await _connecteurService.GetListlFile(EnvirementVarriableHelper.GetPath(_configuration, "U"));
            if(!isAdmin)
            {
                var User = await _synapseContext.Users
               .Include(x => x.AuthUser)
                       .Include(x => x.Function).ThenInclude(x => x.Department)
                       .Where(x => x.Id == Id && !x.IsDeleted)
                       .FirstOrDefaultAsync(cancellationToken);
                int Role = User.Function.ResponsabiltyLevel;
                List<UserModel> list = await _synapseContext.Users
                   .Include(x => x.AuthUser)
                   .Include(x => x.Function).ThenInclude(x => x.Department)
                   .Where(x => x.Function.DepartmentId == User.Function.DepartmentId && x.Function.ResponsabiltyLevel > Role && !x.IsDeleted)
                   .Select(x => new UserModel
                   {
                       UserId = x.Id,
                       Email = x.AuthUser.Email,
                       Nom = x.Nom,
                       Prenom = x.Prenom,
                       Function = x.FunctionId != null ? new FunctionData
                       {
                           Id = x.Function.Id,
                           Description = x.Function.Description,
                           ResponsabilityLevel = x.Function.ResponsabiltyLevel,
                           department = new DepartmentRow
                           {
                               Id = x.Function.Department.Id,
                               Code = x.Function.Department.Code,
                               Libelle = x.Function.Department.Libelle,
                           }
                       } : new FunctionData(),
                       PhoneNumber = x.PhoneNumber,
                       PhotoProfile = x.PhotoProfile,
                       Bio = x.Bio
                   })
                   .ToListAsync(cancellationToken);
                foreach (var item in list)
                {
                    string pic = ListOfPictures.Where(x => x.Id == item.UserId).Select(x => x.Url).FirstOrDefault();
                    item.PhotoProfile = pic != null ? pic : "";
                }
                return list;
            }
            else
            {
                List<UserModel> list = await _synapseContext.Users
                   .Include(x => x.AuthUser)
                   .Include(x => x.Function).ThenInclude(x => x.Department)
                   .Where( x=>!x.IsDeleted)
                   .Select(x => new UserModel
                   {
                       UserId = x.Id,
                       Email = x.AuthUser.Email,
                       Nom = x.Nom,
                       Prenom = x.Prenom,
                       Function = x.FunctionId != null ? new FunctionData
                       {
                           Id = x.Function.Id,
                           Description = x.Function.Description,
                           ResponsabilityLevel = x.Function.ResponsabiltyLevel,
                           department = new DepartmentRow
                           {
                               Id = x.Function.Department.Id,
                               Code = x.Function.Department.Code,
                               Libelle = x.Function.Department.Libelle,
                           }
                       } : new FunctionData(),
                       PhoneNumber = x.PhoneNumber,
                       PhotoProfile = x.PhotoProfile,
                       Bio = x.Bio
                   })
                   .ToListAsync(cancellationToken);
                foreach (var item in list)
                {
                    string pic = ListOfPictures.Where(x => x.Id == item.UserId).Select(x => x.Url).FirstOrDefault();
                    item.PhotoProfile = pic != null ? pic : "";
                }
                return list;
            }
        }

        public Task<List<NotificationFeed>> GetNotificationFeed(Guid Id, CancellationToken cancellationToken)
        {
            return _synapseContext.Notifications
                .Where(x => x.UserId == Id  && x.IsPushed)
                .Select(x => new NotificationFeed
                {
                    Id = x.Id,
                    Type = x.Type,
                    Description = x.Libelle,
                    Seen = x.Seen,
                    Date = x.CreatedDate
                })
                .OrderBy(x=>x.Date)
                .ToListAsync(cancellationToken);
        }

        public async Task<List<SimpleUser>> GetUserDetails(CancellationToken cancellationToken)
        {
            List<ListObjects> ListOfPictures = await _connecteurService.GetListlFile(EnvirementVarriableHelper.GetPath(_configuration, "U"));
            List<SimpleUser> list = await _synapseContext.Users
                .Include(x=>x.Function)
               .Select(x => new SimpleUser
               {
                   UserId = x.Id,
                   Nom = x.Nom,
                   Prenom = x.Prenom,
                   Function=x.Function.Description
               })
               .ToListAsync(cancellationToken);
            foreach (SimpleUser item in list)
            {
                string pic = ListOfPictures.Where(x => x.Id == item.UserId).Select(x => x.Url).FirstOrDefault();
                item.ProfilePicture = pic != null ? pic : "";
            }
            return list;
        }

        public Task<List<UserMutedCkeckData>> GetListUsersStatutsByIds(List<Guid> Ids, CancellationToken cancellationToken)
        {
            return _synapseContext.Users
              .Where(x => Ids.Contains(x.Id) )
              .Select(x => new UserMutedCkeckData
              {
                  UserId = x.Id,
                  Start = x.StartMute,
                  End = x.EndMute
              })
              .ToListAsync(cancellationToken);
        }

    }
}
