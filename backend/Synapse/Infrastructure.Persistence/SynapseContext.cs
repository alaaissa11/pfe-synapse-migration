
using Domain;
using Domain.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using Synapse.Application.Core;
using Synapse.Application.Core.Security;


namespace Infrastructure.Persistence
{

    public class SynapseContext : DbContextBase, ISynapseContext
    {
        public DbSet<User> Users { get; set; }
        public DbSet<UserForgetPassword> UserForgetPasswords { get; set; }
        public DbSet<Recognition> Recognitions { get; set; }
        public DbSet<RecognitionType> RecognitionTypes { get; set; }
        public DbSet<File> Files { get; set; }
        public DbSet<RecognitionEvent> RecognitionEvents { get; set; }
        public DbSet<EventType> EventTypes { get; set; }
        public DbSet<Objectif> Objectfs { get; set; }
        public DbSet<WorkFlow> WorkFlows { get; set; }
        public DbSet<Statut> Stauts { get; set; }
        public DbSet<Task> Tasks { get; set; }
        public DbSet<CommentaireObjectif> CommentaireObjectifs { get; set; }
        public DbSet<UserAuth> UsersAuth { get; set; }
        public DbSet<Point> Points { get; set; }
        public DbSet<Notification> Notifications { get; set; }
        public DbSet<GiftedPoints> GiftedPoints { get; set; }
        public DbSet<CollectedPoints> CollectedPoints { get; set; }
        public DbSet<GivebalePoint> GivebalePoints { get; set; }
        public DbSet<Department>  Departments { get; set; }
        public DbSet<Function> Functions { get; set; }
        public DbSet<Skill> Skills { get; set; }
        public DbSet<TaskObjectif> TaskObjectifs { get; set; }
        public DbSet<GiftShop>  GiftShops { get; set; }
        public DbSet<DemandeGiftShop>   DemandeGiftShops { get; set; }
        public DbSet<WorkflowDemande>   WorkflowDemandes { get; set; }
        public DbSet<StatusDemande>   StatusDemandes { get; set; }
        public DbSet<Device>  Devices { get; set; }
        public DbSet<Badge> Badges { get; set; }
        public DbSet<Icone>  Icones { get; set; }

       

        /// <summary>
        /// Initializes a new instance of the <see cref="UserContext"/> class.
        /// </summary>
        /// <param name="options">The options.</param>
        /// <param name="loggerService">The logger service.</param>
        public SynapseContext(DbContextOptions options, ILogger<DbContextBase> loggerService, IUserService userService)
                : base(options, loggerService, userService)
        {
           // Database.EnsureCreated();
        }
      


        /// <summary>
        /// On model creating
        /// </remarks>
        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.ApplyConfigurationsFromAssembly(typeof(SynapseContext).Assembly);



        }

        /// <summary>
        /// Called before save changes.
        /// </summary>
        protected override void OnBeforeSaveChanges()
        {
            UseAuditable();
            UseSoftDelete();
            base.OnBeforeSaveChanges();
        }
    }



}
