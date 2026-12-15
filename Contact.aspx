<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="HancevilleParksRec.Contact" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="description" content="Contact Hanceville Parks &amp; Recreation." />
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="container">
            <h1>Contact Us</h1>
            <p class="lead">Questions about a program, a rental, or an event? Send us a note and we'll get back to you.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="row g-5">
                <div class="col-lg-7">

                    <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success" role="status">
                        <strong>Thanks &mdash; your message is on its way.</strong> We'll follow up at the email you provided.
                    </asp:Panel>

                    <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="alert alert-danger" role="alert">
                        <strong>We couldn't send your message.</strong> Please try again, or call us at <asp:HyperLink ID="lnkErrorPhone" runat="server" />.
                    </asp:Panel>

                    <asp:Panel ID="pnlForm" runat="server">
                        <h2>Send a message</h2>

                        <asp:ValidationSummary ID="vsContact" runat="server" CssClass="alert alert-warning" HeaderText="Please fix the following:" DisplayMode="BulletList" />

                        <div class="mb-3">
                            <label class="form-label" for="<%= txtName.ClientID %>">Your name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="100" autocomplete="name" />
                            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Please enter your name." Display="Dynamic" CssClass="text-danger small" />
                        </div>

                        <div class="mb-3">
                            <label class="form-label" for="<%= txtEmail.ClientID %>">Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" MaxLength="200" autocomplete="email" />
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Please enter your email." Display="Dynamic" CssClass="text-danger small" />
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="That email address doesn't look right." Display="Dynamic" CssClass="text-danger small"
                                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" />
                        </div>

                        <div class="mb-3">
                            <label class="form-label" for="<%= txtPhone.ClientID %>">Phone <span class="text-secondary fw-normal">(optional)</span></label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" TextMode="Phone" MaxLength="30" autocomplete="tel" />
                        </div>

                        <div class="mb-3">
                            <label class="form-label" for="<%= ddlTopic.ClientID %>">What's this about?</label>
                            <asp:DropDownList ID="ddlTopic" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Youth sports registration" Value="Registration" />
                                <asp:ListItem Text="Adult softball" Value="Adult Softball" />
                                <asp:ListItem Text="Facility rental" Value="Facility Rental" />
                                <asp:ListItem Text="Pool or season passes" Value="Pool" />
                                <asp:ListItem Text="Special events or vending" Value="Special Events" />
                                <asp:ListItem Text="Coaching or volunteering" Value="Coaching" />
                                <asp:ListItem Text="Something else" Value="Other" />
                            </asp:DropDownList>
                        </div>

                        <div class="mb-3">
                            <label class="form-label" for="<%= txtMessage.ClientID %>">Message</label>
                            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="6" MaxLength="3000" />
                            <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtMessage" ErrorMessage="Please enter a message." Display="Dynamic" CssClass="text-danger small" />
                        </div>

                        <%-- Honeypot: hidden from people, filled by bots. Server ignores submissions where this has a value. --%>
                        <div class="d-none" aria-hidden="true">
                            <label for="<%= txtWebsite.ClientID %>">Website</label>
                            <asp:TextBox ID="txtWebsite" runat="server" TabIndex="-1" autocomplete="off" />
                        </div>

                        <asp:Button ID="btnSend" runat="server" Text="Send message" CssClass="btn btn-navy" OnClick="btnSend_Click" />
                    </asp:Panel>
                </div>

                <aside class="col-lg-5">
                    <div class="hpr-card">
                        <h3>Hanceville Parks &amp; Recreation</h3>
                        <address class="mb-3" style="line-height:1.75">
                            <asp:Literal ID="litAddress1" runat="server" /><br />
                            <asp:Literal ID="litAddress2" runat="server" /><br />
                            <asp:HyperLink ID="lnkPhone" runat="server" />
                        </address>
                        <p class="mb-0">Parks Director: <asp:Literal ID="litDirector" runat="server" /><br />
                        <asp:HyperLink ID="lnkDirectorEmail" runat="server" /></p>
                    </div>
                    <div class="hpr-card mt-4">
                        <h3>Facility rental questions</h3>
                        <p class="mb-0">Civic Center and pavilion rentals are handled at City Hall. Call the number above or <a href="<%= ResolveUrl("~/FacilityRentals.aspx") %>">book online</a>.</p>
                    </div>
                    <div class="hpr-card mt-4">
                        <h3>Follow along</h3>
                        <p class="mb-0">Rainouts, schedule changes, and event news go out on <asp:HyperLink ID="lnkFacebook" runat="server" Target="_blank" rel="noopener">Facebook</asp:HyperLink> first.</p>
                    </div>
                </aside>
            </div>
        </div>
    </section>

</asp:Content>
