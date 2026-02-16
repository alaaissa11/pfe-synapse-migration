using Application.Services.Cases.GetAllPoint;
using MediatR;
using Microsoft.AspNetCore.Mvc;
using System.Threading.Tasks;
using System.Threading;
using System;
using API.Requests;
using MediatR;
using Microsoft.AspNetCore.Http;
using Queries.Data;
using System.Collections.Generic;
using System.Threading.Tasks;
namespace API.Controllers
{
    [ApiController]
    [Route("api/Point")]
    [ApiExplorerSettings(GroupName = "Point")]
    public class PointController : Controller
    {
        private readonly IMediator _mediator;

        public PointController(IMediator mediator)
        {
            _mediator = mediator;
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

    }
}
