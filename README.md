# Hanceville Parks & Recreation — Website

ASP.NET Web Forms (.NET Framework 4.8) site for the City of Hanceville Parks & Recreation Department.
Built on Bootstrap 5.3 with the city's navy/cream color scheme, structured to match the other Jarvis
customer sites (e.g. Greater Buford Athletic Association).

## Open in Visual Studio

1. Open `HancevilleParksRec.sln` in Visual Studio 2019 or 2022 (any edition).
2. Build (Ctrl+Shift+B). No NuGet packages are required — Bootstrap and fonts load from CDN.
3. Press F5 to run under IIS Express.

## Before go-live — edit these in `Web.config`

| Setting | What it controls |
|---|---|
| `JarvisRegisterUrl` | Every "Account / Register" and "Reserve" button. Confirm the `?org=` code with Susan. |
| `FacebookPageUrl` | The embed on the home page. Currently the city's page; swap for the Parks & Rec page when David confirms the URL. |
| `ContactToEmail` / `ContactFromEmail` | Where the Contact form delivers. |
| `<system.net><mailSettings>` | The city's SMTP relay. The Contact form will not send until this is filled in. |
| `ParksDirector*` and `Department*` | Name, email, phone, and address shown in the footer and Contact page. |

## Where things live

| Path | Purpose |
|---|---|
| `Site.Master` | Header, menu, footer. Menu highlighting is in `Site.Master.cs`. |
| `Content/site.css` | All brand styling. Palette tokens are at the top of the file. |
| `Models/SiteData.cs` | Park, facility, and program content bound to the pages. Replace with a database or Jarvis API call later — pages won't change. |
| `Default.aspx` | Home |
| `Baseball.aspx`, `Softball.aspx`, `TBall.aspx`, `AdultSoftball.aspx` | Program pages |
| `FacilityRentals.aspx` | Facilities, Civic Center rate table, rental policies |
| `OurParks.aspx` | Four city parks |
| `Pool.aspx` | Season passes, admission, pool parties |
| `SpecialEvents.aspx` | Christmas Market vendor callout, annual events |
| `Calendar.aspx` | Month calendar from Jarvis (`dbo.web_formastercalendar`), same logic as EllisRec2026; drawn by `Scripts/site.js` |
| `SchedulesStandings.aspx` | Off-season message now; Jarvis embed slot for in-season |
| `Contact.aspx` | Working contact form with honeypot and SMTP delivery |

## Content still to confirm with Hanceville

- Baseball / softball / t-ball age divisions and cutoff dates (placeholders based on David's description)
- Pavilion and pool rental rates (only Civic Center rates are on the site; the rest are in Jarvis)
- Pool hours and admission prices
- Christmas Market dates and venue
- Parks & Rec Facebook page URL (separate from the city's page)
- Jarvis org code
- Schedules & Standings embed snippet from Susan

## Images

The `Images/` folder is empty. Hanceville's current page uses photos of the pool, ball fields, and pavilions;
those can be dropped in here and referenced from the pages once the city provides them.
