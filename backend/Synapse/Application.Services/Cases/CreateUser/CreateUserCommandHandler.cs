using Application.Services.Cases.CreateDepartmentAndFunctions;
using Application.Services.ExternalServices.InitTenant;
using Application.Services.ExternalServices.SendMail;
using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;
namespace Application.Services.Cases.CreateUser
{
    public class CreateUserCommandHandler : IRequestHandler<CreateUserCommand, UserModel>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IUserReadRepository _ueurReadRespository;
        private readonly IFunctionReadRepository _functionReadRepository;
        private readonly IDepartmentReadRepository _departmentReadRepository;
        private readonly IEmailSender _emailSender;
        private readonly IIinitTenant _initTenat;

        public CreateUserCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IUserReadRepository ueurReadRespository, IFunctionReadRepository functionReadRepository, IDepartmentReadRepository departmentReadRepository, IEmailSender emailSender, IIinitTenant initTenat)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _ueurReadRespository = ueurReadRespository;
            _functionReadRepository = functionReadRepository;
            _departmentReadRepository = departmentReadRepository;
            _emailSender = emailSender;
            _initTenat = initTenat;
        }

        async Task<UserModel> IRequestHandler<CreateUserCommand, UserModel>.Handle(CreateUserCommand request, CancellationToken cancellationToken)
        {
            // Init Db tenant Service 
            var test = await _initTenat.UpdateDBAsync();
            
            if(test)
            {
                var a= 0;
            }
            User UserExisit = await _ueurReadRespository.GetUserExistByEmail(request.Email, cancellationToken);
            User user = request.toEntityUser();
            if (request.FunctionId == Guid.Empty)
            {
                List<FunctionAddRequest> function = new List<FunctionAddRequest>();
                function.Add(new FunctionAddRequest
                {
                    Description = "Super Admin",
                    ResponsabilityLevel = 0
                });
                CreateDepartmentAndFunctionsCommand cmdRequest = new CreateDepartmentAndFunctionsCommand(
                    "Admin", "Administration", function);
                CreateDepartmentAndFunctionsCommandHandler createDepartmentAndFunctionsCommandHandler = new CreateDepartmentAndFunctionsCommandHandler(_synapseUnitOfWork, _departmentReadRepository);
                var Result = await createDepartmentAndFunctionsCommandHandler.Handle(cmdRequest, cancellationToken);
                Guid idFunction =   Result.Where(x => x.Code == "Admin")
                    .Select(x => x.Functions.Where(y => y.ResponsabilityLevel == 0).Select(y=>y.IdFunction).FirstOrDefault())
                    .FirstOrDefault();
                user.FunctionId = idFunction;
            }
          

            if (UserExisit == null)
            {

                UserAuth userAcount = request.toEntityUserAuth(user);

                #region Set User Password or Defaut password 
                if (!Helper.PropertyHelper.NullOrEmptyString(request.Password))
                {
                    userAcount.Password = ConversionHelpers.EncodePasswordToBase64(request.Password);
                }

                else
                {
                    userAcount.DefaultPassword = genCodeD8();
                    userAcount.Password = null;
                }
                #endregion
                try
                {
                    await _synapseUnitOfWork.userRepository.AddAsync(user, cancellationToken);
                    await _synapseUnitOfWork.userAuthRepository.AddAsync(userAcount, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync();
                    FunctionData functionData = await _functionReadRepository.GetFunctionById(user.FunctionId.Value, cancellationToken);

                    return new UserModel
                    {
                        UserId = user.Id,
                        Email = userAcount.Email,
                        Nom = user.Nom,
                        Prenom = user.Prenom,
                        PhoneNumber = user.PhoneNumber,
                        Function = functionData

                    };
                }

                catch (System.Exception)
                {

                    throw;
                }
            }
            else
            {
                return null;


            }

        }
        public string genCodeD8()
        {
            Random r = new Random();
            int randNum = r.Next(99999999);
            string EightDigitNumber = randNum.ToString("D8");
            return EightDigitNumber;



        }

    }
}
