<%@ Page Title="Calendar" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Calendar.aspx.cs" Inherits="HancevilleParksRec.CalendarPage" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="description" content="Games, practices, classes, facility reservations and registration deadlines for Hanceville Parks &amp; Recreation." />
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="container">
            <h1>Calendar</h1>
            <p class="lead">Games, practices, classes and registration deadlines. Pick a day to see what&rsquo;s happening.</p>
        </div>
    </section>

    <asp:PlaceHolder ID="LoadError" runat="server" Visible="false">
        <div class="container">
            <p class="text-secondary pt-4 mb-0">The calendar can&rsquo;t be loaded right now. Please try again later or call <asp:HyperLink ID="lnkErrorPhone" runat="server" />.</p>
        </div>
    </asp:PlaceHolder>

    <%-- Rows from Jarvis, written as JSON and drawn by Scripts/site.js. --%>
    <script type="application/json" id="calendar-data"><%= EventsJson %></script>
    <div class="container" data-render="calendar" data-source="calendar-data"></div>

</asp:Content>
