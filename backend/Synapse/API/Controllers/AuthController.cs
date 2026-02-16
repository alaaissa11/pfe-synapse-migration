using API.Requests;
using Application.Services.Cases.AuthUser;
using Application.Services.Cases.ForgetPassword;
using Application.Services.Cases.UpdatePassword;
using MediatR;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using System;
using System.Threading.Tasks;

namespace API.Controllers
{
    [Route("api/Auth")]
    [ApiController]
    public class AuthController : Controller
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
        public AuthController(IMediator mediator)
        {
            _mediator = mediator;
        }
        #endregion

        [HttpPost("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        [ProducesResponseType(StatusCodes.Status401Unauthorized)]
        public async Task<ActionResult<LoginResponse>> Login([FromBody] AuthUserCommand a)
        {
            var result = await _mediator.Send(a);
            if (result == null)
            {
                return BadRequest();
            }

            if (result.token != null)
            {
                //  result.user.Password = "*********";
                return new LoginResponse
                {
                    FirstLogin = result.FirstLogin,
                    token = result.token,
                    user = result.user,
                };
            }
            else return Unauthorized();



        }
        [HttpPost("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> ForgetPassword([FromBody] ForgetPasswordCommand a)
        {
            var result = await _mediator.Send(a);
            if (result == 0)
                return BadRequest("email introuvable");
            return Ok(result);
        }
        [HttpPost("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<ActionResult<Boolean>> ResetPassword([FromBody] UpdatePasswordCommand a)
        {
            var result = await _mediator.Send(a);
            if (!result)
                return BadRequest(result);

            return Ok(result);
        }

        [HttpPost("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        public async Task<ActionResult<LoginResponse>> AddFcmToken([FromBody] AddFcmTokenCommandRequest a)
        {
            var result = await _mediator.Send(a.ToCommand());
            return Ok(result);



        }
    }
}

