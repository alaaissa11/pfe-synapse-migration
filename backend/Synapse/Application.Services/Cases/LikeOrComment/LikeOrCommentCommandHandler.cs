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

namespace Application.Services.Cases.LikeOrComment
{
    public class LikeOrCommentCommandHandler : IRequestHandler<LikeOrCommentCommand, bool>
    {
        private readonly INotificationServices _NotificationService;
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private ISynapseContext _synapseContext;

        public LikeOrCommentCommandHandler(INotificationServices notificationService, ISynapseUnitOfWork synapseUnitOfWork, ISynapseContext synapseContext)
        {
            _NotificationService = notificationService;
            _synapseUnitOfWork = synapseUnitOfWork;
            _synapseContext = synapseContext;
        }

        public async Task<bool> Handle(LikeOrCommentCommand request, CancellationToken cancellationToken)
        {

            // prepare Notification Body and Title
            string recepiantMessage = "";
            string RecognitionriterMessage = "";
            List<NotificationModel> notificationToSend = new List<NotificationModel>();
            string reaction = request.IsLike ? "L" : "C";
            string NotifTitle = reaction.Equals("L") ? "Like" : "Comment";
            int devicesNumber = 0;
            #region Notification sender 
            User sender = _synapseContext.Users.Where(x => x.Id == request.Sender).FirstOrDefault();
            string senderFullName = sender.Prenom + " " + sender.Nom;
            #endregion

            #region Recagnition 
            Recognition recognition = await _synapseContext.Recognitions
               .Include(x => x.RecognitionEvents).ThenInclude(y => y.EventType)
               .Include(x => x.User).ThenInclude(y => y.AuthUser)
               .Where(x => x.Id == request.Recognition).FirstOrDefaultAsync();

            #region Recognition Writer 
            User RecognitionWriter = _synapseContext.Users.Where(x => x.Id == recognition.SenderId).FirstOrDefault();
            string RecognitionWriterName = RecognitionWriter.Prenom + " " + RecognitionWriter.Nom;
            List<Device> recognitionWriterdevices = await _synapseContext.Devices.Include(x => x.UserAuth)
                .Where(x => x.UserAuth.UserId == RecognitionWriter.Id).ToListAsync();
            #endregion

            #endregion

            #region Recepiants  

            List<Guid> recpiantsIds = new List<Guid>();
            if (recognition.CodeRecognition == Guid.Empty)
            {
                if (request.Sender != recognition.UserId.Value)
                {
                    recpiantsIds.Add(recognition.UserId.Value);
                }
                  //  recpiantsIds.Add(recognition.UserId.Value);

            }
            else
            {
                recpiantsIds = await _synapseContext.Recognitions
               .Include(x => x.RecognitionEvents).ThenInclude(y => y.EventType)
               .Include(x => x.User).ThenInclude(y => y.AuthUser)
               .Where(x => x.CodeRecognition == recognition.CodeRecognition && x.UserId != request.Sender)
               .Select(x => x.UserId.Value)
               .ToListAsync();
            }

            List<User> recpiants = await _synapseContext.Users.Where(x => recpiantsIds.Contains(x.Id)).ToListAsync();

            #endregion

            #region Notification body 
            List<string> RecepiantsNamesList = recpiants.Select(x => x.Prenom + " " + x.Nom).ToList();
            string RecepiantsNames = string.Join(" , ", RecepiantsNamesList.ToArray());
            if(RecepiantsNames=="")
            {
                RecepiantsNames = "her/him";
            }
            if (request.IsLike)
            {
                recepiantMessage = senderFullName + " liked your recent recognition that you have received from " + RecognitionWriterName;
                RecognitionriterMessage = senderFullName + " liked your recent recognition that you gave to " + RecepiantsNames;

            }
            else
            {
                recepiantMessage = senderFullName + " commented on your recent recognition that you have received from " + RecognitionWriterName;
                RecognitionriterMessage = senderFullName + " commented on your recent recognition that you gave to " + RecepiantsNames;
            }
            #endregion
            RecognitionEvent recognitionEvent = new RecognitionEvent
            {
                EventTypeId = _synapseContext.EventTypes.Where(x => x.Code.Equals(reaction)).Select(x => x.Id).FirstOrDefault(),
                CommentMessage = request.Comment,
                RecognitionId = request.Recognition,
                Sender = request.Sender

            };
            await _synapseUnitOfWork.recognitionEventRepository.AddAsync(recognitionEvent, cancellationToken);

            await _synapseUnitOfWork.SaveAsync();
            // RecognitionWriter Notification
            if (request.Sender != RecognitionWriter.Id)
            {
                await _NotificationService.SendNotifAsync( reaction, NotifTitle, RecognitionriterMessage, RecognitionWriter.Id, cancellationToken);
            }

            await _NotificationService.SendNotifAsync( reaction, NotifTitle, recepiantMessage, recpiantsIds, cancellationToken);

            return true ;

        }

    }
}
