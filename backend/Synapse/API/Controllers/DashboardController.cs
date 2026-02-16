using Application.Services.Cases.CollabAVGTeam;
using Application.Services.Cases.CollabRecievedPoints;
using Application.Services.Cases.GetRecievedPointByUser;
using Application.Services.Cases.GetRecivedPointByTeam;
using Application.Services.Cases.GetSenderPointByUserName;
using Application.Services.Cases.GetTeamExchangePoint;
using MediatR;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Controllers
{
    [Route("api/Dashboard")]
    [ApiController]
    public class DashboardController : Controller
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
        public DashboardController(IMediator mediator)
        {
            _mediator = mediator;
        }
        #endregion

        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> GetRecivedPointByRecognitionType(Guid IdSender,string Year,string Quarter,Boolean IsAdmin)
        {
            var result = await _mediator.Send(new GetRecivedPointByTeamQuery(IdSender,Year,Quarter,IsAdmin));
            if (result == null)
                return BadRequest("id invalide");

            return Ok(result);
        }

        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> GetRecivedPointByUserName(Guid IdSender, string Year, string Quarter, Boolean IsAdmin)
        {
            var result = await _mediator.Send(new GetRecievedPointByUserQuery(IdSender,Year,Quarter,IsAdmin));
            if (result == null)
                return BadRequest("id invalide");

            return Ok(result);
        }
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> GetSenderPointByUserName(Guid IdSender, string Year, string Quarter)
        {
            var result = await _mediator.Send(new GetSenderPointByUserNameQuery(IdSender,Year,Quarter));
            if (result == null)
                return BadRequest("id invalide");

            return Ok(result);
        }
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> GetTeamExchangePoints(Guid IdCollab,string Year,string Quarter, Boolean IsAdmin)
        {
            var result = await _mediator.Send(new GetTeamExchangePointQuery(IdCollab, Year, Quarter,IsAdmin));
            if (result == null)
                return BadRequest("id invalide");

            return Ok(result);
        }
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> GetCollabPoints(Guid Id,int Type, string Year, string Quarter)
        {
            var result = await _mediator.Send(new CollabRecievedPointsQuery(Id,Type,Year,Quarter));
            if (result == null)
                return BadRequest("id invalide");

            return Ok(result);
        }
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> CollabAVGPoints(Guid Id,int type, string Year, string Quarter)
        {
            var result = await _mediator.Send(new CollabAVGTeamQuery(Id,type,Year,Quarter));
            if (result == null)
                return BadRequest("id invalide");

            return Ok(result);
        }
        
    }
}
