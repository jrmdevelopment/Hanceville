<%@ Page Title="Adult Co-Ed Softball" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdultSoftball.aspx.cs" Inherits="HancevilleParksRec.AdultSoftball" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="container">
            <h1>Adult Co-Ed Softball</h1>
            <p class="lead">A summer league for teams. Bring your roster, pay the team fee, and get on the schedule.</p>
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
                    <p class="measure">Hanceville's adult co-ed softball league plays through the summer at C.W. Day Park, typically kicking off in mid-June and wrapping up in August. This is a team-registration league: a team manager registers the team, submits the roster, and pays the team fee.</p>
                    <p class="measure">The league is in-house, so all games are played in Hanceville. Coaches and team managers can post scores online after each game so standings stay current.</p>
                    <h2 class="mt-4">Divisions</h2>
                    <ul class="detail-list">
                        <li><strong>Co-Ed Open Division</strong><span>Ages 18+</span><span class="detail-note">Mixed rosters. One division; schedule built by the department.</span></li>
                    </ul>
                    <p class="mt-3 mb-0 text-secondary" style="font-size:0.95rem">Roster limits, fees, and league rules are confirmed each season before registration opens.</p>
                </div>
                <aside class="col-lg-5">
                    <div class="hpr-card">
                        <h3>How to register</h3>
                        <p class="mb-3">Team registration opens in late spring. The team manager registers the team, uploads the roster, and pays the team fee online. Individual players do not register separately.</p>
                        <p class="mb-3">You'll need a Jarvis account with your child added as a participant. Have a birth certificate and current medical information ready &mdash; both are required to complete registration.</p>
                        <asp:HyperLink ID="lnkRegisterBottom" runat="server" CssClass="btn btn-navy" Target="_blank" rel="noopener">Go to registration</asp:HyperLink>
                    </div>

                    <div class="hpr-card mt-4">
                        <h3>Good to know</h3>
                        <ul class="mb-0 ps-3">
                            <li>One team fee covers the whole roster.</li>
                            <li>Team managers can post scores and message their team through their Jarvis account.</li>
                            <li>Rainouts and schedule changes are sent by text and email to those who opt in.</li>
                            <li>Concessions are open at the field on game nights.</li>
                        </ul>
                    </div>
                </aside>
            </div>
        </div>
    </section>

</asp:Content>
