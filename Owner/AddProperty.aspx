<%@ Page Title="Add Property" Language="C#" MasterPageFile="~/Owner.Master" AutoEventWireup="true" CodeBehind="AddProperty.aspx.cs" Inherits="AVASTHANAM.Owner.AddProperty" %>
<asp:Content ID="C" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-head">
        <div>
            <h1>Add Property</h1>
            <p>List your accommodation on Avasthanam.</p>
        </div>
    </div>

    <%-- 7-Step Indicator Bar --%>
    <asp:Literal ID="litStepIndicator" runat="server" />

    <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

    <asp:MultiView ID="mvAddProperty" runat="server" ActiveViewIndex="0">
        <%-- Step 1: Basic Information --%>
        <asp:View ID="vwBasicInfo" runat="server">
            <div class="wizard-card">
                <h2>Basic Information</h2>

                <div class="form-group-wz">
                    <label class="form-label-wz">PROPERTY NAME *</label>
                    <asp:TextBox ID="txtPropName" runat="server" placeholder="e.g. Shree Residency" CssClass="form-ctrl" />
                    <asp:RequiredFieldValidator ID="rfvPropName" runat="server" ControlToValidate="txtPropName"
                        ErrorMessage="Property name is required." ForeColor="Red" Display="Dynamic" ValidationGroup="step1" />
                </div>

                <div class="form-group-wz">
                    <label class="form-label-wz">PROPERTY TYPE *</label>
                    <asp:DropDownList ID="ddlPropType" runat="server" CssClass="form-ctrl">
                        <asp:ListItem Text="Select type" Value="" />
                        <asp:ListItem Text="PG" Value="PG" />
                        <asp:ListItem Text="Hostel" Value="Hostel" />
                        <asp:ListItem Text="Co-Living" Value="Co-Living" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvPropType" runat="server" ControlToValidate="ddlPropType"
                        ErrorMessage="Property type is required." ForeColor="Red" Display="Dynamic" ValidationGroup="step1" />
                </div>

                <div class="form-group-wz">
                    <label class="form-label-wz">FULL ADDRESS *</label>
                    <asp:TextBox ID="txtFullAddress" runat="server" TextMode="MultiLine" Rows="3" placeholder="Street, Area, Landmark..." CssClass="form-ctrl" />
                    <asp:RequiredFieldValidator ID="rfvFullAddress" runat="server" ControlToValidate="txtFullAddress"
                        ErrorMessage="Full address is required." ForeColor="Red" Display="Dynamic" ValidationGroup="step1" />
                </div>

                <div class="form-group-wz">
                    <label class="form-label-wz">CITY *</label>
                    <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-ctrl">
                        <asp:ListItem Text="Select city" Value="" />
                        <asp:ListItem Text="Ahmedabad" Value="Ahmedabad" />
                        <asp:ListItem Text="Rajkot" Value="Rajkot" />
                        <asp:ListItem Text="Vadodara" Value="Vadodara" />
                        <asp:ListItem Text="Pune" Value="Pune" />
                        <asp:ListItem Text="Bengaluru" Value="Bengaluru" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="ddlCity"
                        ErrorMessage="City is required." ForeColor="Red" Display="Dynamic" ValidationGroup="step1" />
                </div>

                <div class="wizard-actions">
                    <span class="btn-wizard-back disabled">&#8592; Back</span>
                    <asp:Button ID="btnStep1Next" runat="server" Text="Continue &#8594;" CssClass="btn-wizard-next"
                        ValidationGroup="step1" OnClick="btnStep1Next_Click" />
                </div>
            </div>
        </asp:View>

        <%-- Step 2: Pricing --%>
        <asp:View ID="vwPricing" runat="server">
            <div class="wizard-card">
                <h2>Pricing</h2>

                <div class="form-group-wz">
                    <label class="form-label-wz">STARTING MONTHLY RENT (&#8377;) *</label>
                    <asp:TextBox ID="txtRentAmount" runat="server" placeholder="e.g. 8500" CssClass="form-ctrl" />
                    <asp:RequiredFieldValidator ID="rfvRentAmount" runat="server" ControlToValidate="txtRentAmount"
                        ErrorMessage="Starting rent is required." ForeColor="Red" Display="Dynamic" ValidationGroup="step2" />
                    <asp:RegularExpressionValidator ID="revRentAmount" runat="server" ControlToValidate="txtRentAmount"
                        ValidationExpression="^\d+(\.\d{1,2})?$" ErrorMessage="Enter a valid amount." ForeColor="Red" Display="Dynamic" ValidationGroup="step2" />
                </div>

                <div class="form-group-wz">
                    <label class="form-label-wz">SECURITY DEPOSIT (&#8377;) *</label>
                    <asp:TextBox ID="txtDepositAmount" runat="server" placeholder="e.g. 10000" CssClass="form-ctrl" />
                    <asp:RequiredFieldValidator ID="rfvDepositAmount" runat="server" ControlToValidate="txtDepositAmount"
                        ErrorMessage="Security deposit is required." ForeColor="Red" Display="Dynamic" ValidationGroup="step2" />
                    <asp:RegularExpressionValidator ID="revDepositAmount" runat="server" ControlToValidate="txtDepositAmount"
                        ValidationExpression="^\d+(\.\d{1,2})?$" ErrorMessage="Enter a valid amount." ForeColor="Red" Display="Dynamic" ValidationGroup="step2" />
                </div>

                <div class="wizard-actions">
                    <asp:Button ID="btnStep2Back" runat="server" Text="&#8592; Back" CssClass="btn-wizard-back" CausesValidation="false" OnClick="btnStep2Back_Click" />
                    <asp:Button ID="btnStep2Next" runat="server" Text="Continue &#8594;" CssClass="btn-wizard-next"
                        ValidationGroup="step2" OnClick="btnStep2Next_Click" />
                </div>
            </div>
        </asp:View>

        <%-- Step 3: Room Types --%>
        <asp:View ID="vwRooms" runat="server">
            <div class="wizard-card">
                <h2>Room Types</h2>

                <div class="form-row-2col">
                    <div class="form-group-wz">
                        <label class="form-label-wz">ROOM TYPE</label>
                        <asp:DropDownList ID="ddlRoomType" runat="server" CssClass="form-ctrl">
                            <asp:ListItem Text="Double Sharing" Value="Double Sharing" />
                            <asp:ListItem Text="Single" Value="Single" />
                            <asp:ListItem Text="Triple Sharing" Value="Triple Sharing" />
                            <asp:ListItem Text="Four Sharing" Value="Four Sharing" />
                        </asp:DropDownList>
                    </div>
                    <div class="form-group-wz">
                        <label class="form-label-wz">CAPACITY</label>
                        <asp:TextBox ID="txtRoomCapacity" runat="server" placeholder="Persons" Text="2" CssClass="form-ctrl" />
                    </div>
                </div>

                <div class="form-group-wz">
                    <label class="form-label-wz">RENT FOR THIS ROOM TYPE (&#8377;/MONTH)</label>
                    <asp:TextBox ID="txtRoomRent" runat="server" placeholder="e.g. 8500" CssClass="form-ctrl" />
                </div>

                <div style="margin-top: 8px;">
                    <asp:LinkButton ID="btnAddAnotherRoom" runat="server" CausesValidation="false" OnClick="btnAddAnotherRoom_Click"
                        style="color: #874845; font-size: 13.5px; font-weight: 500; text-decoration: none; display: inline-block;">+ Add Another Room Type</asp:LinkButton>
                    <asp:Label ID="lblRoomAddedMsg" runat="server" style="margin-left: 12px; color: #2b7a4b; font-size: 13px; font-weight: 500;" />
                </div>

                <asp:Repeater ID="rptAddedRooms" runat="server" OnItemCommand="rptAddedRooms_ItemCommand">
                    <HeaderTemplate>
                        <div style="margin-top: 14px; border-top: 1px solid #eadbc8; padding-top: 12px;">
                            <small style="display:block; color:#7c6355; font-weight:600; margin-bottom:8px;">ADDED ROOM TYPES</small>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div style="display:flex; justify-content:space-between; align-items:center; background:#fefbf7; border:1px solid #eadbc8; border-radius:8px; padding:8px 12px; margin-bottom:6px; font-size:13.5px;">
                            <span><b><%# Eval("Type") %></b> &middot; Capacity: <%# Eval("Capacity") %> &middot; <%# Eval("RentText") %>/mo</span>
                            <asp:LinkButton ID="btnRemoveAddedRoom" runat="server" CommandName="RemoveRoom" CommandArgument='<%# Container.ItemIndex %>'
                                CausesValidation="false" style="color:#b9382c; text-decoration:none; font-weight:600; font-size:13px;">Remove</asp:LinkButton>
                        </div>
                    </ItemTemplate>
                    <FooterTemplate>
                        </div>
                    </FooterTemplate>
                </asp:Repeater>

                <div class="wizard-actions">
                    <asp:Button ID="btnStep3Back" runat="server" Text="&#8592; Back" CssClass="btn-wizard-back" CausesValidation="false" OnClick="btnStep3Back_Click" />
                    <asp:Button ID="btnStep3Next" runat="server" Text="Continue &#8594;" CssClass="btn-wizard-next" CausesValidation="false" OnClick="btnStep3Next_Click" />
                </div>
            </div>
        </asp:View>

        <%-- Step 4: Facilities --%>
        <asp:View ID="vwFacilities" runat="server">
            <div class="wizard-card">
                <h2>Facilities</h2>

                <div class="facilities-choice-grid">
                    <label class="facility-choice-item">
                        <asp:CheckBox ID="chkWifi" runat="server" Checked="true" /> WiFi
                    </label>
                    <label class="facility-choice-item">
                        <asp:CheckBox ID="chkFood" runat="server" /> Food
                    </label>
                    <label class="facility-choice-item">
                        <asp:CheckBox ID="chkLaundry" runat="server" Checked="true" /> Laundry
                    </label>
                    <label class="facility-choice-item">
                        <asp:CheckBox ID="chkParking" runat="server" /> Parking
                    </label>
                    <label class="facility-choice-item">
                        <asp:CheckBox ID="chkCCTV" runat="server" /> CCTV
                    </label>
                    <label class="facility-choice-item">
                        <asp:CheckBox ID="chkPowerBackup" runat="server" Checked="true" /> Power Backup
                    </label>
                    <label class="facility-choice-item">
                        <asp:CheckBox ID="chkStudyArea" runat="server" /> Study Area
                    </label>
                    <label class="facility-choice-item">
                        <asp:CheckBox ID="chkHousekeeping" runat="server" /> Housekeeping
                    </label>
                    <label class="facility-choice-item">
                        <asp:CheckBox ID="chkCommonRoom" runat="server" Checked="true" /> Common Room
                    </label>
                    <label class="facility-choice-item">
                        <asp:CheckBox ID="chkDrinkingWater" runat="server" /> Drinking Water
                    </label>
                </div>

                <div class="wizard-actions">
                    <asp:Button ID="btnStep4Back" runat="server" Text="&#8592; Back" CssClass="btn-wizard-back" CausesValidation="false" OnClick="btnStep4Back_Click" />
                    <asp:Button ID="btnStep4Next" runat="server" Text="Continue &#8594;" CssClass="btn-wizard-next" CausesValidation="false" OnClick="btnStep4Next_Click" />
                </div>
            </div>
        </asp:View>

        <%-- Step 5: Food & House Rules --%>
        <asp:View ID="vwFoodRules" runat="server">
            <div class="wizard-card">
                <h2>Food &amp; House Rules</h2>

                <div class="form-group-wz">
                    <label class="facility-choice-item" style="display: inline-flex; border: none; background: transparent; padding: 0;">
                        <asp:CheckBox ID="chkFoodAvailable" runat="server" Checked="true" />
                        <b style="font-size: 14.5px; color: #2e1f18; margin-left: 6px;">Food / Mess available</b>
                    </label>
                </div>

                <div class="form-group-wz">
                    <label class="form-label-wz">FOOD TYPE</label>
                    <asp:DropDownList ID="ddlFoodType" runat="server" CssClass="form-ctrl">
                        <asp:ListItem Text="Vegetarian" Value="Vegetarian" />
                        <asp:ListItem Text="Non-Vegetarian" Value="Non-Vegetarian" />
                        <asp:ListItem Text="Both Veg & Non-Veg" Value="Both" />
                    </asp:DropDownList>
                </div>

                <div class="form-group-wz">
                    <label class="form-label-wz">HOUSE RULES</label>
                    <asp:TextBox ID="txtHouseRules" runat="server" TextMode="MultiLine" Rows="5"
                        placeholder="Enter rules, one per line. E.g.&#10;No smoking&#10;Visitors allowed until 8 PM&#10;Quiet hours after 10 PM" CssClass="form-ctrl" />
                </div>

                <div class="wizard-actions">
                    <asp:Button ID="btnStep5Back" runat="server" Text="&#8592; Back" CssClass="btn-wizard-back" CausesValidation="false" OnClick="btnStep5Back_Click" />
                    <asp:Button ID="btnStep5Next" runat="server" Text="Continue &#8594;" CssClass="btn-wizard-next" CausesValidation="false" OnClick="btnStep5Next_Click" />
                </div>
            </div>
        </asp:View>

        <%-- Step 6: Property Images --%>
        <asp:View ID="vwImages" runat="server">
            <div class="wizard-card">
                <h2>Property Images</h2>

                <div class="upload-drop-zone">
                    <b style="display: block; font-size: 16px; color: #2e1f18; margin-bottom: 4px;">Upload Property Photos</b>
                    <span style="display: block; font-size: 13px; color: #7c6355; margin-bottom: 8px;">Drag &amp; drop images or click to browse</span>
                    <small style="display: block; font-size: 12px; color: #a89488; margin-bottom: 16px;">Recommended: Exterior, Room, Common Area, Kitchen, Study Area</small>
                    <asp:FileUpload ID="fuImages" runat="server" CssClass="file-upload-input" AllowMultiple="true" />
                    <asp:Label ID="lblUploadStatus" runat="server" style="color: #2b7a4b; font-size: 13px; font-weight: 500; margin-top: 10px; display: block;" />
                </div>
                <small style="color: #7c6355; font-size: 12.5px;">Upload property photos (JPG, PNG, WEBP). The uploaded images will be displayed on your property details and explore listings.</small>

                <div class="wizard-actions">
                    <asp:Button ID="btnStep6Back" runat="server" Text="&#8592; Back" CssClass="btn-wizard-back" CausesValidation="false" OnClick="btnStep6Back_Click" />
                    <asp:Button ID="btnStep6Next" runat="server" Text="Continue &#8594;" CssClass="btn-wizard-next" CausesValidation="false" OnClick="btnStep6Next_Click" />
                </div>
            </div>
        </asp:View>

        <%-- Step 7: Review & Submit --%>
        <asp:View ID="vwReview" runat="server">
            <div class="wizard-card">
                <h2>Review &amp; Submit</h2>

                <table class="review-table">
                    <tr>
                        <td>Property Name</td>
                        <td><asp:Literal ID="litRevName" runat="server" /></td>
                    </tr>
                    <tr>
                        <td>Type</td>
                        <td><asp:Literal ID="litRevType" runat="server" /></td>
                    </tr>
                    <tr>
                        <td>City</td>
                        <td><asp:Literal ID="litRevCity" runat="server" /></td>
                    </tr>
                    <tr>
                        <td>Starting Rent</td>
                        <td><asp:Literal ID="litRevRent" runat="server" /></td>
                    </tr>
                    <tr>
                        <td>Deposit</td>
                        <td><asp:Literal ID="litRevDeposit" runat="server" /></td>
                    </tr>
                    <tr>
                        <td>Facilities</td>
                        <td><asp:Literal ID="litRevFacilities" runat="server" /></td>
                    </tr>
                    <tr>
                        <td>Food Available</td>
                        <td><asp:Literal ID="litRevFood" runat="server" /></td>
                    </tr>
                    <tr>
                        <td>Photos</td>
                        <td><asp:Literal ID="litRevPhotos" runat="server" /></td>
                    </tr>
                </table>

                <div class="verification-notice">
                    Your property will be submitted for verification. Our team will review it within 2&#8211;3 business days before it goes live.
                </div>

                <asp:Button ID="btnSubmitProperty" runat="server" Text="Submit Property for Verification"
                    CssClass="btn-wizard-submit" OnClick="btnSubmitProperty_Click" />

                <div style="margin-top: 16px;">
                    <asp:Button ID="btnStep7Back" runat="server" Text="&#8592; Back" CssClass="btn-wizard-back" CausesValidation="false" OnClick="btnStep7Back_Click" />
                </div>
            </div>
        </asp:View>

        <%-- Step 8: Success Screen --%>
        <asp:View ID="vwSuccess" runat="server">
            <div class="wizard-success-card">
                <h1>Property Submitted!</h1>
                <p>Your property has been submitted for verification. Our team will review it within 2&#8211;3 business days.</p>
                <a href="Properties.aspx" class="btn-wizard-next" style="display: inline-block; text-decoration: none;">View My Properties</a>
            </div>
        </asp:View>
    </asp:MultiView>
</asp:Content>
