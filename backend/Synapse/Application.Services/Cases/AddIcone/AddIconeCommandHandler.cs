using Application.Services.Cases.NewCreateUser;
using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Logging;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.IO;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.AddIcone
{
    public class AddIconeCommandHandler : IRequestHandler<AddIconeCommand, string>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IIconeReadRepository _iconeReadRepository;
        private readonly IConfiguration _configuration;
        private readonly IConnecteurService _connecteurService;


        public AddIconeCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IIconeReadRepository iconeReadRepository, IConfiguration configuration, IConnecteurService connecteurService)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _iconeReadRepository = iconeReadRepository;
            _configuration = configuration;
            _connecteurService = connecteurService;
        }

        public async Task<string> Handle(AddIconeCommand request, CancellationToken cancellationToken)
        {
            Guid iconeId = Guid.Empty;
            #region PATH 
            string path = EnvirementVarriableHelper.GetPath(_configuration, request.Type);
            iconeId = request.Type.ToUpper().Equals("IS") || request.Type.ToUpper().Equals("IM") ? Guid.NewGuid() : new Guid(request.Name);
            #endregion
            
            if (iconeId != Guid.Empty)
            {
                string iconeName = iconeId.ToString() + System.IO.Path.GetExtension(request.Icon.FileName);

                try
                {
                    byte[] dataBytes = null;
                    if (request.Icon.Length > 0)
                    {
                        using (var ms = new MemoryStream())
                        {
                            request.Icon.CopyTo(ms);
                            dataBytes = ms.ToArray();
                        }
                    }
                    FileUploadRequest fileUploadRequest = new FileUploadRequest
                    {
                        File = request.Icon,
                        FileName = request.Icon.FileName,
                        FileData = dataBytes,
                        NewName = iconeName,
                        Path = path
                    };

                    await _connecteurService.UploadFile(fileUploadRequest);


                }
                catch (Exception)
                {

                    throw;
                }

                Icone icone = new Icone
                {
                    Id = iconeId,
                    Path = path.Substring(1, path.Length - 1) + iconeName,
                    IconeName = iconeName,
                    Type = request.Type.ToUpper(),
                    Name = request.Name
                };
                await _synapseUnitOfWork.IconRepository.AddAsync(icone, cancellationToken);
                await _synapseUnitOfWork.SaveAsync();
                return path.Substring(1, path.Length - 1) + iconeName;
            }
            return "null";
        }
    }
}
