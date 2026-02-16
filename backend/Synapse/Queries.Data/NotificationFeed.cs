using System;

namespace Queries.Data
{
    public class NotificationFeed
    {
        public Guid Id { get; set; }

        public string Type { get; set; }
        public string Description  { get; set; }
        public bool Seen { get; set; }
        public DateTimeOffset Date { get; set; }
    }
}
