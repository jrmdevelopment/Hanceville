<%@ Page Title="Community Pool" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Pool.aspx.cs" Inherits="HancevilleParksRec.Pool" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="description" content="Hanceville Community Pool at C.W. Day Park &mdash; daily admission, season passes, and pool party rentals." />
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="container">
            <h1>Community Pool</h1>
            <p class="lead">The Hanceville Community Pool at C.W. Day Park opens each Memorial Day weekend and runs through the summer. Daily admission, season passes, and party rentals are all available.</p>
            <div class="hero-actions">
                <asp:HyperLink ID="lnkSeasonPass" runat="server" CssClass="btn btn-cream" Target="_blank" rel="noopener">Buy a season pass</asp:HyperLink>
                <a class="btn btn-outline-cream" href="<%= ResolveUrl("~/FacilityRentals.aspx") %>">Book a pool party</a>
            </div>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="row g-5">
                <div class="col-lg-7">
                    <h2>Season passes</h2>
                    <p class="measure">A season pass gets you unlimited admission for the whole summer. Purchase online through your Jarvis account or at the pool front desk. Passes are issued per person and are valid from opening day through the last day of the season.</p>
                    <p class="measure">Active military and first responders receive a 20% discount on season passes, daily admission, and pool party rentals. Bring your ID to the pool or contact the Parks Director to apply the discount to an online purchase.</p>

                    <h2 class="mt-5">Daily admission</h2>
                    <p class="measure">Pay at the front desk when you arrive. Card and cash are accepted. Current rates are posted at the pool and available by calling the Parks Director.</p>

                    <h2 class="mt-5">Pool parties</h2>
                    <p class="measure">The pool can be reserved for private parties during the season. Book online through Facility Rentals &mdash; pick your date, pay the rental fee, and you're set. Concessions can be arranged for your party.</p>
                </div>
                <aside class="col-lg-5">
                    <div class="hpr-card">
                        <h3>Pool season <asp:Literal ID="litSeasonYear" runat="server" /></h3>
                        <ul class="detail-list mt-3">
                            <li><strong>Opens</strong><span>Memorial Day weekend</span></li>
                            <li><strong>Closes</strong><span>Mid-August</span></li>
                            <li><strong>Location</strong><span>C.W. Day Park, 100 Michelle St NW</span></li>
                        </ul>
                        <p class="mt-3 mb-0 text-secondary" style="font-size:0.95rem">Hours vary by day and may change for weather or private rentals. Check our Facebook page before you head out.</p>
                    </div>
                    <div class="hpr-card mt-4">
                        <h3>Lifeguard positions</h3>
                        <p class="mb-2">Hanceville Parks &amp; Recreation hires seasonal lifeguards each spring. Certification is required; training assistance may be available.</p>
                        <a href="https://www.cityofhanceville.net/o/coh/page/job-opportunities" target="_blank" rel="noopener">City job opportunities</a>
                    </div>
                </aside>
            </div>
        </div>
    </section>

</asp:Content>
