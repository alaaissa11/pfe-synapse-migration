using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Queries.Inferface;
using System;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.AddFcmToken
{
    public class AddFcmTokenCommandHandler : IRequestHandler<AddFcmTokenCommand, bool>
    {
        private readonly IDeviceReadRepository _deviceReadRepository;
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly ISynapseContext _synapseContext;
        //  ISynapseContext

        public AddFcmTokenCommandHandler(ISynapseContext synapseContext, IDeviceReadRepository deviceReadRepository, ISynapseUnitOfWork synapseUnitOfWork)
        {
            _synapseContext = synapseContext;
            _deviceReadRepository = deviceReadRepository;
            _synapseUnitOfWork = synapseUnitOfWork;
        }

        public async Task<bool> Handle(AddFcmTokenCommand request, CancellationToken cancellationToken)
        {
            #region Device
            Device device = await _deviceReadRepository.GetDeviceByTokenAndUserId(request.Token, request.UserId, cancellationToken);
            bool result = false;
            //if Exsit 
            if (device != null)
            {
                try
                {

                    Device deviceToUpdate = await _synapseUnitOfWork.DeviceRepository.FindAsync(cancellationToken, device.Id);
                    deviceToUpdate.Token = request.Token;
                    await _synapseUnitOfWork.DeviceRepository.UpdateAsync(deviceToUpdate, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync();
                    result = true;
                }
                catch (Exception)
                {

                    throw;
                }
            }
            else
            {
                UserAuth userAuth = _synapseContext.UsersAuth.Where(x => x.UserId == request.UserId).FirstOrDefault();
                 Device newDevice = new Device
                 {
                     
                     Token = request.Token,
                     UserAuthId = userAuth.Id
                 };
                await _synapseUnitOfWork.DeviceRepository.AddAsync(newDevice, cancellationToken);
                await _synapseUnitOfWork.SaveAsync();
                result = true;

            }
            return result;
            #endregion
        }
    }
}
