

using Domain;
using Domain.Entities;
using Microsoft.EntityFrameworkCore;
using Synapse.Application.Core;


namespace Infrastructure.Persistence
{
    /// <summary>
    /// Chronotachygraphes context interface
    /// </summary>
    public interface ISynapseContext : IContext
    {

        public DbSet<User> Users { get; set; }
        public DbSet<UserForgetPassword> UserForgetPasswords { get; set; }
        public DbSet<Recognition> Recognitions { get; set; }
        public DbSet<RecognitionType> RecognitionTypes { get; set; }
        public DbSet<Domain.Entities.File> Files { get; set; }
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
        public DbSet<GivebalePoint>  GivebalePoints { get; set; }
        public DbSet<Department>   Departments { get; set; }
        public DbSet<Function>    Functions { get; set; }
        public DbSet<Skill> Skills { get; set; }
        public DbSet<TaskObjectif> TaskObjectifs { get; set; }
        public DbSet<GiftShop> GiftShops { get; set; }
        public DbSet<DemandeGiftShop> DemandeGiftShops { get; set; }
        public DbSet<WorkflowDemande>  WorkflowDemandes { get; set; }
        public DbSet<StatusDemande>  StatusDemandes { get; set; }
        public DbSet<Device> Devices { get; set; }
        public DbSet<Badge> Badges { get; set; }
        public DbSet<Icone> Icones { get; set; }
      

    }
}
