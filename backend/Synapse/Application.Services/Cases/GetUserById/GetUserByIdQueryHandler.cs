using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetUserById
{
    public class GetUserByIdQueryHandler : IRequestHandler<GetUserByIdQuery, UserModel>
    {
        private readonly IUserReadRepository _ueurReadRespository;

        public GetUserByIdQueryHandler(IUserReadRepository ueurReadRespository)
        {
            _ueurReadRespository = ueurReadRespository;
        }

        public async Task<UserModel> Handle(GetUserByIdQuery request, CancellationToken cancellationToken)
        {
            return await _ueurReadRespository.GetUserById(request.UserId, cancellationToken);
        }
    }
}
