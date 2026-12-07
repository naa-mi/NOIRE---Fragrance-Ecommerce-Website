<%@ Page Title="" Language="C#" MasterPageFile="~/Designpage.Master" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="Project1.home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .noire-home {
            font-family: "Montserrat", sans-serif;
            color: #ffffff;
            background: #211a1c;
            font-size: 16px;
        }

        /* HERO BANNER */


        .noire-hero {
            min-height: 480px;
            background:
                linear-gradient(90deg, rgba(20,13,15,0.95), rgba(20,13,15,0.3)),
                url('Photos/bannernoire.png');
            background-size: cover;
            background-position: center bottom;
            display: flex;
            align-items: center;
            padding: 60px 9%;
            box-sizing: border-box;
        }

        .noire-hero-content {
            max-width: 520px;
        }

        .noire-eyebrow {
            color: #d3a0a7;
            font-size: 13px;
            letter-spacing: 4px;
            margin-bottom: 20px;
        }

        .noire-hero h1 {
            color: #ffffff;
            font-family: Georgia, serif;
            font-size: 58px;
            font-weight: normal;
            line-height: 1.15;
            margin: 0 0 20px;
        }

        .noire-hero p {
            color: #e0d2d4;
            font-size: 17px;
            line-height: 1.9;
            margin-bottom: 30px;
        }

        .noire-button {
            display: inline-block;
            background: #70283a;
            color: #ffffff !important;
            padding: 16px 30px;
            text-decoration: none !important;
            font-size: 13px;
            letter-spacing: 1.5px;
            font-weight: 600;
        }

        .noire-button:hover {
            background: #934653;
        }

        /* GENERAL SECTIONS */

.noire-section {
    background: #211A1C;
    padding: 35px 1%;
    color: #F3EBE9;
    width: 100%;
    box-sizing: border-box;
}


.noire-section-heading {
    text-align: center;
    margin-bottom: 38px;
}

.noire-section-heading span {
    color: #AD707B;
    font-size: 12px;
    letter-spacing: 4px;
}

.noire-section-heading h2 {
    font-family: Georgia, serif;
    font-size: 34px;
    margin-top: 14px;
}

.noire-services {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 30px;
    width: 100%;
}

.noire-service {
    background: #302326;
    border: 1px solid #493238;
    padding: 32px 20px;
    text-align: center;
    transition: all 0.3s ease;
}

.noire-service:hover {
    border-color: #AD707B;
    transform: translateY(-4px);
}

.service-icon {
    color: #D3A0A7;
    font-size: 34px;
    margin-bottom: 18px;
}

.noire-service h3 {
    color: #F3EBE9;
    font-size: 17px;
    margin-bottom: 12px;
}

.noire-service p {
    color: #D8BFC2;
    font-size: 14px;
    line-height: 1.7;
    margin: 0;
}

@media (max-width: 900px) {
    .noire-services {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media (max-width: 500px) {
    .noire-services {
        grid-template-columns: 1fr;
    }
}


        /* CATEGORY CARDS */

        .noire-categories {
            width: 100%;
            max-width: 1400px;
            margin: 0 auto;
            padding: 0;
            box-sizing: border-box;
        }

        .noire-categories table {
            width: 100% !important;
            table-layout: fixed;
            border-collapse: separate;
            border-spacing: 12px;
        }

        .noire-categories td {
            width: 20%;
            padding: 0;
            vertical-align: top;
            box-sizing: border-box;
        }

        .noire-category-card {
            position: relative;
            width: 100%;
            height: 300px;
            overflow: hidden;
            background: #302326;
            border: 1px solid #493338;
            box-sizing: border-box;
        }

        .noire-category-card input[type="image"] {
            width: 100% !important;
            height: 300px !important;
            object-fit: cover;
            display: block;
            border: none;
            box-sizing: border-box;
            transition: transform 0.4s ease;
        }

        .noire-category-card:hover input[type="image"] {
            transform: scale(1.05);
        }

        .noire-category-name {
            position: absolute;
            left: 0;
            right: 0;
            bottom: 0;
            padding: 35px 8px 20px;
            background: linear-gradient(
                transparent,
                rgba(20,13,15,0.96)
            );
            color: #ffffff;
            font-family: Georgia, serif;
            font-size: 18px;
            letter-spacing: 0.5px;
            text-align: center;
            pointer-events: none;
            box-sizing: border-box;
        }

      /* PROMOTIONAL SECTION */

.noire-promo {
    margin: 20px 25px;
    padding: 0;
    background: #302326;
    display: grid;
    grid-template-columns: 42% 58%;
    align-items: center;
    text-align: left;
}

.noire-promo-image {
    height: 323px;
    background-image: url('Photos/abcde.png');
    background-size: cover;
    background-position: left center;
    background-repeat: no-repeat;
}

.noire-promo-content {
    padding: 30px 55px;
    box-sizing: border-box;
}

.noire-promo-content span {
    color: #c18a91;
    font-size: 12px;
    letter-spacing: 3px;
}

.noire-promo-content h2 {
    color: #ffffff;
    font-family: Georgia, serif;
    font-size: 34px;
    font-weight: normal;
    line-height: 1.3;
    margin: 14px 0;
}

.noire-promo-content p {
    color: #cbbdc0;
    font-size: 15px;
    line-height: 1.7;
    margin-bottom: 20px;
}
        /* SERVICES */

        .noire-services {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 1px;
            background: #493338;
            margin-top: 25px;
        }

        .noire-service {
            background: #211a1c;
            padding: 30px 15px;
            text-align: center;
        }

        .noire-service h3 {
            color: #ffffff;
            font-family: Georgia, serif;
            font-size: 17px;
            font-weight: normal;
            margin: 0 0 10px;
        }

        .noire-service p {
            color: #bcaeb1;
            font-size: 15px;
            line-height: 1.8;
            margin: 0;
        }

        /* BRAND GALLERY */

        
.noire-gallery {
    display: grid;
    grid-template-columns: repeat(6, 1fr);
    gap: 12px;
    padding: 30px 1%;
}

.noire-gallery-item {
    height: 260px;
    position: relative;
    background-size: cover;
    background-position: center;
    overflow: hidden;
    display: flex;
    align-items: flex-end;
    justify-content: center;
    border: 1px solid #70283a;
}

.noire-gallery-item::before {
    content: "";
    position: absolute;
    inset: 0;
    background: linear-gradient(
        to top,
        rgba(23, 23, 23, 0.9),
        rgba(23, 23, 23, 0.05)
    );
    transition: background 0.3s ease;
}

.noire-gallery-item span {
    position: relative;
    z-index: 1;
    color: #F3EBE9;
    font-size: 13px;
    letter-spacing: 2px;
    padding: 18px 5px;
    text-align: center;
}

.noire-gallery-item:hover {
    background-size: cover;
    box-shadow: 0 0 12px rgba(112, 40, 58, 0.4);
}

@media (max-width: 900px) {
    .noire-gallery {
        grid-template-columns: repeat(3, 1fr);
    }
}

@media (max-width: 500px) {
    .noire-gallery {
        grid-template-columns: repeat(2, 1fr);
    }
}


        /* REDUCE SPACE AROUND PROMO SECTION */

        #categories {
            padding-bottom: 8px;
            margin-bottom: 0;
        }

        .noire-promo + .noire-section {
            padding-top: 8px;
        }

        /* RESPONSIVE LAYOUT */

        @media screen and (max-width: 750px) {

            .noire-hero {
                min-height: 400px;
                padding: 45px 25px;
            }

            .noire-hero h1 {
                font-size: 42px;
            }

            .noire-hero p {
                font-size: 16px;
            }

            .noire-categories {
                overflow-x: auto;
                overflow-y: hidden;
            }

            .noire-categories table {
                width: 850px !important;
            }

            .noire-categories td {
                width: 170px;
                padding: 0 8px;
            }

            .noire-category-card {
                height: 260px;
            }

            .noire-category-card input[type="image"] {
                height: 260px !important;
            }

            .noire-category-name {
                font-size: 17px;
            }

            .noire-promo {
                grid-template-columns: 1fr;
                margin: 0 10px;
            }

            .noire-promo-image {
                min-height: 250px;
            }

            .noire-promo-content {
                padding: 30px 25px;
            }

            .noire-promo-content p {
                font-size: 15px;
            }

            .noire-services {
                grid-template-columns: repeat(2, 1fr);
            }

            .noire-service p {
                font-size: 14px;
            }

            .noire-gallery {
                grid-template-columns: repeat(3, 1fr);
            }

            .noire-gallery-item {
                min-height: 140px;
                font-size: 15px;
            }
        }



    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="noire-home">

        <!-- HERO BANNER -->

        <section class="noire-hero">
            <div class="noire-hero-content">

                <div class="noire-eyebrow">THE ART OF FRAGRANCE</div>

                <h1>Discover Your<br />Signature Scent.</h1>

                <p>
                    Explore captivating fragrances crafted for those
                    who leave a lasting impression.
                </p>

                <a href="#categories" class="noire-button">EXPLORE COLLECTION</a>

            </div>
        </section>

        <!-- CATEGORIES -->

        <section class="noire-section" id="categories">

            <div class="noire-section-heading">
                <span><h6>CURATED FOR YOU</h6></span>
                <h2>Explore Our Collections</h2>
                <%--<p>Find the fragrance that feels uniquely yours.</p>--%>
            </div>

            <div class="noire-categories">

                <asp:DataList ID="DataList1" runat="server"
                    RepeatColumns="5"
                    RepeatDirection="Horizontal"
                    CellPadding="0"
                    CellSpacing="8"
                    HorizontalAlign="Center"
                    Width="100%">

                    <ItemTemplate>

                        <div class="noire-category-card">

                            <asp:ImageButton ID="ImageButton1"
                                runat="server"
                                CommandArgument='<%# Eval("cat_id") %>'
                                ImageUrl='<%# Eval("cat_image") %>'
                                OnCommand="ImageButton1_Command"
                                AlternateText='<%# Eval("cat_name") %>' />

                            <div class="noire-category-name">
                                <%# Eval("cat_name") %>
                            </div>

                        </div>

                    </ItemTemplate>

                </asp:DataList>

            </div>

        </section>

        <!-- PROMOTIONAL SECTION -->

        <section class="noire-promo">

            <div class="noire-promo-image"></div>

            <div class="noire-promo-content">

                <%--<span>YOUR NEXT OBSESSION</span>--%>
                  <span>YOUR NEXT OBSESSION</span>
                <h2>A Fragrance<br />That Stays With You.</h2>

                <p>
                    From deep, mysterious notes to warm and delicate accords,
                    discover scents that become part of your identity.
                </p>

                <a href="#categories" class="noire-button">DISCOVER MORE</a>

            </div>

        </section>

        <!-- SERVICES -->

  
<section class="noire-section">

    <div class="noire-section-heading">

        <h2>Luxury in Every Detail</h2>
    </div>

    <div class="noire-services">

        <div class="noire-service">
            <div class="service-icon">✧</div>
            <h3>Curated Fragrances</h3>
            <p>Explore scents selected for every mood.</p>
        </div>

        <div class="noire-service">
            <div class="service-icon">♧</div>
            <h3>Thoughtful Gifting</h3>
            <p>Discover fragrances made for special moments.</p>
        </div>

        <div class="noire-service">
            <div class="service-icon">♢</div>
            <h3>Secure Shopping</h3>
            <p>A shopping experience designed with care.</p>
        </div>

        <div class="noire-service">
            <div class="service-icon">❀</div>
            <h3>Find Your Scent</h3>
            <p>Explore notes that express your personality.</p>
        </div>

    </div>

</section>

        <!-- BRAND GALLERY -->

        
<div class="noire-gallery">

    <div class="noire-gallery-item"
         style="background-image: url('Photos/dark.jpg');">
        <span>THE DARK</span>
    </div>

    <div class="noire-gallery-item"
         style="background-image: url('Photos/bold.jpg');">
        <span>THE BOLD</span>
    </div>

    <div class="noire-gallery-item"
         style="background-image: url('Photos/warm.jpg');">
        <span>THE WARM</span>
    </div>

    <div class="noire-gallery-item"
         style="background-image: url('Photos/rare.jpg');">
        <span>THE RARE</span>
    </div>

    <div class="noire-gallery-item"
         style="background-image: url('Photos/deep.jpg');">
        <span>THE DEEP</span>
    </div>

    <div class="noire-gallery-item"
         style="background-image: url('Photos/iconic.jpg');">
        <span>THE ICONIC</span>
    </div>

</div>

    </div>

</asp:Content>