namespace Application.Services.ExternalServices.SendMail
{

    public interface IEmailSender
    {
        void SendEmail(Message message);
    }


}
