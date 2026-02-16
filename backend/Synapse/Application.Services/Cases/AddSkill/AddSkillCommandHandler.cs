using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Microsoft.Extensions.Configuration;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Threading;
using System.Threading.Tasks;
using System.IO;
using Application.Services.Cases.AddIcone;
using Queries.Services;

namespace Application.Services.Cases.AddSkill
{
    public class AddSkillCommandHandler : IRequestHandler<AddSkillCommand, Guid>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IIconeReadRepository _iconeReadRepository;
        private readonly IConfiguration _configuration;
        private readonly IConnecteurService _connecteurService;
        private readonly IMediator _mediator;

        public AddSkillCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IIconeReadRepository iconeReadRepository, IConnecteurService connecteurService, IMediator mediator)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _iconeReadRepository = iconeReadRepository;
            _connecteurService = connecteurService;
            _mediator = mediator;
        }

        public async Task<Guid> Handle(AddSkillCommand request, CancellationToken cancellationToken)
        {
            Guid skillId = Guid.NewGuid();

            string iconPath = null;
            if (request.icon != null && request.icon.Length > 0)
            {
                var addIconeCommand = new AddIconeCommand(
                    request.icon,         // IFormFile
                    skillId.ToString(),       // string
                    "IS"                      // string
                );


                iconPath = await _mediator.Send(addIconeCommand, cancellationToken);
            }

            Skill skill = new Skill
            {
                Id = skillId,
                Titre = request.titre,
                Description = request.Description,
                Icon = iconPath
            };

            await _synapseUnitOfWork.SkillRepository.AddAsync(skill, cancellationToken);
            await _synapseUnitOfWork.SaveAsync(cancellationToken);

            foreach (var ts in request.tasks)
            {
                Domain.Entities.Task task = new Domain.Entities.Task
                {
                    Description = ts.Description,
                    Points = ts.Points,
                    SkillId = skill.Id
                };

                await _synapseUnitOfWork.taskRepository.AddAsync(task, cancellationToken);
                await _synapseUnitOfWork.SaveAsync(cancellationToken);
            }

            return skill.Id;
        }



    }
}
