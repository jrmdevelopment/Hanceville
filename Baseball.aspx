<%@ Page Title="Youth Baseball" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Baseball.aspx.cs" Inherits="HancevilleParksRec.Baseball" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="container">
            <h1>Youth Baseball</h1>
            <p class="lead">Spring baseball for Hanceville kids, played at C.W. Day Park. Registration opens in January and the season runs March through May.</p>
            <div class="hero-actions">
                <asp:HyperLink ID="lnkRegister" runat="server" CssClass="btn btn-cream" Target="_blank" rel="noopener">Register online</asp:HyperLink>
                <a class="btn btn-outline-cream" href="<%= ResolveUrl("~/SchedulesStandings.aspx") %>">Schedules &amp; standings</a>
            </div>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="row g-5">
                <div class="col-lg-7">
                    <p class="measure">Hanceville youth baseball welcomes players from coach pitch through the older age groups. Teams practice at C.W. Day Park starting in March and play a spring schedule against surrounding communities in Cullman County. Practices are typically scheduled once a week before the season starts, with games running through May.</p>
                    <p class="measure">Every player gets a jersey and cap as part of registration. Coaches are volunteers from the community who have completed a background check, and we're always looking for more - you can indicate interest when you register your child.</p>
                    <h2 class="mt-4">Divisions</h2>
                    <ul class="detail-list">
                        <li><strong>8U Coach Pitch</strong><span>Ages 7&ndash;8 as of April 30</span><span class="detail-note">Coaches pitch to their own team. Eligible 6-year-olds may play up.</span></li>
                        <li><strong>10U</strong><span>Ages 9&ndash;10 as of April 30</span><span class="detail-note">Kid pitch begins. Travel to neighboring towns for games.</span></li>
                        <li><strong>12U</strong><span>Ages 11&ndash;12 as of April 30</span><span class="detail-note">Full rules with pitching and stealing.</span></li>
                    </ul>
                    <p class="mt-3 mb-0 text-secondary" style="font-size:0.95rem">Age cutoffs and divisions are confirmed each season. Contact the Parks Director with eligibility questions.</p>
                </div>
                <aside class="col-lg-5">
                    <div class="hpr-card">
                        <h3>How to register</h3>
                        <p class="mb-3">Registration for spring baseball opens January 1 and closes in late February. A late fee applies after the regular registration deadline.</p>
                        <p class="mb-3">You'll need a Jarvis account with your child added as a participant. Have a birth certificate and current medical information ready &mdash; both are required to complete registration.</p>
                        <asp:HyperLink ID="lnkRegisterBottom" runat="server" CssClass="btn btn-navy" Target="_blank" rel="noopener">Go to registration</asp:HyperLink>
                    </div>

                    <div class="hpr-card mt-4">
                        <h3>Good to know</h3>
                        <ul class="mb-0 ps-3">
                            <li>Jersey and cap are included in the registration fee.</li>
                            <li>Players may request a jersey number (three choices) and note a preferred teammate.</li>
                            <li>Rainouts and schedule changes are sent by text and email to families who opt in.</li>
                            <li>Scholarships are available thanks to community donations. Ask the Parks Director.</li>
                        </ul>
                    </div>
                </aside>
            </div>
        </div>
    </section>

</asp:Content>
