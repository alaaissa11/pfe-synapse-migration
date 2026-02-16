
using Domain.Entities;
using Queries.Data;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface IUserReadRepository
    {
        
       
        Task<UserModel> GetUserById(Guid UserId, CancellationToken cancellationToken);
        Task<User> GetUserEntityById(Guid UserId, CancellationToken cancellationToken);
       
        Task<User> GetUserExistByEmail(string Email, CancellationToken cancellationToken);
        Task<User> GetUserByEmail(string Email, CancellationToken cancellationToken);

        Task<UserModel> GetUserByEmailAndPassword(string Email, string password, CancellationToken cancellationToken);
        Task<List<UserModel>> GetAllUsers(CancellationToken cancellationToken);
        Task<List<UserModel>> GetListCollabByUserId(Guid Id,bool isAdmin,CancellationToken cancellationToken);
        Task<List<NotificationFeed>> GetNotificationFeed(Guid Id,CancellationToken cancellationToken);
        Task<List<SimpleUser>> GetUserDetails(CancellationToken cancellationToken);
        Task<List<UserMutedCkeckData>> GetListUsersStatutsByIds(List<Guid> Id, CancellationToken cancellationToken);



    }
}
