<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="HancevilleParksRec.Default" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="description" content="Hanceville Parks &amp; Recreation &mdash; youth baseball, softball, and t-ball, four city parks, a community pool, and facility rentals in Hanceville, Alabama." />
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="container">
            <h1>Welcome to Hanceville Parks &amp; Recreation</h1>
            <%-- Filled from the Jarvis "Home Page" content area; the text below shows if none is set. --%>
            <div id="homeContent" runat="server" class="lead">
                <%--<p>Discover everything Hanceville Parks and Recreation has to offer! With four beautiful parks to enjoy&mdash;including C.W. Day Park featuring ball fields, playgrounds, and a refreshing community pool&mdash;there's something for everyone. Visit Veterans Memorial Park to take advantage of the scenic walking trail and enjoy a relaxing day of fishing. Whether you're looking to stay active, unwind in nature, or spend quality time with family and friends, Hanceville's parks provide the perfect place to play, explore, and make lasting memories.</p>--%>
            </div>
            <div class="hero-actions">
                <asp:HyperLink ID="lnkHeroRegister" runat="server" CssClass="btn btn-cream" Target="_blank" rel="noopener">Register for a program</asp:HyperLink>
                <a class="btn btn-outline-cream" href="<%= ResolveUrl("~/FacilityRentals.aspx") %>">Rent a facility</a>
            </div>
        </div>
    </section>

    <section class="section" id="programs">
        <div class="container">
            <div class="section-intro measure">
                <h2>Our Programs and Information</h2>
                <p>Hanceville offers youth baseball, softball, and t-ball each spring, plus an adult co-ed softball league in the summer. Registration, schedules, and standings all live in one place.</p>
            </div>

            <div class="row g-4">
                <asp:Repeater ID="rptPrograms" runat="server">
                    <ItemTemplate>
                        <div class="col-md-6 col-lg-4">
                            <a class="hpr-card" href='<%# ResolveUrl(Eval("Page").ToString()) %>'>
                                <h3><%# Eval("Name") %></h3>
                                <p><%# Eval("Summary") %></p>
                            </a>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <div class="col-md-6 col-lg-4">
                    <a class="hpr-card is-live" href="<%= ResolveUrl("~/FacilityRentals.aspx") %>">
                        <span class="live-tag">Now available online</span>
                        <h3>Facility Rentals</h3>
                        <p>Reserve the Civic Center, a park pavilion, or the pool and pay online.</p>
                    </a>
                </div>
                <div class="col-md-6 col-lg-4">
                    <a class="hpr-card" href="<%= ResolveUrl("~/SchedulesStandings.aspx") %>">
                        <h3>Schedules &amp; Standings</h3>
                        <p>Game times, locations, and up-to-date standings for every league.</p>
                    </a>
                </div>
            </div>
        </div>
    </section>

    <section class="section section-tint">
        <div class="container">
            <div class="callout row align-items-center g-4">
                <div class="col-lg-8">
                    <h2>Facility rentals are now online</h2>
                    <p>Residents can create an account, view facility availability, reserve a space, and pay rental fees online. The Civic Center, park pavilions, and the community pool are all available to book.</p>
                </div>
                <div class="col-lg-4 text-lg-end">
                    <asp:HyperLink ID="lnkRentOnline" runat="server" CssClass="btn btn-cream" Target="_blank" rel="noopener">Reserve a facility</asp:HyperLink>
                </div>
            </div>
        </div>
    </section>

    <section class="section" id="follow">
        <div class="container">
            <div class="row g-5">
                <div class="col-lg-7">
                    <h2>Follow Us</h2>
                    <p>The quickest way to hear about rainouts, schedule changes, and events.</p>
                    <div class="fb-wrap">
                        <asp:Literal ID="litFacebookEmbed" runat="server" />
                        <p class="fb-fallback">Can't see the feed? <asp:HyperLink ID="lnkFacebook" runat="server" Target="_blank" rel="noopener">Open our Facebook page</asp:HyperLink>.</p>
                    </div>
                </div>
                <div class="col-lg-5">
                    <h2>Contact</h2>
                    <address class="mb-3" style="line-height:1.75">
                        <strong>Hanceville Parks &amp; Recreation</strong><br />
                        <asp:Literal ID="litAddress1" runat="server" /><br />
                        <asp:Literal ID="litAddress2" runat="server" /><br />
                        <asp:HyperLink ID="lnkPhone" runat="server" />
                    </address>
                    <p>Parks Director: <asp:Literal ID="litDirector" runat="server" /><br />
                    <asp:HyperLink ID="lnkDirectorEmail" runat="server" /></p>
                    <a class="btn btn-navy" href="<%= ResolveUrl("~/Contact.aspx") %>">Send us a message</a>
                </div>
            </div>
        </div>
    </section>

</asp:Content>
