<%@ Page Title="" Language="C#" MasterPageFile="~/Designpage.Master" AutoEventWireup="true" CodeBehind="AddtoCart.aspx.cs" Inherits="Project1.AddtoCart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cart-page {
            background: #171717;
            color: #f5eeee;
            padding: 55px 6%;
            min-height: 500px;
        }

        .cart-heading {
            text-align: center;
            margin-bottom: 45px;
        }

        .cart-heading p {
            color: #d3a0a7;
            font-size: 12px;
            letter-spacing: 4px;
            margin-bottom: 12px;
        }

        .cart-heading h1 {
            color: #ffffff;
            font-size: 38px;
            font-weight: 400;
            letter-spacing: 2px;
            margin-bottom: 18px;
        }

        .cart-heading span {
            display: block;
            width: 65px;
            height: 2px;
            background: #70283a;
            margin: 0 auto;
        }

        .cart-content {
            display: grid;
            grid-template-columns: minmax(0, 1fr) 300px;
            gap: 25px;
            align-items: start;
        }

        .cart-left { min-width: 0; }

        .cart-table-wrap {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #393233;
            background: #1d1a1b;
        }

        .cart-grid {
            width: 100%;
            min-width: 750px;
            border-collapse: collapse;
            color: #f5eeee;
            background: #1d1a1b;
            font-size: 15px;
        }

        .cart-grid th {
            background: #302629;
            color: #d3a0a7;
            padding: 20px 15px;
            text-align: center;
            text-transform: uppercase;
            letter-spacing: 1.3px;
            font-size: 12px;
            font-weight: 600;
            border-bottom: 2px solid #70283a;
            white-space: nowrap;
        }

        .cart-grid td {
            padding: 22px 15px;
            text-align: center;
            vertical-align: middle;
            border-bottom: 1px solid #40383a;
            font-size: 15px;
            line-height: 1.6;
        }

        .cart-grid tr:hover td { background: #292224; }

        .cart-grid td:nth-child(2) {
            text-align: left;
            min-width: 170px;
            color: #ffffff;
            font-size: 16px;
            font-weight: 600;
        }

        .cart-grid td:nth-child(3),
        .cart-grid td:nth-child(5) {
            white-space: nowrap;
            color: #f3dce0;
            font-size: 15px;
        }

        .cart-grid img {
            width: 75px !important;
            height: 90px !important;
            object-fit: cover;
            border: 1px solid #5a4449;
        }

        .cart-grid td:nth-child(4) input[type="text"] {
            width: 60px;
            padding: 9px 5px;
            text-align: center;
            background: #252122;
            color: #ffffff;
            border: 1px solid #70283a;
            border-radius: 2px;
            font-size: 15px;
        }

        .cart-grid a {
            display: inline-block;
            color: #e0afb7;
            text-decoration: none;
            padding: 7px 9px;
            margin: 3px;
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.7px;
            border: 1px solid #70283a;
            border-radius: 2px;
            transition: 0.2s ease;
            white-space: nowrap;
        }

        .cart-grid a:hover {
            color: #ffffff;
            background: #70283a;
            border-color: #d3a0a7;
        }

        .cart-grid td[colspan] {
            padding: 45px 20px;
            color: #d3a0a7;
            text-align: center;
            font-size: 16px;
        }

        .cart-note {
            color: #a99da0;
            font-size: 13px;
            line-height: 1.8;
            margin: 22px 0 0;
        }

        .order-summary {
            display: block;
            width: 100%;
            margin: 0;
            padding: 22px 20px;
            box-sizing: border-box;
            background: #201c1d;
            border: 1px solid #49383d;
            border-top: 3px solid #70283a;
        }

        .summary-table {
            width: 100%;
            border-collapse: collapse;
        }

        .summary-table td {
            padding: 10px 0;
            color: #c2b5b8;
            font-size: 14px;
            vertical-align: middle;
        }

        .summary-heading {
            color: #d3a0a7;
            font-size: 15px;
            font-weight: 600;
            letter-spacing: 2px;
        }

        .summary-heading-cell {
            padding-bottom: 14px !important;
            border-bottom: 1px solid #49383d;
        }

        .summary-amount {
            color: #ffffff;
            font-size: 14px;
            font-weight: 600;
            text-align: right;
            white-space: nowrap;
        }

        .summary-total td {
            padding-top: 14px;
            border-top: 1px solid #49383d;
        }

        .summary-total .summary-amount {
            color: #e5b8c0;
            font-size: 17px;
        }

        .checkout-button {
            width: 100%;
            display: block;
            box-sizing: border-box;
            margin: 8px auto 0;
            padding: 14px 8px;
            background: #70283a;
            color: #ffffff;
            border: 1px solid #70283a;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: 1px;
            cursor: pointer;
            transition: 0.2s ease;
        }

        .checkout-button:hover {
            background: #8a354a;
            border-color: #d3a0a7;
        }

        .auto-style1 { height: 32px; }

        /* Popup overlay */
        .popup-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.65);
            backdrop-filter: blur(5px);
            -webkit-backdrop-filter: blur(5px);
            z-index: 1000;
        }

        /* Delivery details popup */
        .popup-panel {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 90%;
            max-width: 500px;
            max-height: 85vh;
            overflow-y: auto;
            box-sizing: border-box;
            padding: 30px;
            background: #211a1c;
            color: #f5eeee;
            border: 1px solid #70283a;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.6);
            border-radius: 8px;
            z-index: 1001;
        }

        .popup-title {
            color: #d3a0a7;
            font-size: 25px;
            font-weight: 400;
            margin: 0 0 10px;
        }

        .popup-description {
            color: #c2b5b8;
            font-size: 13px;
            line-height: 1.6;
            margin-bottom: 22px;
        }

        .popup-panel .popup-label {
            display: block;
            margin: 15px 0 7px;
            color: #f3dce0;
            font-size: 13px;
        }

        .popup-panel input[type="text"],
        .popup-panel input[type="tel"],
        .popup-panel textarea {
            width: 100%;
            box-sizing: border-box;
            padding: 11px;
            background: #171717;
            color: #ffffff;
            border: 1px solid #49383d;
            border-radius: 3px;
            font-family: inherit;
            font-size: 14px;
        }

        .popup-panel textarea {
            min-height: 90px;
            resize: vertical;
        }

        .popup-panel input:focus,
        .popup-panel textarea:focus {
            outline: none;
            border-color: #d3a0a7;
        }

        .popup-button {
            margin-top: 20px;
            padding: 12px 18px;
            background: #70283a;
            color: white;
            border: 1px solid #70283a;
            cursor: pointer;
            letter-spacing: 1px;
            font-size: 11px;
        }

        .popup-button:hover {
            background: #8a354a;
            border-color: #d3a0a7;
        }

        .close-button {
            float: right;
            background: transparent;
            color: #d3a0a7;
            border: none;
            font-size: 28px;
            line-height: 1;
            cursor: pointer;
        }

        @media (max-width: 1100px) {
            .cart-page {
                padding-left: 4%;
                padding-right: 4%;
            }

            .cart-content {
                grid-template-columns: minmax(0, 1fr) 270px;
                gap: 18px;
            }

            .cart-grid { min-width: 750px; }
        }

        @media (max-width: 900px) {
            .cart-content { grid-template-columns: 1fr; }

            .order-summary {
                margin-top: 25px;
                padding: 20px;
            }

            .checkout-button { width: 100%; }
        }

        @media (max-width: 600px) {
            .cart-page { padding: 35px 4%; }
            .cart-heading { margin-bottom: 30px; }
            .cart-heading h1 { font-size: 29px; }

            .cart-grid th {
                font-size: 11px;
                padding: 16px 12px;
            }

            .cart-grid td { padding: 17px 12px; }

            .popup-panel { padding: 24px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="cart-page">

        <div class="cart-heading">
            <p>YOUR NOIRÉ SELECTION</p>
            <h1>Shopping Bag</h1>
            <span></span>
        </div>

        <div class="cart-content">

            <div class="cart-left">
                <div class="cart-table-wrap">

                    <asp:GridView ID="GridView1" runat="server"
                        CssClass="cart-grid"
                        GridLines="None"
                        AutoGenerateColumns="False"
                        DataKeyNames="cart_id"
                        OnRowCancelingEdit="GridView1_RowCancelingEdit"
                        OnRowDeleting="GridView1_RowDeleting"
                        OnRowUpdating="GridView1_RowUpdating"
                        OnRowEditing="GridView1_RowEditing"
                        EmptyDataText="Your shopping bag is empty.">

                        <Columns>
                            <asp:ImageField DataImageUrlField="prod_img"
                                HeaderText="Product"
                                ReadOnly="True">
                                <ControlStyle Height="90px" Width="75px" />
                            </asp:ImageField>

                            <asp:BoundField DataField="prod_name"
                                HeaderText="Fragrance"
                                ReadOnly="True" />

                            <asp:BoundField DataField="price"
                                HeaderText="Price"
                                ReadOnly="True"
                                DataFormatString="₹ {0:N2}" />

                            <asp:BoundField DataField="quantity"
                                HeaderText="Quantity" />

                            <asp:BoundField DataField="subtotal"
                                HeaderText="Subtotal"
                                ReadOnly="True"
                                DataFormatString="₹ {0:N2}" />

                            <asp:CommandField HeaderText="Edit"
                                ShowEditButton="True"
                                UpdateText="Save"
                                CancelText="Cancel" />

                            <asp:CommandField HeaderText="Remove"
                                ShowDeleteButton="True"
                                DeleteText="Remove" />
                        </Columns>
                    </asp:GridView>

                </div>

                <p class="cart-note">
                    Please review your selected fragrances before proceeding to checkout.
                </p>
            </div>

            <asp:Panel ID="Panel1" runat="server" CssClass="order-summary">
                <table class="summary-table">
                    <tr>
                        <td colspan="2" class="summary-heading-cell">
                            <asp:Label ID="lblheading" runat="server"
                                Text="ORDER SUMMARY"
                                CssClass="summary-heading"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td>
                            <asp:Label ID="lblsubtotaltext" runat="server"
                                Text="Subtotal"></asp:Label>
                        </td>
                        <td class="summary-amount">
                            <asp:Label ID="lblsubtotal" runat="server"
                                Text="₹ 0.00"></asp:Label>
                        </td>
                    </tr>

                    <tr class="summary-total">
                        <td>
                            <asp:Label ID="lbltotaltext" runat="server"
                                Text="Total"></asp:Label>
                        </td>
                        <td class="summary-amount">
                            <asp:Label ID="lbltotal" runat="server"
                                Text="₹ 0.00"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td colspan="2">
                            <asp:Button ID="Button1" runat="server"
                                Text="PROCEED TO CHECKOUT"
                                CssClass="checkout-button"
                                CausesValidation="false"
                                OnClientClick="showCheckoutPopup(); return false;" OnClick="Button1_Click" />
                        </td>
                    </tr>
                </table>
            </asp:Panel>

        </div>
    </div>

    <!-- Background overlay -->
    <div id="checkoutOverlay" class="popup-overlay"
        onclick="closeCheckoutPopup();">
    </div>

    <!-- Delivery details popup -->
    <asp:Panel ID="Panel2" runat="server" CssClass="popup-panel">

        <button type="button" class="close-button"
            aria-label="Close delivery details"
            onclick="closeCheckoutPopup();">
            &times;
        </button>

        <h2 class="popup-title">Delivery Details</h2>
        <p class="popup-description">
            Enter your details to continue with your order.
        </p>

        <asp:Label ID="Label3" runat="server"
            Text="Full Name" CssClass="popup-label"
            AssociatedControlID="TextBox1"></asp:Label>
        <asp:TextBox ID="TextBox1" runat="server"  placeholder="Enter your full name"></asp:TextBox>

        <asp:Label ID="Label5" runat="server"
            Text="Phone Number" CssClass="popup-label"
            AssociatedControlID="TextBox2"></asp:Label>
        <asp:TextBox ID="TextBox2" runat="server"
            TextMode="Phone"  placeholder="Enter your phone number"></asp:TextBox>

        <asp:Label ID="Label6" runat="server"
            Text="Address" CssClass="popup-label"
            AssociatedControlID="TextBox3"></asp:Label>
        <asp:TextBox ID="TextBox3" runat="server"
            TextMode="MultiLine"   placeholder="Enter your complete delivery address"></asp:TextBox>

        <asp:Button ID="Button2" runat="server"
            Text="PLACE ORDER"
            CssClass="popup-button" OnClick="Button2_Click" />

    </asp:Panel>

    <script type="text/javascript">
        function showCheckoutPopup() {
            document.getElementById("checkoutOverlay").style.display = "block";
            document.getElementById("<%= Panel2.ClientID %>").style.display = "block";
        }

        function closeCheckoutPopup() {
            document.getElementById("checkoutOverlay").style.display = "none";
            document.getElementById("<%= Panel2.ClientID %>").style.display = "none";
        }

        document.addEventListener("keydown", function (event) {
            if (event.key === "Escape") {
                closeCheckoutPopup();
            }
        });
    </script>

</asp:Content>
