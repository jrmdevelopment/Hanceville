<%@ Page Title="Schedules &amp; Standings" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SchedulesStandings.aspx.cs" Inherits="HancevilleParksRec.SchedulesStandings" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="description" content="Game schedules, locations, and league standings for Hanceville Parks &amp; Recreation leagues." />
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="container">
            <h1>Schedules &amp; Standings</h1>
            <p class="lead">Game times, locations, and up-to-date standings for every Hanceville league. Schedules are posted here once teams are formed each season.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <asp:Panel ID="pnlOffSeason" runat="server" CssClass="measure">
                <h2>No games scheduled right now</h2>
                <p>Our next league season is spring <asp:Literal ID="litNextSeason" runat="server" />. Schedules and standings will appear here once registration closes and teams are set, typically in March.</p>
                <p>In the meantime, sign up for text and email alerts through your Jarvis account so you hear about registration, practice times, and rainouts as soon as they're posted.</p>
                <asp:HyperLink ID="lnkAccount" runat="server" CssClass="btn btn-navy" Target="_blank" rel="noopener">Go to your account</asp:HyperLink>
            </asp:Panel>

            <asp:Panel ID="pnlInSeason" runat="server" Visible="false">
                <%--
                    In season, this panel holds the Jarvis schedules & standings embed.
                    Susan will supply the exact embed snippet or iframe URL for the org.
                    Placeholder container below keeps the layout ready.
                --%>
                <div class="row g-4">
                    <div class="col-12">
                        <asp:Literal ID="litScheduleEmbed" runat="server" />
                    </div>
                </div>
            </asp:Panel>
        </div>
    </section>

</asp:Content>
