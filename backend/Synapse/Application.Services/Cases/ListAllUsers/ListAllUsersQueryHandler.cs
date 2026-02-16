using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.ListAllUsers
{
    public class ListAllUsersQueryHandler : IRequestHandler<ListAllUsersQuery,List<UserModel> >
    {
        private readonly IUserReadRepository _userReadRepository;

        public ListAllUsersQueryHandler(IUserReadRepository userReadRepository)
        {
            _userReadRepository = userReadRepository;
        }

        public async  Task<List<UserModel>> Handle(ListAllUsersQuery request, CancellationToken cancellationToken)
        {
            return await _userReadRepository.GetAllUsers(cancellationToken);
          
        }
    }
}
