using Application.Services.Cases.LikeOrComment;
using Application.Services.ExternalServices.NotificationService;
using Application.Services.Helper;
using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.Extensions.Configuration;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.AddRecognition
{
    public class AddRecognitionCommandHandler : IRequestHandler<AddRecognitionCommand, List<Guid>>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IPointReadRepository _pointReadRepository;
        private readonly IRecognitionTypeReadRepository _recognitionTypeReadRepository;
        private readonly IConfiguration _configuration;
        private readonly INotificationServices _NotificationService;
        private readonly IDeviceReadRepository _dviceReadRepository;
        private readonly IUserReadRepository _userReadRepository;
        private readonly IConnecteurService _connecteurService;
        private readonly IMediator _mediator;
        private readonly SynapseContext _context;


        public AddRecognitionCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IPointReadRepository pointReadRepository, IRecognitionTypeReadRepository recognitionTypeReadRepository, IConfiguration configuration, INotificationServices notificationService, IDeviceReadRepository dviceReadRepository, IUserReadRepository userReadRepository, IConnecteurService connecteurService, IMediator mediator, SynapseContext context)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _pointReadRepository = pointReadRepository;
            _recognitionTypeReadRepository = recognitionTypeReadRepository;
            _configuration = configuration;
            _NotificationService = notificationService;
            _dviceReadRepository = dviceReadRepository;
            _userReadRepository = userReadRepository;
            _connecteurService = connecteurService;
            _mediator = mediator;
            _context = context;
        }

        public async Task<List<Guid>> Handle(AddRecognitionCommand request, CancellationToken cancellationToken)
        {
            List<Guid> recognitionIds = new List<Guid>();
            Guid RecCode = request.RecepiantUsers.Count > 1 ? Guid.NewGuid() : Guid.Empty;
            Point Senderpoint = await _pointReadRepository.GetPointbyUserId(request.SenderId, cancellationToken);
            var i = 0;
            foreach (var Recepientuser in request.RecepiantUsers)
            {
                #region Add Reconition
                var entityReconition = request.toEntityRecognition();
                entityReconition.UserId = Recepientuser;
                entityReconition.CodeRecognition = RecCode;
                await _synapseUnitOfWork.recognitionReposiotry.AddAsync(entityReconition, cancellationToken);
                recognitionIds.Add(entityReconition.Id);
                await _synapseUnitOfWork.SaveAsync();
               


                // add first commentaire 
                if (request.Comment!=null && i==0)
                {
                    try
                    {
                        LikeOrCommentCommand com = new LikeOrCommentCommand(false, request.Comment, request.SenderId, entityReconition.Id);
                        await _mediator.Send(com);
                    }
                    catch
                    {
                        continue;
                    }
                }
                i++;
               
                
                #endregion
                #region  Points 
                #region Sender Points Managment 

                //increment Sender Gifted Points 
                GiftedPoints SendergiftedPoints = new GiftedPoints
                {
                    PointId = Senderpoint.Id,
                    PointsNumber = request.Points * (-1),
                    SenderID = request.SenderId,
                    RecepientID = Recepientuser,
                    CreatedDate = DateTime.UtcNow

                };
                await _synapseUnitOfWork.giftedPointsRepository.AddAsync(SendergiftedPoints, cancellationToken);
                #endregion

                #region Recepiant  Points Managment 
                //Add CollectedPoint Entity  to the recepiant 
                Point point = await _pointReadRepository.GetPointbyUserId(Recepientuser, cancellationToken);
                CollectedPoints collectedPoints = new CollectedPoints
                {
                    PointId = point.Id,
                    PointsNumber = request.Points,
                    RecepiantId = Recepientuser,
                    SenderId = request.SenderId,
                    CreatedDate = DateTime.UtcNow
                };
                await _synapseUnitOfWork.collectedPointsRepository.AddAsync(collectedPoints, cancellationToken);
                // Update the Recepiant CollectedPointSum in Point Entity
                point.CollectedPointsSum = request.Points + point.CollectedPointsSum;
                await _synapseUnitOfWork.pointRepository.UpdateAsync(point, cancellationToken);
                #endregion


                #endregion
            }
            //Update The Recepiant GiftedPointsSum in SenderPoint Entity 
            int updatedSenderGiftedPoints = request.Points;
            Senderpoint.GiftedPointsSum = Senderpoint.GiftedPointsSum - updatedSenderGiftedPoints;
            await _synapseUnitOfWork.pointRepository.UpdateAsync(Senderpoint, cancellationToken);

            #region files traitment
            if (recognitionIds.Count != 0)
            {
                if (request.Files !=null)
                {

                    foreach (var file in request.Files)
                    {
                        // add entity file recognition 
                        Guid FileRecgnitionId = Guid.NewGuid();
                        string filePath = Helper.EnvirementVarriableHelper.GetPath(_configuration, "R");

                        byte[] dataBytes = null;
                        if (file.Length > 0)
                        {
                            using (var ms = new MemoryStream())
                            {
                                file.CopyTo(ms);
                                dataBytes = ms.ToArray();
                            }
                        }
                        string newName = FileRecgnitionId.ToString() +  System.IO.Path.GetExtension(file.FileName); ;
                        FileUploadRequest fileUploadRequest = new FileUploadRequest
                        {
                            FileName = filePath,
                            FileData = dataBytes,
                            NewName = newName,
                            Path = filePath
                        };

                        await _connecteurService.UploadFile(fileUploadRequest);
                        string FinalPath = filePath + newName;
                     
                        Domain.Entities.File entityFile = new Domain.Entities.File
                        {
                            Id = FileRecgnitionId,
                            FilePath = FinalPath,
                            RecognitionId = recognitionIds.First()
                        };
                        await _synapseUnitOfWork.fileRepository.AddAsync(entityFile, cancellationToken);



                    }
                }


            }
            #endregion

            var res = await _synapseUnitOfWork.SaveAsync();
           

            if (res != 1)
            {


                RecognitionTypeRow typeReconitionType = await _recognitionTypeReadRepository.GetRecognitionTypeById(request.RecognitionTypeId, cancellationToken);
                User Sender = await _userReadRepository.GetUserEntityById(request.SenderId, cancellationToken);
                string message = "You Recieved "
                        + request.Points + " points for " + typeReconitionType.Libelle + " from " + Sender.Prenom + " " + Sender.Nom;

                await _NotificationService.SendNotifAsync("R", "Recognition", message, request.RecepiantUsers, cancellationToken);




            }


            return recognitionIds;
        }
    }
}
