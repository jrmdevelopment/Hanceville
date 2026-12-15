<%@ Page Title="T-Ball" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TBall.aspx.cs" Inherits="HancevilleParksRec.TBall" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="container">
            <h1>T-Ball</h1>
            <p class="lead">Where Hanceville kids get their start. T-ball is played in-house at C.W. Day Park each spring.</p>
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
                    <p class="measure">T-ball is our introductory program for the youngest players. Kids hit off a tee, learn the basics of fielding and running the bases, and most importantly have fun. All t-ball games are played in-house at C.W. Day Park, so there's no travel to other towns.</p>
                    <p class="measure">Teams are small and coaches focus on encouragement and fundamentals. Every player receives a jersey and cap.</p>
                    <h2 class="mt-4">Divisions</h2>
                    <ul class="detail-list">
                        <li><strong>4U T-Ball</strong><span>Ages 3&ndash;4</span><span class="detail-note">Hitting off a tee, learning to run the bases.</span></li>
                        <li><strong>6U T-Ball</strong><span>Ages 5&ndash;6</span><span class="detail-note">Introduces basic fielding and team play.</span></li>
                    </ul>
                    <p class="mt-3 mb-0 text-secondary" style="font-size:0.95rem">Age groups are confirmed each season. Contact the Parks Director with eligibility questions.</p>
                </div>
                <aside class="col-lg-5">
                    <div class="hpr-card">
                        <h3>How to register</h3>
                        <p class="mb-3">T-ball registration opens January 1 alongside baseball and softball, and closes in late February.</p>
                        <p class="mb-3">You'll need a Jarvis account with your child added as a participant. Have a birth certificate and current medical information ready &mdash; both are required to complete registration.</p>
                        <asp:HyperLink ID="lnkRegisterBottom" runat="server" CssClass="btn btn-navy" Target="_blank" rel="noopener">Go to registration</asp:HyperLink>
                    </div>

                    <div class="hpr-card mt-4">
                        <h3>Good to know</h3>
                        <ul class="mb-0 ps-3">
                            <li>All games are at C.W. Day Park &mdash; no travel.</li>
                            <li>Jersey and cap are included in the registration fee.</li>
                            <li>Parents are welcome and encouraged to help on the field.</li>
                            <li>Scholarships are available thanks to community donations. Ask the Parks Director.</li>
                        </ul>
                    </div>
                </aside>
            </div>
        </div>
    </section>

</asp:Content>
