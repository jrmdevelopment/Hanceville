<%@ Page Title="Special Events" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SpecialEvents.aspx.cs" Inherits="HancevilleParksRec.SpecialEvents" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="description" content="Community events from Hanceville Parks &amp; Recreation, including the Christmas Market, Kids Fish-O-Rama, and Senior Fishing Day." />
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="container">
            <h1>Special Events</h1>
            <p class="lead">Community events hosted by Hanceville Parks &amp; Recreation throughout the year. Vendor applications for the Christmas Market are open now.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="callout row align-items-center g-4">
                <div class="col-lg-8">
                    <h2>Hanceville Christmas Market</h2>
                    <p>Three weekends in December in downtown Hanceville. Free to attend. Vendor booths are limited and reviewed by Parks &amp; Recreation to keep a good mix of goods and food. Apply online and we'll be in touch once your booth is approved &mdash; payment is only requested after approval.</p>
                </div>
                <div class="col-lg-4 text-lg-end">
                    <asp:HyperLink ID="lnkVendorApply" runat="server" CssClass="btn btn-cream" Target="_blank" rel="noopener">Apply as a vendor</asp:HyperLink>
                </div>
            </div>

            <div class="row g-4 mt-5">
                <div class="col-md-6">
                    <div class="hpr-card">
                        <h3>Kids Fish-O-Rama</h3>
                        <p class="mb-2">Every May at Veterans Memorial Park. Registration opens at 7:30 a.m. the morning of the event. Bring a pole, bring the kids, and see who lands the biggest catch.</p>
                        <p class="mb-0 text-secondary" style="font-size:0.95rem">Held the Saturday before Memorial Day weekend.</p>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="hpr-card">
                        <h3>Senior Fishing Day</h3>
                        <p class="mb-2">Our annual fishing day for Hanceville seniors, held the Friday before Kids Fish-O-Rama. Moves indoors to the Civic Center if the weather doesn't cooperate.</p>
                        <p class="mb-0 text-secondary" style="font-size:0.95rem">Organized with the Cullman County Commission on Aging.</p>
                    </div>
                </div>
            </div>

            <div class="mt-5 measure">
                <h2>Vendor information</h2>
                <p>Vendors at Parks &amp; Recreation events must hold a current City of Hanceville business license. Booth space, setup times, and what to bring are shared with approved vendors ahead of each event. Questions about vending? <a href="<%= ResolveUrl("~/Contact.aspx") %>">Contact the Parks Director</a>.</p>
            </div>
        </div>
    </section>

</asp:Content>
