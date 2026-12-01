<%@ Page Title="Home" Language="C#" MasterPageFile="~/WebPages/Site.Master" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="Career_Connect.WebPages.Index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .hero-section {
            text-align: center;
            padding: 4rem 0;
            max-width: 800px;
            margin: 0 auto;
        }

        .hero-title {
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            line-height: 1.2;
            background: linear-gradient(to right, #ffffff, #94a3b8);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero-subtitle {
            font-size: 1.25rem;
            color: #94a3b8;
            margin-bottom: 2.5rem;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-top: 4rem;
        }

        .feature-card {
            text-align: center;
            padding: 2rem;
            transition: transform 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-10px);
        }

        .feature-icon {
            font-size: 2.5rem;
            margin-bottom: 1.5rem;
            display: block;
        }

        .cta-box {
            margin-top: 4rem;
            padding: 3rem;
            text-align: center;
            background: linear-gradient(135deg, rgba(0, 210, 255, 0.1), rgba(58, 123, 213, 0.1));
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="hero-section animate-fade-in">
        <h1 class="hero-title">Empowering Careers, Connecting Futures</h1>
        <p class="hero-subtitle">The ultimate platform connecting organizations, training centers, and talented individuals for a brighter tomorrow.</p>
        <div style="display: flex; gap: 1rem; justify-content: center;">
            <a href="Login.aspx" class="btn-premium" style="text-decoration:none;">Get Started</a>
            <a href="OrganizationRegister.aspx" class="btn-premium" style="text-decoration:none; background: rgba(255,255,255,0.1); border: 1px solid rgba(255,255,255,0.2);">Register Org</a>
        </div>
    </div>

    <div class="features-grid">
        <div class="feature-card glass-card animate-fade-in" style="animation-delay: 0.1s;">
            <i class="fas fa-rocket feature-icon" style="color: var(--primary-color);"></i>
            <h3>Job Opportunities</h3>
            <p style="color: #94a3b8;">Find the perfect match for your skills with top organizations worldwide.</p>
        </div>
        <div class="feature-card glass-card animate-fade-in" style="animation-delay: 0.2s;">
            <i class="fas fa-graduation-cap feature-icon" style="color: var(--primary-color);"></i>
            <h3>Study Materials</h3>
            <p style="color: #94a3b8;">Access high-quality learning resources curated by industry experts.</p>
        </div>
        <div class="feature-card glass-card animate-fade-in" style="animation-delay: 0.3s;">
            <i class="fas fa-network-wired feature-icon" style="color: var(--primary-color);"></i>
            <h3>Partner Network</h3>
            <p style="color: #94a3b8;">Join a growing ecosystem of centers and organizations collaborating for success.</p>
        </div>
    </div>

    <div class="cta-box glass-card animate-fade-in" style="animation-delay: 0.4s;">
        <h2 style="margin-bottom: 1rem;">Ready to take the next step?</h2>
        <p style="color: #94a3b8; margin-bottom: 2rem;">Join Career Connect today and unlock a world of possibilities.</p>
        <a href="CenterRegister.aspx" class="btn-premium" style="text-decoration:none;">Join as Training Center</a>
    </div>
</asp:Content>
