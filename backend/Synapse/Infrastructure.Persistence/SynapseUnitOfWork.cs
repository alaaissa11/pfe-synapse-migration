
using Domain.Interfaces;
using Microsoft.Extensions.DependencyInjection;
using Synapse.Application.Core;
using System;

namespace Infrastructure.Persistence
{

    public class SynapseUnitOfWork : UnitOfWork<SynapseContext>, ISynapseUnitOfWork
    {
        /// <summary>
        /// The service provider
        /// </summary>
        private readonly IServiceProvider _serviceProvider;

        /// <summary>
        /// Gets the user repository.
        /// </summary>
        /// <value>
        /// The user repository.
        /// </value>   
        private IForgetPasswordUserRepository _forgetPasswordUserRepository;
        public IForgetPasswordUserRepository forgetPasswordUserRepository
        {
            get { return _forgetPasswordUserRepository ?? (_forgetPasswordUserRepository = _serviceProvider.GetRequiredService<IForgetPasswordUserRepository>()); }
        }
        /// <summary>
        /// Gets the user repository.
        /// </summary>
        /// <value>
        /// The user repository.
        /// </value>   
        private IUserRepository _userRepository;
        public IUserRepository userRepository
        {
            get { return _userRepository ?? (_userRepository = _serviceProvider.GetRequiredService<IUserRepository>()); }
        }
        private ICollectedPointsRepository _collectedPointsRepository;

        private ISkillRepository _skillRepository;
        public ISkillRepository SkillRepository
        {
            get { return _skillRepository ?? (_skillRepository = _serviceProvider.GetRequiredService<ISkillRepository>()); }
        }
        public ICollectedPointsRepository collectedPointsRepository
        {
            get { return _collectedPointsRepository ?? (_collectedPointsRepository = _serviceProvider.GetRequiredService<ICollectedPointsRepository>()); }
        }
        private ICommentaireObjectifRepository _commentaireObjectifRepository;
        public ICommentaireObjectifRepository commentaireObjectifRepository
        {
            get { return _commentaireObjectifRepository ?? (_commentaireObjectifRepository = _serviceProvider.GetRequiredService<ICommentaireObjectifRepository>()); }
        }
        private IEventTypeRepository _eventTypeRepository;
        public IEventTypeRepository eventTypeRepository
        {
            get { return _eventTypeRepository ?? (_eventTypeRepository = _serviceProvider.GetRequiredService<IEventTypeRepository>()); }
        }

        private IFileRepository _fileRepository;
        public IFileRepository fileRepository
        {
            get { return _fileRepository ?? (_fileRepository = _serviceProvider.GetRequiredService<IFileRepository>()); }
        }

        private IGiftedPointsRepository _giftedPointsRepository;
        public IGiftedPointsRepository giftedPointsRepository
        {
            get { return _giftedPointsRepository ?? (_giftedPointsRepository = _serviceProvider.GetRequiredService<IGiftedPointsRepository>()); }
        }

        private INotificationRepository _notificationRepository;
        public INotificationRepository notificationRepository
        {
            get { return _notificationRepository ?? (_notificationRepository = _serviceProvider.GetRequiredService<INotificationRepository>()); }
        }

        private IObjectifRepository _objectifRepository;
        public IObjectifRepository objectifRepository
        {
            get { return _objectifRepository ?? (_objectifRepository = _serviceProvider.GetRequiredService<IObjectifRepository>()); }
        }

        private IPointRepository _pointRepository;
        public IPointRepository pointRepository
        {
            get { return _pointRepository ?? (_pointRepository = _serviceProvider.GetRequiredService<IPointRepository>()); }
        }

        private IRecognitionEventRepository _recognitionEventRepository;
        public IRecognitionEventRepository recognitionEventRepository
        {
            get { return _recognitionEventRepository ?? (_recognitionEventRepository = _serviceProvider.GetRequiredService<IRecognitionEventRepository>()); }
        }

        private IRecognitionReposiotry _recognitionReposiotry;
        public IRecognitionReposiotry recognitionReposiotry
        {
            get { return _recognitionReposiotry ?? (_recognitionReposiotry = _serviceProvider.GetRequiredService<IRecognitionReposiotry>()); }
        }

        private IRecognitionTypeRepository _recognitionTypeRepository;
        public IRecognitionTypeRepository recognitionTypeRepository
        {
            get { return _recognitionTypeRepository ?? (_recognitionTypeRepository = _serviceProvider.GetRequiredService<IRecognitionTypeRepository>()); }
        }

        private ITaskRepository _taskRepository;
        public ITaskRepository taskRepository
        {
            get { return _taskRepository ?? (_taskRepository = _serviceProvider.GetRequiredService<ITaskRepository>()); }
        }

        private IUserAuthRepository _userAuthRepository;
        public IUserAuthRepository userAuthRepository
        {
            get { return _userAuthRepository ?? (_userAuthRepository = _serviceProvider.GetRequiredService<IUserAuthRepository>()); }
        }
        
        private IGivebalePointRepository  _givebalePointRepository;
        public IGivebalePointRepository  GivebalePointRepository
        {
            get { return _givebalePointRepository ?? (_givebalePointRepository = _serviceProvider.GetRequiredService<IGivebalePointRepository>()); }
        }


        private IDepartmentRepository  _departmentRepository;
        public IDepartmentRepository  DepartmentRepository
        {
            get { return _departmentRepository ?? (_departmentRepository = _serviceProvider.GetRequiredService<IDepartmentRepository>()); }
        }
        public IFunctionRepository _functionRepository;
        public IFunctionRepository FunctionRepository
        {
            get { return _functionRepository ?? (_functionRepository = _serviceProvider.GetRequiredService<IFunctionRepository>()); }
        }

        public ITaskObjectifRepository _taskObjectifRepository ;
        public ITaskObjectifRepository TaskObjectifRepository
        {
            get { return _taskObjectifRepository ?? (_taskObjectifRepository = _serviceProvider.GetRequiredService<ITaskObjectifRepository>()); }
        }
        
        public IGiftShopRepository  _giftShopRepository ;
        public IGiftShopRepository  GiftShopRepository
        {
            get { return _giftShopRepository ?? (_giftShopRepository = _serviceProvider.GetRequiredService<IGiftShopRepository>()); }
        }

        public IDemandeGiftShopRepository _demandeGiftShopRepository;
        public IDemandeGiftShopRepository  DemandeGiftShopRepository
        {
            get { return _demandeGiftShopRepository ?? (_demandeGiftShopRepository = _serviceProvider.GetRequiredService<IDemandeGiftShopRepository>()); }
        }

        public IWorkflowDemandeRepository _workflowDemandeRepository;
        public IWorkflowDemandeRepository  WorkflowDemandeRepository
        {
            get { return _workflowDemandeRepository ?? (_workflowDemandeRepository = _serviceProvider.GetRequiredService<IWorkflowDemandeRepository>()); }
        }

        public IDeviceRepository _deviceRepository;
        public IDeviceRepository DeviceRepository
        {
            get { return _deviceRepository ?? (_deviceRepository = _serviceProvider.GetRequiredService<IDeviceRepository>()); }
        }

        public IIconRepository _iconRepository;
        public IIconRepository IconRepository
        {
            get { return _iconRepository ?? (_iconRepository = _serviceProvider.GetRequiredService<IIconRepository>()); }
        }

        public IBadgeRepository _badgeRepository;
        public IBadgeRepository IBadgeRepository
        {
            get { return _badgeRepository ?? (_badgeRepository = _serviceProvider.GetRequiredService<IBadgeRepository>()); }
        }


        /// <summary>
        /// Initializes a new instance of the <see cref="UserUnitOfWork"/> class.
        /// </summary>
        /// <param name="context">The context.</param>
        /// <param name="serviceProvider">The service provider.</param>
        public SynapseUnitOfWork(ISynapseContext context, IServiceProvider serviceProvider)
            : base(context)
        {
            _serviceProvider = serviceProvider;
        }
    }
}
