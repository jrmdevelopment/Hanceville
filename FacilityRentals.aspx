<%@ Page Title="Facility Rentals" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FacilityRentals.aspx.cs" Inherits="HancevilleParksRec.FacilityRentals" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="description" content="Rent the Hanceville Civic Center, a park pavilion, or the community pool online through Jarvis." />
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="container">
            <h1>Facility Rentals</h1>
            <p class="lead">Hanceville Parks &amp; Recreation facility rentals are now available online through Jarvis. Residents can create an account, view facility availability, reserve a space, and pay rental fees online.</p>
            <div class="hero-actions">
                <asp:HyperLink ID="lnkReserve" runat="server" CssClass="btn btn-cream" Target="_blank" rel="noopener">Reserve a facility online</asp:HyperLink>
                <a class="btn btn-outline-cream" href="#policies">Rental policies</a>
            </div>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="row g-5">
                <div class="col-lg-7">
                    <h2>What's available</h2>
                    <p class="measure">The Hanceville Civic Center is available for private and public events, with the main auditorium, side rooms, and kitchen. Park pavilions at C.W. Day Park are available March through October, and the community pool can be reserved for parties during pool season.</p>

                    <asp:Repeater ID="rptFacilities" runat="server">
                        <HeaderTemplate><ul class="detail-list mt-4"></HeaderTemplate>
                        <ItemTemplate>
                            <li>
                                <strong><%# Eval("Name") %></strong>
                                <span><%# Eval("Location") %></span>
                                <span class="detail-note"><%# Eval("RentalTerms") %><%# (bool)Eval("HasDeposit") || !string.IsNullOrEmpty(Eval("DepositNote").ToString()) ? " &mdash; " + Eval("DepositNote") : "" %></span>
                            </li>
                        </ItemTemplate>
                        <FooterTemplate></ul></FooterTemplate>
                    </asp:Repeater>

                    <h2 class="mt-5">Civic Center rates</h2>
                    <p class="measure">The Main Auditorium rents by the day. Rates depend on whether the event is private or open to the public, and whether alcohol will be served.</p>
                    <div class="table-responsive">
                        <table class="table rate-table align-middle">
                            <thead>
                                <tr>
                                    <th scope="col">Main Auditorium</th>
                                    <th scope="col">Private</th>
                                    <th scope="col">Public / Alcohol / Commercial</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr><th scope="row">Rent (6 a.m. &ndash; 5 a.m.)</th><td>$450</td><td>$600</td></tr>
                                <tr><th scope="row">Refundable deposit</th><td>$500</td><td>$1,200</td></tr>
                                <tr><th scope="row">Table &amp; chair setup / takedown</th><td colspan="2">$100</td></tr>
                                <tr><th scope="row">Half-day add-on (Friday before a Saturday rental)</th><td colspan="2">$200</td></tr>
                                <tr><th scope="row">Each additional full day</th><td colspan="2">Full price</td></tr>
                            </tbody>
                        </table>
                    </div>
                    <p class="text-secondary" style="font-size:0.95rem">Pavilion and pool rates are shown when you select a facility during online booking. Questions? Call City Hall at <asp:HyperLink ID="lnkPhone" runat="server" />.</p>
                </div>

                <aside class="col-lg-5">
                    <div class="hpr-card">
                        <h3>How online booking works</h3>
                        <ol class="ps-3 mb-3">
                            <li class="mb-2">Create a Jarvis account (or sign in).</li>
                            <li class="mb-2">Pick a facility and check the calendar for open dates.</li>
                            <li class="mb-2">Answer a few questions about your event, including whether alcohol will be present.</li>
                            <li class="mb-2">Pay the rental fee and any deposit by card.</li>
                            <li>Civic Center requests are reviewed by City Hall before they're confirmed.</li>
                        </ol>
                        <asp:HyperLink ID="lnkReserveSide" runat="server" CssClass="btn btn-navy" Target="_blank" rel="noopener">Start a reservation</asp:HyperLink>
                    </div>
                    <div class="hpr-card mt-4">
                        <h3>Prefer to book in person?</h3>
                        <p class="mb-0">Stop by City Hall at <asp:Literal ID="litAddress1" runat="server" />, <asp:Literal ID="litAddress2" runat="server" />. Staff can set up your account and take payment at the counter.</p>
                    </div>
                </aside>
            </div>
        </div>
    </section>

    <section class="section section-tint" id="policies">
        <div class="container">
            <h2>Rental Policies and Procedures</h2>
            <p class="measure">These policies apply to all facility rentals. Civic Center rentals have additional cleaning and closing requirements, which are provided with your rental agreement.</p>

            <div class="row g-4 mt-2">
                <div class="col-md-6">
                    <h3>Reservations</h3>
                    <p>Reservations will not be confirmed until a reservation application is complete and deposits are paid in full. Rental fees are due 30 days before the event. Failure to pay may result in the forfeiture of the deposit.</p>

                    <h3>Cancellations</h3>
                    <ul class="ps-3">
                        <li><strong>31 days or more prior to the event:</strong> $25 change fee; the remaining deposit, fees, and add-ons will be refunded.</li>
                        <li><strong>30 days prior to the event:</strong> Forfeit half of the deposit; the remaining fees and add-ons will be refunded.</li>
                        <li><strong>7 days or fewer prior to the event:</strong> Forfeit all rental fees and add-ons; any remaining deposit will be refunded.</li>
                    </ul>
                    <p>Deposits are refundable if the facility is left clean and undamaged and all conditions of the reservation application have been met. The renter will be billed for damages, losses, and unsatisfactory cleanup fees exceeding the deposit.</p>

                    <h3>Rental Types</h3>
                    <ul class="ps-3">
                        <li><strong>Commercial or Public:</strong> Applies to any event where money is charged for attendance or any type of business is solicited.</li>
                        <li><strong>Private:</strong> Applies to any event closed to the public with no alcohol.</li>
                    </ul>
                </div>
                <div class="col-md-6">
                    <h3>Alcohol Policy</h3>
                    <p>No alcohol may be sold &mdash; personal consumption only. You must be 21 or older to consume alcohol. No exceptions. <strong>Absolutely no liquor. Only beer and wine allowed.</strong></p>
                    <p>If alcohol is present, you are required to have City approved security present at the rate of $45 per hour, paid to the security officer on the night of the event. Events up to 400 attendees require one officer; events over 400 require an additional officer. Contact the Cullman County Sheriff's Office at <a href="tel:+12567340342">(256) 734-0342</a> to hire a deputy at least two weeks before the event.</p>

                    <h3>Noise</h3>
                    <p>Where officers are required, the officer will enforce the maximum allowed sound level. First violation is a verbal warning; second is ejection from the premises. Music must be turned down at 10 p.m. and off by midnight.</p>

                    <h3>Vendors</h3>
                    <p>All vendors, including caterers, decorators, and entertainers, must be licensed by the City of Hanceville. It is the renter's responsibility to verify licenses are current. For questions, contact the Licensing Department at <a href="tel:+12563529830">(256) 352-9830</a> ext. 122.</p>

                    <h3>Building Use</h3>
                    <ul class="ps-3 mb-0">
                        <li>No weapons, smoking, or pyrotechnics of any kind are allowed on the premises.</li>
                        <li>Do not park on the grass.</li>
                        <li>Do not leave trash in the parking lot or outdoor areas.</li>
                    </ul>
                </div>
            </div>
        </div>
    </section>

</asp:Content>
