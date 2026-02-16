using Application.Services.ExternalServices.NotificationService;
using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateTaskStatut
{
    public class UpdateTaskStatutCommandHandler : IRequestHandler<UpdateTaskStatutCommand, Boolean>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly ISynapseContext _synapseContext;
        private readonly IObjectifReadRepository _objectifReadRepository;
        private readonly INotificationServices _NotificationService;
        private readonly IDeviceReadRepository _dviceReadRepository;

        public UpdateTaskStatutCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, ISynapseContext synapseContext, IObjectifReadRepository objectifReadRepository, INotificationServices notificationService, IDeviceReadRepository dviceReadRepository)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _synapseContext = synapseContext;
            _objectifReadRepository = objectifReadRepository;
            _NotificationService = notificationService;
            _dviceReadRepository = dviceReadRepository;
        }

        public async Task<bool> Handle(UpdateTaskStatutCommand request, CancellationToken cancellationToken)
        {

            foreach (var req in request.List)
            {
                try
                {
                    var Obj = await _synapseContext.TaskObjectifs.Include(x => x.Objectf).ThenInclude(x => x.User)
                        .Where(x => x.TaskId == req.IdTask && x.ObjectifId == req.IdObjectif).SingleOrDefaultAsync(cancellationToken);
                    if (Obj == null) { return false; }
                    Obj.Done = req.Statut;
                    await _synapseUnitOfWork.TaskObjectifRepository.UpdateAsync(Obj, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync(cancellationToken);

                    #region Notification 

                    #region last task  of the Objectif test 

                    //Get the number of Tasks in the Goal 
                    List<TaskObjectif> listOfTasks = await _synapseContext.TaskObjectifs.Where(x => x.ObjectifId == Obj.ObjectifId).ToListAsync(cancellationToken);
                    //test if the  task is the final task to be submitted  
                    int numerOfAllTasks = listOfTasks.Count;
                    int numberOfDoneTasks = listOfTasks.Where(x => x.Done == true).Count();
                    string employee = Obj.Objectf.User.Prenom + " " + Obj.Objectf.User.Nom;
                    string message = "";
                    if (numerOfAllTasks == numberOfDoneTasks)
                    {  
                        message = employee + " submitted the last task in " + Obj.Objectf.Nom;

                    }
                    else
                    {
                        message = employee + " submitted a task in " + Obj.Objectf.Nom;
                    }
                    #endregion

                    #region Notif
                    List<Device> Divices = await _dviceReadRepository.GetDivicesByUserId((Guid)Obj.Objectf.UserSenderId, cancellationToken);
                    await _NotificationService.SendNotifAsync( "T", "Task", message, (Guid)Obj.Objectf.UserSenderId, cancellationToken);
                    var result = await _synapseUnitOfWork.SaveAsync();
                    #endregion
                    #endregion
                }
                catch
                {
                    continue;
                }


            }
            return true;
        }
    }
}
