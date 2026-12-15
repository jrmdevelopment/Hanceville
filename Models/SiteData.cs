using System.Collections.Generic;

namespace HancevilleParksRec.Models
{
    /// <summary>
    /// Static content used to bind Repeaters across the site.
    /// Swap these methods for database or Jarvis API calls when the
    /// department is ready; the pages won't need to change.
    /// </summary>
    public static class SiteData
    {
        public static List<Park> GetParks()
        {
            return new List<Park>
            {
                new Park
                {
                    Name = "Veterans Memorial Park",
                    Address = "503 Park St",
                    Features = "Walking trail, pond, fishing, memorial",
                    Description =
                        "Veterans Memorial Park offers a welcoming setting for both recreation and remembrance in the Hanceville community. " +
                        "Visitors can enjoy a peaceful walking trail, relax near the scenic pond, or spend time with family and friends in the park's open green spaces. " +
                        "Benches and shaded areas throughout the park provide comfortable places to sit, unwind, and take in the surroundings. " +
                        "At the center of the park, memorial features honor the service and sacrifice of the men and women who have served our nation, " +
                        "creating a meaningful place for reflection and community gatherings."
                },
                new Park
                {
                    Name = "C. W. Day Park",
                    Address = "100 Michelle St NW",
                    Features = "Ball fields, playground, community pool, pavilions, walking trail",
                    Description =
                        "Located in the heart of the community, C.W. Day Park provides a welcoming space for sports, recreation, and time with family. " +
                        "The park includes ball fields that host practices and games throughout the season, giving young athletes a place to compete and grow. " +
                        "A walking trail winds through the area, offering a convenient path for exercise or a relaxed stroll. " +
                        "Families can also enjoy the playground and the community pool, while open areas throughout the park provide space for gatherings and everyday outdoor activities."
                },
                new Park
                {
                    Name = "Donald Hamby Memorial Park",
                    Address = "204 Main Hanceville St SE",
                    Features = "Neighborhood green space along Highway 31",
                    Description =
                        "Donald Hamby Memorial Park is a small neighborhood green space located along Highway 31, offering an inviting place for families and visitors to relax and enjoy the outdoors. " +
                        "The park provides open areas for light recreation, quick stops, and everyday play, making it a convenient option for nearby residents and those passing through. " +
                        "Though modest in size, it remains an important part of the Hanceville community and a valued spot to gather and unwind."
                },
                new Park
                {
                    Name = "Tucker Park",
                    Address = "119 Collins Ave",
                    Features = "Developing natural space, future walking trails",
                    Description =
                        "Tucker Park is a growing green space in the Hanceville community, located off Highway 31 near the fire station. " +
                        "The area was generously donated to the City and is being developed as a natural space with walking trails and outdoor areas that will connect with existing parks and pathways. " +
                        "While it currently offers open areas for casual use and community activities, future enhancements are planned to make it an inviting destination for nature walks, outdoor learning, and neighborhood events."
                }
            };
        }

        public static List<Facility> GetFacilities()
        {
            return new List<Facility>
            {
                new Facility
                {
                    Name = "Civic Center \u2014 Main Auditorium",
                    Location = "905 Commercial St SE",
                    RentalTerms = "Full building, daily rental (6 a.m. to midnight, cleanup by 5 a.m.)",
                    HasDeposit = true,
                    DepositNote = "Refundable deposit required. Private and public/commercial rates available."
                },
                new Facility
                {
                    Name = "Civic Center \u2014 Room 1 & Kitchen",
                    Location = "905 Commercial St SE",
                    RentalTerms = "Daily rental",
                    HasDeposit = false,
                    DepositNote = ""
                },
                new Facility
                {
                    Name = "Civic Center \u2014 Room 1, 2 & Kitchen",
                    Location = "905 Commercial St SE",
                    RentalTerms = "Daily rental",
                    HasDeposit = false,
                    DepositNote = ""
                },
                new Facility
                {
                    Name = "Coleman Savings Bank Pavilion",
                    Location = "C.W. Day Park",
                    RentalTerms = "Daily rental, March through October",
                    HasDeposit = true,
                    DepositNote = "Refundable deposit required."
                },
                new Facility
                {
                    Name = "Park Pavilions",
                    Location = "C.W. Day Park",
                    RentalTerms = "Daily rental, March through October",
                    HasDeposit = false,
                    DepositNote = "Blue Bell, Lions Club, Traditions, and Simpson pavilions."
                },
                new Facility
                {
                    Name = "Hanceville Community Pool",
                    Location = "C.W. Day Park",
                    RentalTerms = "Party rentals during pool season",
                    HasDeposit = false,
                    DepositNote = ""
                }
            };
        }

        public static List<SportProgram> GetPrograms()
        {
            return new List<SportProgram>
            {
                new SportProgram
                {
                    Name = "Youth Baseball",
                    Page = "~/Baseball.aspx",
                    Season = "Spring",
                    Summary = "Coach pitch through the older age groups. Registration opens each January.",
                    IsRegistrationOpen = false
                },
                new SportProgram
                {
                    Name = "Youth Softball",
                    Page = "~/Softball.aspx",
                    Season = "Spring",
                    Summary = "Girls' softball divisions by age group. Registration opens each January.",
                    IsRegistrationOpen = false
                },
                new SportProgram
                {
                    Name = "T-Ball",
                    Page = "~/TBall.aspx",
                    Season = "Spring",
                    Summary = "Our youngest players get started here. Played in-house at C.W. Day Park.",
                    IsRegistrationOpen = false
                },
                new SportProgram
                {
                    Name = "Adult Co-Ed Softball",
                    Page = "~/AdultSoftball.aspx",
                    Season = "Summer",
                    Summary = "Summer team league. Bring your roster and a team fee to get on the schedule.",
                    IsRegistrationOpen = false
                }
            };
        }
    }
}
