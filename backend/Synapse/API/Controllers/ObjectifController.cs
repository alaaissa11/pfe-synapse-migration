using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using API.Requests;
using Application.Services.Cases.AddObjectif;
using Application.Services.Cases.GetBadgeByIdCollab;
using Application.Services.Cases.GetListObject;
using Application.Services.Cases.GetObjectifById;
using Application.Services.Cases.GetObjectifByIdCollab;
using Application.Services.Cases.GetObjectifByIdManager;
using Application.Services.Cases.UpdateStatutObjectif;
using Application.Services.Cases.UpdateTaskStatut;
using MediatR;
using Microsoft.AspNetCore.Mvc;

namespace API.Controllers
{
    [Route("api/Param")]
    [ApiController]
    public class ObjectifController : Controller
    {
        #region Varriables
        /// <summary>
        /// The mediator
        /// </summary>
        private readonly IMediator _mediator;
        #endregion
        #region Constructeur
        /// <summary>
        /// 
        /// </summary>
        /// <param name="mediator"></param>
        public ObjectifController(IMediator mediator)
        {
            _mediator = mediator;
        }
        #endregion
        #region EndPoints

        /// <summary>
        /// Get List skills
        /// </summary>
        /// <returns></returns>
        [HttpGet("[action]")]
        public async Task<IActionResult> GetObjectifById(Guid Id)
        {
            if ( Id == Guid.Empty)
                return BadRequest("Id invalide");
            var result = await _mediator.Send(new GetObjectByIdCommand(Id));
                if (result == null)
                return BadRequest("No data found");

            return Ok(result);
        }
        /// <summary>
        /// Get List skills
        /// </summary>
        /// <returns></returns>
        [HttpGet("[action]")]
        public async Task<IActionResult> GetAllObjectif()
        {
            var result = await _mediator.Send(new GetListObjectQuery());
            if (result == null)
                return BadRequest("No data found");
            return Ok(result);
        }
        /// <summary>
        /// Get List skills
        /// </summary>
        /// <returns></returns>
        [HttpGet("[action]")]
        public async Task<IActionResult> GetObjectifByIdCollab(Guid Id)
        {
            if (Id == null || Id == Guid.Empty)
                return BadRequest("Id invalide");
            
            var result = await _mediator.Send(new GetObjectifByIdCollabQuery(Id));
            if (result == null)
                return BadRequest("No data found");
            return Ok(result);
        }
        /// <summary>
        /// Get List skills
        /// </summary>
        /// <returns></returns>
        [HttpGet("[action]")]
        public async Task<IActionResult> GetObjectifByIdManager(Guid Id)
        {
            if (Id == null || Id == Guid.Empty)
                return BadRequest("Id invalide");
            var result = await _mediator.Send(new GetObjectifByIdManagerQuery(Id));
            if (result == null)
                return BadRequest("No data found");
            return Ok(result);
        }
        /// <summary>
        /// Get List skills
        /// </summary>
        /// <returns></returns>
        [HttpPut("[action]")]
        public async Task<IActionResult> UpdateStatutTask(UpdateTaskStatutCommand cmd )
        {
            foreach(var cmdd in cmd.List)
            if ( cmdd.IdTask == Guid.Empty || cmdd.IdObjectif == Guid.Empty)
                return BadRequest("Data invalide");
            var result = await _mediator.Send(cmd);
            if (!result)
                return BadRequest("bad info");
            return Ok(result);
        }
        /// <summary>
        /// Get List skills
        /// </summary>
        /// <returns></returns>
        [HttpPut("[action]")]
        public async Task<IActionResult> UpdateStatutObjectif(UpdateStatutObjectifCommand cmd)
        {
            if (cmd.Id == Guid.Empty)
                return BadRequest("Id vide");
            var result = await _mediator.Send(cmd);
            if (!result)
                return BadRequest("bad info");
            return Ok(result);
        }
        /// <summary>
        /// add skill
        /// </summary>
        /// <returns></returns>
        [HttpPost("[action]")]
        public async Task<IActionResult> AddObjectif(AddObjectifCommand cmd)
        {
            var result = await _mediator.Send(cmd);

            return Ok(result);
        } 
        
        [HttpPost("[action]")]
        public async Task<IActionResult> AddObjectifComment(CommentOnObjectifCommandRequest cmd)
        {
            var result = await _mediator.Send(cmd.ToCommand());

            return Ok(result);
        }
        [HttpGet("[action]")]
        public async Task<IActionResult> GetListBadges(Guid id)
        {
            var result = await _mediator.Send(new GetBadgeByIdCollabQuery(id));

            return Ok(result);
        }

        #endregion
    }
}

