using API.Requests;
using Application.Services.Cases.CreateUser;
using Application.Services.Cases.DeleteUserById;
using Application.Services.Cases.GetListAllCollab;
using Application.Services.Cases.GetListCollabByUserId;
using Application.Services.Cases.GetListNotificationByUserId;
using Application.Services.Cases.GetListUserByDepartment;
using Application.Services.Cases.GetUserById;
using Application.Services.Cases.ListAllUsers;
using Application.Services.Cases.NewCreateUser;
using Application.Services.Cases.RestorUser;
using Application.Services.Cases.SeeNotification;
using Application.Services.Cases.UpdateDefaultPassword;
using Application.Services.Cases.UpdateStatutUser;
using Application.Services.Cases.UpdateUser;
using MediatR;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Logging;
using Queries.Data;
using Serilog.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;


namespace API.Controllers
{
    [Route("api/User")]
    [ApiController]
    public class UserController : Controller
    {
        #region Varriables
        /// <summary>
        /// The mediator
        /// </summary>
        private readonly IMediator _mediator;
        private readonly ILogger<UserController> _logger;
        #endregion

        #region Constructeur
        /// <summary>
        /// 
        /// </summary>
        /// <param name="mediator"></param>
        public UserController(IMediator mediator, ILogger<UserController> logger)
        {
            _mediator = mediator;
            _logger = logger;
        }
        #endregion


        #region EndPoints

        /// <summary>
        /// </summary>
        ///<remarks>
        /// [0] -- ADMIN
        ///    
        /// [1] -- MANAGER
        ///    
        /// [2] -- EMPLOYEE
        /// </remarks>
        /// <param name="a"></param>
        /// <returns></returns>
        /// 
        [HttpPost("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status406NotAcceptable)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> CreateUser(CreateUserCommand a)
        {
            var result = await _mediator.Send(a);
            if (result == null)
            {
                return StatusCode(409, " Email already exist !");
            }
            return Ok(result);

        }
        [HttpPost("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        //[ProducesResponseType(StatusCodes.Status406NotAcceptable)]
        [ProducesResponseType(StatusCodes.Status409Conflict)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        [ProducesResponseType(StatusCodes.Status500InternalServerError)]
        public async Task<IActionResult> NewCreateUser(NewCreateUserCommand a)
        {
            _logger.LogInformation($"Received FunctionId: {a.FunctionId}");
            var result = await _mediator.Send(a);
            
            return Ok(result);
        }


      
        
        /// <summary>
        /// UpdateUser
        /// </summary>
        /// <param name="userId"></param>
        /// <param name="request"></param>
        /// <returns></returns>
        [HttpPut("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<ActionResult<UserModelData>> UpdateUser([FromForm] UpdateUserRequest request)
        {

            try
            {
                var result = await _mediator.Send(request.ToCommand());
                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }



        }
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<ActionResult<object>> GetListUserByIdDepartement(Guid Id)
        {

            try
            {
                var result = await _mediator.Send(new GetUserByIdDepartementCommand(Id));
                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }



        }


        [HttpDelete("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> DeleteUser(Guid Id)

        {

            try
            {

                var result = await _mediator.Send(new DeleteUserByIdCommand(Id));


                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }




        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="UserId"></param>
        /// <returns></returns>
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status406NotAcceptable)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<ActionResult<UserModel>> GetUserUserById([FromQuery] Guid UserId)
        {
            if (UserId == Guid.Empty)
            {
                return BadRequest();
            }
            var result = await _mediator.Send(new GetUserByIdQuery(UserId));

            return Ok(result);

        }
       
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        public async Task<ActionResult<ICollection<UserModel>>> GetAllUsers()
        {
            try
            {



                var result = await _mediator.Send(new ListAllUsersQuery());

                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }
        }



        /// <summary>
        /// 
        /// </summary>
        /// <param name="request"></param>
        /// <returns></returns>
        [HttpPut("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> SetUserPasswordByDefaultPassword( [FromBody] UpdateDefaultPasswordCommand request)
        {

            try
            {
                var result = await _mediator.Send(request);
                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }



        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="request"></param>
        /// <returns></returns>
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> GetAllCollaborateur()
        {

            try
            {
                var result = await _mediator.Send(new GetListAllCollabQuery());
                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }



        } 
        
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<ActionResult<List<UserModel>>> GetListCollabByUserId([FromQuery] Guid Id)
        {

            try
            {
                var result = await _mediator.Send(new GetListCollabByUserIdQuery(Id));
                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }



        } 

        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<ActionResult<List<NotificationFeed>>> GetListNotificationByUserId([FromQuery] Guid Id)
        {

            try
            {
                var result = await _mediator.Send(new GetListNotificationByUserIdQuery(Id));
                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }



        }
        [HttpPut("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> SeeNotification([FromQuery] Guid Id)
        {

            try
            {
                var result = await _mediator.Send(new SeeNotificationCommand(Id));
                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }
        }

        [HttpPut("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> UpdateStatutUser([FromBody] UpdateStatutUserCommand request)
        {

            try
            {
                var result = await _mediator.Send(request);
                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }



        }

        [HttpPut("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> RestorUser([FromQuery] Guid id)
        {

            try
            {
                var result = await _mediator.Send(new RestorUserCommand(id));
                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }



        }

        #endregion

    }
}

