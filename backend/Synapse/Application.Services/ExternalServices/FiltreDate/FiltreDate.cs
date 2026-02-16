using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.ExternalServices.FiltreDate
{
    public class FiltreDate
    {
        public DateTimeOffset startDate { get; set; }
        public DateTimeOffset endDate { get; set; }
        public void getDateFiltre(string year, string quarter)
        {

            //if not date found
            if (year == null)
            {
                this.startDate= new DateTimeOffset(DateTime.UtcNow.Year, 1, 1, 0, 0, 0, new TimeSpan(1, 0, 0));
                this.endDate = new DateTimeOffset(DateTime.UtcNow.Year + 1, 1, 1, 0, 0, 0, new TimeSpan(1, 0, 0));
                return;
            }
            if (year != null && quarter == null)
            {
                this.startDate = new DateTimeOffset(int.Parse(year), 1, 1, 0, 0, 0, new TimeSpan(1, 0, 0));
               this.endDate = new DateTimeOffset(int.Parse(year) + 1, 1, 1, 0, 0, 0, new TimeSpan(1, 0, 0));
                return;
            }
            var monthStart = 0;
            var monthEnd = 0;
            var yearStart = 0;
            var yearEnd = 0;

            if (quarter == "q1")
            {
                monthStart = 1;
                monthEnd = 4;
                yearStart = int.Parse(year);
                yearEnd = int.Parse(year);
            }
            if (quarter == "q2")
            {
                monthStart = 4;
                monthEnd = 7;
                yearStart = int.Parse(year);
                yearEnd = int.Parse(year);
            }
            if (quarter == "q3")
            {
                monthStart = 7;
                monthEnd = 10;
                yearStart = int.Parse(year);
                yearEnd = int.Parse(year);
            }
            if (quarter == "q4")
            {
                monthStart = 10;
                monthEnd = 1;
                yearStart = int.Parse(year);
                yearEnd = int.Parse(year) + 1;
            }

            this.startDate = new DateTimeOffset(yearStart, monthStart, 1, 0, 0, 0, new TimeSpan(1, 0, 0));
            this.endDate = new DateTimeOffset(yearEnd, monthEnd, 1, 0, 0, 0, new TimeSpan(1, 0, 0));
            

        }
    }
}
