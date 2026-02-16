


using Synapse.Application.Core;

namespace Domain.Interfaces
{
    public interface ISynapseUnitOfWork : IUnitOfWork
    {

        IUserRepository userRepository { get; }
        IForgetPasswordUserRepository forgetPasswordUserRepository { get; }
        ICollectedPointsRepository collectedPointsRepository { get; }
        ICommentaireObjectifRepository commentaireObjectifRepository { get; }
        IEventTypeRepository eventTypeRepository { get; }
        IFileRepository fileRepository { get; }
        IGiftedPointsRepository giftedPointsRepository { get; }
        INotificationRepository notificationRepository { get; }
        IObjectifRepository objectifRepository { get; }
        IPointRepository pointRepository { get; }
        IRecognitionEventRepository recognitionEventRepository { get; }
        IRecognitionReposiotry recognitionReposiotry { get; }
        IRecognitionTypeRepository recognitionTypeRepository { get; }
        ITaskRepository taskRepository { get; }
        IUserAuthRepository userAuthRepository { get; }
        IGivebalePointRepository  GivebalePointRepository { get; }
        IDepartmentRepository  DepartmentRepository { get; }
        IFunctionRepository   FunctionRepository { get; }
        ISkillRepository SkillRepository { get; }
        ITaskObjectifRepository TaskObjectifRepository { get; }
        IGiftShopRepository  GiftShopRepository { get; }
        IDemandeGiftShopRepository  DemandeGiftShopRepository { get; }
        IWorkflowDemandeRepository  WorkflowDemandeRepository { get; }
        IDeviceRepository DeviceRepository { get; }
        IIconRepository  IconRepository { get; }
        IBadgeRepository    IBadgeRepository { get; }





    }
}
