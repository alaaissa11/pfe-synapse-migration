using API.Requests;
using Application.Services.Cases.AddIcone;
using Application.Services.Cases.DeleteRecognitionType;
using Application.Services.Cases.GetAllDepartment;
using Application.Services.Cases.GetAllRecognitionType;
using Application.Services.Cases.GetDepartmentbyId;
using Application.Services.Cases.GetEnvirementsVarriables;
using Application.Services.Cases.GetGivebalePoint;
using Application.Services.Cases.GetListIconesByType;
using Application.Services.Cases.GetRecognitionTypeById;
using Application.Services.Cases.SendNotification;
using FirebaseAdmin;
using FirebaseAdmin.Messaging;
using Google.Apis.Auth.OAuth2;
using MediatR;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Newtonsoft.Json;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Net.Http;
using System.Text;
using System.Threading.Tasks;


namespace API.Controllers
{
    [Route("api/Param")]
    [ApiController]
    public class SettingsController : Controller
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
        public SettingsController(IMediator mediator)
        {
            _mediator = mediator;
        }
        #endregion

        #region GetRecognitionTypeById
        ///<summary>
        ///Get Recognition Type by Id
        ///</summary>
        ///<param name="recognitionTypeId"></param>
        ///<returns></returns>
        [HttpGet("[action]")]
        public async Task<ActionResult<EnvirementVarriablesData>> GetEnvirementVarriables ()
        {
           
            var result = await _mediator.Send(new GetEnvirementsVarriablesQuery());
            return Ok(result);
        }
        #endregion
        #region Notification

        //TestNotif

        ///<summary>
        ///Get Recognition Type by Id
        ///</summary>
        ///<param name="recognitionTypeId"></param>
        ///<returns></returns>
        [HttpPost("[action]")]
        public async Task<ActionResult<EnvirementVarriablesData>> SendNotif(SendNotificationCommand cmd)
        {
           // var cmd = new SendNotificationCommand(title, body,topic);
            var resultat=await _mediator.Send(cmd);
            return Ok(resultat);
        }

        #endregion


    }


}
 

