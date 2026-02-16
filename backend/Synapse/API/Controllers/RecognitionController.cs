
using API.Requests;
using Application.Services.Cases.GetAllPoint;
using Application.Services.Cases.GetListeRecentlyRecognized;
using Application.Services.Cases.GetPointByUserId;
using Application.Services.Cases.GetTopAppreciated;
using Application.Services.Cases.GetTopGenerous;
using Application.Services.Cases.HistoriquePoint;
using Application.Services.Cases.LikeOrComment;
using Application.Services.Cases.ListRecognition;
using MediatR;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using System;
using System.Threading;
using System.Threading.Tasks;


namespace API.Controllers
{
    [Route("api/Recognition")]
    [ApiController]
    public class RecognitionController : Controller
    {
        #region Varriables
        /// <summary>
        /// The mediator
        /// </summary>
        private readonly IMediator _mediator;
        #endregion

        #region Constructeur
        /// <summary>
        /// Recognition Controller
        /// </summary>
        /// <param name="mediator"></param>
        public RecognitionController(IMediator mediator)
        {
            _mediator = mediator;
        }
        #endregion


        #region EndPoints
        #region Commands
        [HttpPost("[action]")]
        public async Task<ActionResult<Guid>> AddRecognition([FromForm] AddRecognitionRequest request)
        {
            // Validation des paramètres.
            if (request == null)
            {
                return BadRequest("Request ne peut pas être null.");
            }

            var result = await _mediator.Send(request.ToCommand());
            return Ok(result);
        }
        [HttpPost("[action]")]
        public async Task<ActionResult<Guid>> AddCommentOrLikRecognition([FromBody] LikeOrCommentCommandRequest request)
        {
            // Validation des paramètres.
            if (request == null)
            {
                return BadRequest("Request ne peut pas être null.");
            }

            var result = await _mediator.Send(request.ToCommand());
            return Ok(result);
        }

        #endregion
        #region Queries

        #region RecognitionFeed
        /// <summary>
        /// Recognition feed
        /// </summary>
        /// <param name="userId"></param>
        /// <returns></returns>
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        public async Task<IActionResult> GetRecognitionFeed([FromQuery] Guid? userId)
        {
            try
            {
                var result = await _mediator.Send(new ListRecognitionQuery(userId));

                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }
        }
        [HttpGet("{userId}")]
        [ProducesResponseType(typeof(int), 200)]
        [ProducesResponseType(400)]
        public async Task<IActionResult> GetUserPoints(Guid userId, CancellationToken cancellationToken)
        {
            if (userId == Guid.Empty)
                return BadRequest("Invalid user ID");

            int points = await _mediator.Send(new GetPointsCommand(userId), cancellationToken);
            return Ok(points);
        }
        #endregion
        #region TopAppreciated
        /// <summary>
        /// Top Appreciated  
        /// </summary> 
        /// <returns></returns>
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        public async Task<IActionResult> GetTopAppreciated([FromQuery] int? Month =0, [FromQuery] int? Year =0)
        {
            try
            {
                var result = await _mediator.Send(new GetTopAppreciatedQuery(Month.Value, Year.Value));

                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }
        }
        #endregion

        #region TopGenerous
        /// <summary>
        ///list Top  Generous  
        /// </summary> 
        /// <returns></returns>
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        public async Task<IActionResult> GetTopGenerous([FromQuery] int? Month = 0, [FromQuery] int? Year = 0)
        {
            try
            {
                var result = await _mediator.Send(new GetTopGenerousQuery(Month.Value, Year.Value));

                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }
        }
        #endregion

        #region List Recently Recognized
        /// <summary>
        ///Get List  Recently Recognized
        /// </summary> 
        /// <returns></returns>
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        public async Task<IActionResult> GetListRecentlyRecognized()
        {
            try
            {
                var result = await _mediator.Send(new GetListeRecentlyRecognizedQuery());

                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }
        }
        #endregion

        #region Details Point by userId
        /// <summary>
        /// Get Point By UserId
        /// </summary>
        /// <param name="userId"></param>
        /// <returns></returns>
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        public async Task<IActionResult> GetPointByUserId(Guid userId)
        {
            try
            {
                var result = await _mediator.Send(new GetPointByUserIdQuery(userId));

                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }
        }


        [HttpPost("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        public async Task<IActionResult> GetPointByUserId([FromBody] LikeOrCommentCommandRequest request)
        {
            // Validation des paramètres.
            if (request == null)
            {
                return BadRequest("Request ne peut pas être null.");
            }

            var result = await _mediator.Send(request.ToCommand());
            return Ok(result);
        }
        #endregion

        #region Historique Point
        /// <summary>
        ///list Top  Generous  
        /// </summary> 
        /// <returns></returns>
        [HttpGet("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        public async Task<IActionResult> GetHistoricPoint(Guid userId )
        {
            try
            {
                var result = await _mediator.Send(new HistoriquePointQuery(userId));

                return Ok(result);
            }
            catch (Exception)
            {
                throw;
            }
        }
        #endregion
        #endregion

        #endregion


    }

}
