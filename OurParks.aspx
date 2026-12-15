<%@ Page Title="Our Parks" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="OurParks.aspx.cs" Inherits="HancevilleParksRec.OurParks" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="description" content="Hanceville's four city parks: Veterans Memorial Park, C.W. Day Park, Donald Hamby Memorial Park, and Tucker Park." />
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="container">
            <h1>Our Parks</h1>
            <p class="lead">Four city parks, each with its own character. All are open to the public.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="row g-5">
                <asp:Repeater ID="rptParks" runat="server">
                    <ItemTemplate>
                        <article class="col-md-6 park">
                            <h3><%# Eval("Name") %></h3>
                            <address><%# Eval("Address") %></address>
                            <p class="features"><%# Eval("Features") %></p>
                            <p><%# Eval("Description") %></p>
                        </article>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <section class="section section-tint">
        <div class="container">
            <div class="callout row align-items-center g-4">
                <div class="col-lg-8">
                    <h2>Rent a pavilion</h2>
                    <p>Pavilions at C.W. Day Park are available to reserve online March through October. Pick a date, pay online, and it's yours for the day.</p>
                </div>
                <div class="col-lg-4 text-lg-end">
                    <a class="btn btn-cream" href="<%= ResolveUrl("~/FacilityRentals.aspx") %>">See rental options</a>
                </div>
            </div>
        </div>
    </section>

</asp:Content>
