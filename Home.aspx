<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Audible.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Audible · Premium Book Store</title>

    <!-- Fonts & Icons -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="crossorigin" />
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@24,400,1,0" />

    <style>
        /* ============================================================
           RESET & ROOT
        ============================================================ */
        *, *::before, *::after {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --gold:        #e8b97e;
            --gold-light:  #f5d5a8;
            --gold-dark:   #b8885a;
            --gold-glow:   rgba(232, 185, 126, 0.35);
            --bg-deep:     #0c0c0e;
            --bg-card:     rgba(255,255,255,0.04);
            --bg-card-h:   rgba(255,255,255,0.07);
            --border:      rgba(255,255,255,0.07);
            --border-gold: rgba(232,185,126,0.25);
            --text-primary:#f5f5f5;
            --text-muted:  rgba(255,255,255,0.5);
            --text-dim:    rgba(255,255,255,0.3);
            --purple:      #a78bfa;
            --blue:        #60a5fa;
            --pink:        #f472b6;
            --teal:        #34d399;
            --red:         #f87171;
            --radius-xl:   28px;
            --radius-2xl:  40px;
            --radius-pill: 999px;
            --shadow-card: 0 20px 60px -15px rgba(0,0,0,0.7);
            --shadow-glow: 0 0 40px rgba(232,185,126,0.2);
            --transition:  cubic-bezier(0.23,1,0.32,1);
        }

        html { scroll-behavior: smooth; }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg-deep);
            color: var(--text-primary);
            min-height: 100vh;
            overflow-x: hidden;
            line-height: 1.6;
        }

        /* ============================================================
           CANVAS PARTICLES BACKGROUND
        ============================================================ */
        #particle-canvas {
            position: fixed;
            inset: 0;
            z-index: 0;
            pointer-events: none;
            opacity: 0.5;
        }

        /* ============================================================
           GRADIENT MESH BACKGROUND
        ============================================================ */
        .bg-mesh {
            position: fixed;
            inset: 0;
            z-index: 0;
            pointer-events: none;
            background:
                radial-gradient(ellipse 80% 60% at 20% 10%,  rgba(120,60,200,0.12) 0%, transparent 60%),
                radial-gradient(ellipse 60% 50% at 80% 80%,  rgba(232,185,126,0.10) 0%, transparent 55%),
                radial-gradient(ellipse 50% 70% at 50% 50%,  rgba(20,20,40,0.95)   0%, transparent 100%),
                var(--bg-deep);
        }

        /* ============================================================
           SCROLLBAR
        ============================================================ */
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: rgba(255,255,255,0.04); }
        ::-webkit-scrollbar-thumb { background: var(--gold-dark); border-radius: 10px; }

        /* ============================================================
           FORM WRAPPER
        ============================================================ */
        #form1 {
            position: relative;
            z-index: 1;
            min-height: 100vh;
        }

        /* ============================================================
           TOP NAVBAR
        ============================================================ */
        .navbar {
            position: sticky;
            top: 0;
            z-index: 999;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 1rem 3rem;
            background: rgba(12,12,14,0.75);
            backdrop-filter: blur(28px) saturate(180%);
            -webkit-backdrop-filter: blur(28px) saturate(180%);
            border-bottom: 1px solid var(--border);
            transition: all 0.4s var(--transition);
        }

        .navbar.scrolled {
            padding: 0.7rem 3rem;
            background: rgba(12,12,14,0.95);
            box-shadow: 0 10px 40px rgba(0,0,0,0.4);
        }

        .nav-brand {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .nav-logo-ring {
            width: 42px;
            height: 42px;
            border-radius: 14px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 0 20px var(--gold-glow);
        }

        .nav-logo-ring .material-symbols-rounded {
            font-size: 1.5rem;
            color: #fff;
        }

        .nav-brand-name {
            font-family: 'Syne', sans-serif;
            font-size: 1.5rem;
            font-weight: 800;
            letter-spacing: -0.03em;
            background: linear-gradient(90deg, #fff 0%, var(--gold) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 2.5rem;
            list-style: none;
        }

        .nav-links a {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            letter-spacing: 0.3px;
            position: relative;
            transition: color 0.3s;
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            bottom: -4px;
            left: 0;
            width: 0;
            height: 2px;
            background: var(--gold);
            border-radius: 2px;
            transition: width 0.3s var(--transition);
        }

        .nav-links a:hover { color: #fff; }
        .nav-links a:hover::after { width: 100%; }

        .nav-actions {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .btn-nav-login {
            padding: 0.55rem 1.5rem;
            border-radius: var(--radius-pill);
            border: 1px solid var(--border-gold);
            background: transparent;
            color: var(--gold);
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s var(--transition);
            font-family: 'Inter', sans-serif;
        }

        .btn-nav-login:hover {
            background: var(--gold-glow);
            border-color: var(--gold);
            color: var(--gold-light);
            box-shadow: 0 0 20px var(--gold-glow);
        }

        .btn-nav-signup {
            padding: 0.55rem 1.5rem;
            border-radius: var(--radius-pill);
            background: linear-gradient(135deg, var(--gold) 0%, var(--gold-dark) 100%);
            color: #1a0f00;
            font-size: 0.9rem;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s var(--transition);
            box-shadow: 0 4px 20px var(--gold-glow);
            font-family: 'Inter', sans-serif;
        }

        .btn-nav-signup:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 30px rgba(232,185,126,0.5);
            color: #1a0f00;
        }

        .hamburger {
            display: none;
            flex-direction: column;
            gap: 5px;
            cursor: pointer;
            padding: 4px;
        }

        .hamburger span {
            display: block;
            width: 24px;
            height: 2px;
            background: var(--text-primary);
            border-radius: 2px;
            transition: all 0.3s;
        }

        /* ============================================================
           HERO SECTION
        ============================================================ */
        .hero {
            min-height: 92vh;
            display: grid;
            grid-template-columns: 1fr 1fr;
            align-items: center;
            gap: 4rem;
            padding: 5rem 3rem 5rem;
            max-width: 1400px;
            margin: 0 auto;
            position: relative;
        }

        .hero-left { position: relative; z-index: 1; }

        .hero-eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 0.45rem 1.1rem;
            border-radius: var(--radius-pill);
            background: rgba(232,185,126,0.08);
            border: 1px solid var(--border-gold);
            font-size: 0.82rem;
            font-weight: 600;
            color: var(--gold);
            letter-spacing: 1.5px;
            text-transform: uppercase;
            margin-bottom: 2rem;
            animation: fadeSlideUp 0.8s var(--transition) both;
        }

        .eyebrow-dot {
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: var(--gold);
            box-shadow: 0 0 8px var(--gold);
            animation: blink 2s ease infinite;
        }

        @keyframes blink {
            0%,100% { opacity:1; }
            50% { opacity:0.3; }
        }

        .hero-title {
            font-family: 'Syne', sans-serif;
            font-size: clamp(3.2rem, 7vw, 6rem);
            font-weight: 800;
            line-height: 1.05;
            letter-spacing: -0.04em;
            margin-bottom: 1.8rem;
            animation: fadeSlideUp 0.8s 0.1s var(--transition) both;
        }

        .hero-title .line-plain  { display: block; color: var(--text-primary); }
        .hero-title .line-grad   {
            display: block;
            background: linear-gradient(135deg, var(--gold-light) 0%, var(--gold) 40%, var(--gold-dark) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .hero-title .line-outline {
            display: block;
            -webkit-text-stroke: 2px rgba(232,185,126,0.4);
            color: transparent;
        }

        .hero-sub {
            font-size: 1.15rem;
            color: var(--text-muted);
            max-width: 500px;
            line-height: 1.75;
            margin-bottom: 3rem;
            animation: fadeSlideUp 0.8s 0.2s var(--transition) both;
        }

        .hero-cta-group {
            display: flex;
            align-items: center;
            gap: 1.2rem;
            flex-wrap: wrap;
            animation: fadeSlideUp 0.8s 0.3s var(--transition) both;
        }

        .btn-primary-glow {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 1rem 2.2rem;
            border-radius: var(--radius-pill);
            background: linear-gradient(135deg, var(--gold) 0%, var(--gold-dark) 100%);
            color: #1a0f00;
            font-size: 1rem;
            font-weight: 700;
            text-decoration: none;
            transition: all 0.35s var(--transition);
            box-shadow: 0 10px 30px var(--gold-glow), inset 0 1px 0 rgba(255,255,255,0.2);
            position: relative;
            overflow: hidden;
            font-family: 'Inter', sans-serif;
        }

        .btn-primary-glow::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -60%;
            width: 60%;
            height: 200%;
            background: rgba(255,255,255,0.25);
            transform: skewX(-20deg);
            transition: left 0.5s var(--transition);
        }

        .btn-primary-glow:hover::before { left: 130%; }
        .btn-primary-glow:hover {
            transform: translateY(-3px);
            box-shadow: 0 20px 50px rgba(232,185,126,0.45), inset 0 1px 0 rgba(255,255,255,0.25);
            color: #1a0f00;
        }

        .btn-ghost {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 1rem 2.2rem;
            border-radius: var(--radius-pill);
            background: var(--bg-card);
            border: 1px solid var(--border);
            color: var(--text-primary);
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s var(--transition);
            backdrop-filter: blur(10px);
            font-family: 'Inter', sans-serif;
        }

        .btn-ghost:hover {
            border-color: var(--border-gold);
            background: var(--bg-card-h);
            transform: translateY(-2px);
            color: var(--text-primary);
        }

        .hero-trust {
            margin-top: 3.5rem;
            display: flex;
            align-items: center;
            gap: 2rem;
            animation: fadeSlideUp 0.8s 0.4s var(--transition) both;
        }

        .trust-avatars {
            display: flex;
        }

        .trust-avatar {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            border: 2px solid var(--bg-deep);
            margin-left: -10px;
            font-size: 1.3rem;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #2a2a3e, #1a1a2e);
            overflow: hidden;
        }

        .trust-avatars .trust-avatar:first-child { margin-left: 0; }

        .trust-info { font-size: 0.9rem; }
        .trust-count { font-weight: 700; color: var(--gold); }
        .trust-label { color: var(--text-muted); font-size: 0.82rem; }

        .trust-divider {
            width: 1px;
            height: 36px;
            background: var(--border);
        }

        .trust-rating { display: flex; align-items: center; gap: 6px; }
        .stars-row { display: flex; gap: 2px; }
        .stars-row .material-symbols-rounded { font-size: 1rem; color: #fbbf24; }
        .rating-text { font-weight: 700; color: var(--text-primary); font-size: 0.9rem; }
        .rating-sub  { color: var(--text-muted); font-size: 0.78rem; }

        /* HERO RIGHT - Book Visual */
        .hero-right {
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            animation: fadeSlideRight 1s 0.3s var(--transition) both;
        }

        .book-3d-scene {
            position: relative;
            width: 420px;
            height: 520px;
        }

        .glow-ring {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%,-50%);
            width: 380px;
            height: 380px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(232,185,126,0.15) 0%, transparent 70%);
            animation: pulse-ring 4s ease-in-out infinite;
        }

        .glow-ring-2 {
            width: 280px;
            height: 280px;
            animation-delay: -2s;
            background: radial-gradient(circle, rgba(167,139,250,0.1) 0%, transparent 70%);
        }

        @keyframes pulse-ring {
            0%,100% { transform: translate(-50%,-50%) scale(1); opacity:0.8; }
            50%      { transform: translate(-50%,-50%) scale(1.15); opacity:0.4; }
        }

        .floating-book-card {
            position: absolute;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
            backdrop-filter: blur(20px);
            padding: 1.2rem;
            box-shadow: var(--shadow-card);
            transition: all 0.4s var(--transition);
        }

        .floating-book-card:hover { transform: translateY(-8px) scale(1.03); border-color: var(--border-gold); }

        .fbc-main {
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 200px;
            z-index: 3;
            padding: 1.5rem;
        }

        .fbc-main:hover { transform: translate(-50%, calc(-50% - 10px)) scale(1.04); }

        .fbc-small-1 { top: 8%;  left: 0;   width: 145px; z-index: 2; animation: floatA 6s ease-in-out infinite; }
        .fbc-small-2 { bottom:12%; right: 0;  width: 145px; z-index: 2; animation: floatB 7s ease-in-out infinite; }
        .fbc-small-3 { top: 45%; right: -20px; width: 130px; z-index: 2; animation: floatC 5s ease-in-out infinite; }

        @keyframes floatA { 0%,100%{transform:translateY(0) rotate(-2deg)} 50%{transform:translateY(-15px) rotate(1deg)} }
        @keyframes floatB { 0%,100%{transform:translateY(0) rotate(2deg)}  50%{transform:translateY(-12px) rotate(-1deg)} }
        @keyframes floatC { 0%,100%{transform:translateY(0) rotate(-1deg)} 50%{transform:translateY(-10px) rotate(2deg)} }

        .fbc-cover {
            border-radius: 12px;
            height: 120px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            margin-bottom: 0.8rem;
            position: relative;
            overflow: hidden;
        }

        .fbc-main .fbc-cover { height: 150px; font-size: 3.5rem; }

        .fbc-cover-1  { background: linear-gradient(135deg, #1e1b4b 0%, #312e81 100%); }
        .fbc-cover-2  { background: linear-gradient(135deg, #064e3b 0%, #065f46 100%); }
        .fbc-cover-3  { background: linear-gradient(135deg, #7c2d12 0%, #92400e 100%); }
        .fbc-cover-4  { background: linear-gradient(135deg, #701a75 0%, #86198f 100%); }

        .fbc-cover::before {
            content: '';
            position: absolute;
            top: -30%;
            left: -30%;
            width: 70%;
            height: 70%;
            border-radius: 50%;
            background: rgba(255,255,255,0.08);
        }

        .fbc-title {
            font-size: 0.85rem;
            font-weight: 700;
            margin-bottom: 2px;
            color: var(--text-primary);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .fbc-main .fbc-title { font-size: 1rem; }

        .fbc-author {
            font-size: 0.75rem;
            color: var(--text-muted);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .fbc-price {
            margin-top: 0.5rem;
            font-weight: 700;
            color: var(--gold);
            font-size: 0.9rem;
        }

        .fbc-badge {
            position: absolute;
            top: 10px;
            right: 10px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            color: #1a0f00;
            font-size: 0.65rem;
            font-weight: 700;
            padding: 0.2rem 0.55rem;
            border-radius: var(--radius-pill);
        }

        /* Notification float pill */
        .notif-pill {
            position: absolute;
            bottom: 5%;
            left: -20px;
            background: rgba(20,20,30,0.9);
            border: 1px solid var(--border-gold);
            border-radius: var(--radius-pill);
            padding: 0.7rem 1.2rem;
            display: flex;
            align-items: center;
            gap: 10px;
            backdrop-filter: blur(20px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.4);
            animation: floatB 5s ease-in-out infinite;
            z-index: 5;
            white-space: nowrap;
        }

        .notif-icon {
            width: 32px;
            height: 32px;
            border-radius: 10px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1rem;
            flex-shrink: 0;
        }

        .notif-text { font-size: 0.8rem; }
        .notif-top  { font-weight: 600; color: var(--text-primary); }
        .notif-bot  { color: var(--text-muted); font-size: 0.72rem; }

        /* ============================================================
           SEARCH BAR SECTION
        ============================================================ */
        .search-section {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 3rem 5rem;
        }

        .search-wrapper {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            padding: 0.6rem 0.6rem 0.6rem 2rem;
            display: flex;
            align-items: center;
            gap: 1rem;
            backdrop-filter: blur(20px);
            transition: all 0.3s var(--transition);
        }

        .search-wrapper:focus-within {
            border-color: var(--border-gold);
            box-shadow: 0 0 0 4px rgba(232,185,126,0.08), var(--shadow-glow);
        }

        .search-icon .material-symbols-rounded {
            color: var(--text-muted);
            font-size: 1.4rem;
            transition: color 0.3s;
        }

        .search-wrapper:focus-within .search-icon .material-symbols-rounded {
            color: var(--gold);
        }

        .search-input {
            flex: 1;
            background: transparent;
            border: none;
            outline: none;
            color: var(--text-primary);
            font-size: 1rem;
            font-family: 'Inter', sans-serif;
        }

        .search-input::placeholder { color: var(--text-dim); }

        .search-divider {
            width: 1px;
            height: 30px;
            background: var(--border);
        }

        .search-filter {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 0.5rem 1.2rem;
            color: var(--text-muted);
            font-size: 0.9rem;
            cursor: pointer;
            transition: color 0.3s;
        }

        .search-filter:hover { color: var(--gold); }
        .search-filter .material-symbols-rounded { font-size: 1.2rem; }

        .btn-search {
            padding: 0.85rem 2rem;
            border-radius: 20px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            color: #1a0f00;
            font-size: 0.95rem;
            font-weight: 700;
            border: none;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s var(--transition);
            font-family: 'Inter', sans-serif;
        }

        .btn-search:hover {
            transform: translateY(-1px);
            box-shadow: 0 8px 25px var(--gold-glow);
        }

        .search-tags {
            display: flex;
            align-items: center;
            gap: 0.8rem;
            margin-top: 1.2rem;
            flex-wrap: wrap;
        }

        .tag-label { color: var(--text-dim); font-size: 0.85rem; }

        .search-tag {
            padding: 0.3rem 1rem;
            border-radius: var(--radius-pill);
            background: var(--bg-card);
            border: 1px solid var(--border);
            color: var(--text-muted);
            font-size: 0.83rem;
            cursor: pointer;
            transition: all 0.25s;
            text-decoration: none;
        }

        .search-tag:hover {
            border-color: var(--border-gold);
            color: var(--gold);
            background: rgba(232,185,126,0.06);
        }

        /* ============================================================
           STATS TICKER
        ============================================================ */
        .stats-ticker {
            background: linear-gradient(90deg,
                rgba(232,185,126,0.0) 0%,
                rgba(232,185,126,0.06) 20%,
                rgba(232,185,126,0.06) 80%,
                rgba(232,185,126,0.0) 100%);
            border-top: 1px solid var(--border);
            border-bottom: 1px solid var(--border);
            padding: 1.5rem 0;
            overflow: hidden;
            position: relative;
        }

        .ticker-track {
            display: flex;
            gap: 0;
            animation: ticker 30s linear infinite;
            white-space: nowrap;
        }

        @keyframes ticker {
            0%   { transform: translateX(0); }
            100% { transform: translateX(-50%); }
        }

        .ticker-item {
            display: inline-flex;
            align-items: center;
            gap: 1rem;
            padding: 0 3rem;
            flex-shrink: 0;
        }

        .ticker-num {
            font-family: 'Syne', sans-serif;
            font-size: 1.6rem;
            font-weight: 800;
            color: var(--gold);
        }

        .ticker-desc {
            font-size: 0.9rem;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .ticker-sep {
            color: var(--border-gold);
            font-size: 1.5rem;
            opacity: 0.5;
        }

        /* ============================================================
           CATEGORIES
        ============================================================ */
        .section-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 6rem 3rem;
        }

        .section-header {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            margin-bottom: 3rem;
        }

        .section-tag {
            font-size: 0.78rem;
            font-weight: 600;
            color: var(--gold);
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 0.7rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .section-tag::before {
            content: '';
            display: block;
            width: 20px;
            height: 2px;
            background: var(--gold);
            border-radius: 2px;
        }

        .section-title-h {
            font-family: 'Syne', sans-serif;
            font-size: clamp(1.8rem, 4vw, 2.8rem);
            font-weight: 800;
            letter-spacing: -0.03em;
            line-height: 1.1;
        }

        .link-see-all {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            color: var(--gold);
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 600;
            transition: gap 0.3s;
            padding-bottom: 0.5rem;
        }

        .link-see-all:hover { gap: 12px; color: var(--gold-light); }
        .link-see-all .material-symbols-rounded { font-size: 1.1rem; }

        .categories-grid {
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 1.2rem;
        }

        .cat-card {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 0.9rem;
            padding: 1.8rem 1rem;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
            cursor: pointer;
            transition: all 0.35s var(--transition);
            text-decoration: none;
            position: relative;
            overflow: hidden;
        }

        .cat-card::before {
            content: '';
            position: absolute;
            inset: 0;
            opacity: 0;
            transition: opacity 0.35s;
        }

        .cat-card:hover {
            transform: translateY(-6px);
            border-color: var(--border-gold);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3), 0 0 30px var(--gold-glow);
        }

        .cat-card:hover::before { opacity: 1; }

        .cat-icon-wrap {
            width: 58px;
            height: 58px;
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.7rem;
            transition: transform 0.35s var(--transition);
        }

        .cat-card:hover .cat-icon-wrap { transform: scale(1.1) rotate(5deg); }

        .ci-purple { background: rgba(167,139,250,0.15); color: var(--purple); }
        .ci-blue   { background: rgba(96,165,250,0.15);  color: var(--blue);   }
        .ci-gold   { background: rgba(232,185,126,0.15); color: var(--gold);   }
        .ci-teal   { background: rgba(52,211,153,0.15);  color: var(--teal);   }
        .ci-pink   { background: rgba(244,114,182,0.15); color: var(--pink);   }
        .ci-red    { background: rgba(248,113,113,0.15); color: var(--red);    }

        .cat-name {
            font-size: 0.88rem;
            font-weight: 600;
            color: var(--text-primary);
            text-align: center;
        }

        .cat-count {
            font-size: 0.75rem;
            color: var(--text-muted);
        }

        /* ============================================================
           FEATURED BOOKS
        ============================================================ */
        .books-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 1.8rem;
        }

        .book-card-v2 {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
            overflow: hidden;
            transition: all 0.4s var(--transition);
            cursor: pointer;
            position: relative;
            text-decoration: none;
            display: block;
        }

        .book-card-v2:hover {
            transform: translateY(-10px);
            border-color: var(--border-gold);
            box-shadow: 0 30px 60px rgba(0,0,0,0.4), 0 0 40px var(--gold-glow);
        }

        .bc2-cover {
            height: 220px;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 4rem;
            overflow: hidden;
        }

        .bc2-cover::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 60%;
            background: linear-gradient(to top, var(--bg-deep), transparent);
        }

        .bc2-grad-1 { background: linear-gradient(135deg, #0f0c29 0%, #302b63 50%, #24243e 100%); }
        .bc2-grad-2 { background: linear-gradient(135deg, #1a1a2e 0%, #16213e 40%, #0f3460 100%); }
        .bc2-grad-3 { background: linear-gradient(135deg, #2d1b69 0%, #11998e 100%); }
        .bc2-grad-4 { background: linear-gradient(135deg, #3d0000 0%, #8b0000 50%, #c0392b 100%); }
        .bc2-grad-5 { background: linear-gradient(135deg, #0d1b2a 0%, #1b2838 50%, #2a475e 100%); }
        .bc2-grad-6 { background: linear-gradient(135deg, #004d00 0%, #006600 50%, #1a7a1a 100%); }
        .bc2-grad-7 { background: linear-gradient(135deg, #4a0e4e 0%, #7b1f7f 50%, #9c27b0 100%); }
        .bc2-grad-8 { background: linear-gradient(135deg, #1a0000 0%, #4d1a00 50%, #8b3d00 100%); }

        .bc2-ribbon {
            position: absolute;
            top: 14px;
            left: 14px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            color: #1a0f00;
            font-size: 0.65rem;
            font-weight: 800;
            padding: 0.22rem 0.7rem;
            border-radius: var(--radius-pill);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            z-index: 2;
        }

        .bc2-wishlist {
            position: absolute;
            top: 10px;
            right: 10px;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: rgba(0,0,0,0.4);
            border: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 2;
            transition: all 0.3s;
            backdrop-filter: blur(10px);
        }

        .bc2-wishlist .material-symbols-rounded { font-size: 1rem; color: var(--text-muted); }
        .bc2-wishlist:hover { background: rgba(232,185,126,0.2); border-color: var(--border-gold); }
        .bc2-wishlist:hover .material-symbols-rounded { color: var(--gold); }

        .bc2-body {
            padding: 1.4rem;
        }

        .bc2-genre {
            font-size: 0.72rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: var(--gold);
            margin-bottom: 0.5rem;
        }

        .bc2-title {
            font-size: 1.05rem;
            font-weight: 700;
            margin-bottom: 0.35rem;
            color: var(--text-primary);
            line-height: 1.3;
        }

        .bc2-author {
            font-size: 0.82rem;
            color: var(--text-muted);
            margin-bottom: 1rem;
        }

        .bc2-meta {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1rem;
        }

        .bc2-stars {
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .bc2-stars .material-symbols-rounded { font-size: 0.9rem; color: #fbbf24; }
        .bc2-stars .star-count { font-size: 0.78rem; color: var(--text-muted); margin-left: 4px; }

        .bc2-duration {
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 0.78rem;
            color: var(--text-dim);
        }

        .bc2-duration .material-symbols-rounded { font-size: 0.9rem; }

        .bc2-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .bc2-price {
            font-size: 1.2rem;
            font-weight: 800;
            color: var(--gold);
        }

        .bc2-price-old {
            font-size: 0.82rem;
            color: var(--text-dim);
            text-decoration: line-through;
            margin-left: 6px;
        }

        .btn-bc2-add {
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 0.5rem 1rem;
            border-radius: var(--radius-pill);
            background: rgba(232,185,126,0.1);
            border: 1px solid var(--border-gold);
            color: var(--gold);
            font-size: 0.82rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Inter', sans-serif;
        }

        .btn-bc2-add:hover {
            background: var(--gold);
            color: #1a0f00;
        }

        .btn-bc2-add .material-symbols-rounded { font-size: 1rem; }

        /* ============================================================
           TRENDING / BESTSELLERS STRIP
        ============================================================ */
        .trending-section {
            background: linear-gradient(180deg, transparent 0%, rgba(232,185,126,0.03) 50%, transparent 100%);
            border-top: 1px solid var(--border);
            border-bottom: 1px solid var(--border);
        }

        .trending-inner {
            max-width: 1400px;
            margin: 0 auto;
            padding: 5rem 3rem;
        }

        .trending-list { display: flex; flex-direction: column; gap: 1rem; }

        .trending-item {
            display: flex;
            align-items: center;
            gap: 1.8rem;
            padding: 1.4rem 1.8rem;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 20px;
            transition: all 0.3s var(--transition);
            cursor: pointer;
            text-decoration: none;
        }

        .trending-item:hover {
            border-color: var(--border-gold);
            transform: translateX(8px);
            background: var(--bg-card-h);
        }

        .trending-rank {
            font-family: 'Syne', sans-serif;
            font-size: 1.8rem;
            font-weight: 800;
            min-width: 50px;
            color: var(--text-dim);
        }

        .trending-item:nth-child(1) .trending-rank { color: var(--gold); }
        .trending-item:nth-child(2) .trending-rank { color: rgba(192,192,192,0.7); }
        .trending-item:nth-child(3) .trending-rank { color: rgba(205,127,50,0.7); }

        .trending-thumb {
            width: 58px;
            height: 72px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            flex-shrink: 0;
        }

        .trending-info { flex: 1; min-width: 0; }

        .trending-title {
            font-weight: 700;
            font-size: 1rem;
            margin-bottom: 0.25rem;
            color: var(--text-primary);
        }

        .trending-author { font-size: 0.85rem; color: var(--text-muted); }

        .trending-genre {
            padding: 0.2rem 0.8rem;
            border-radius: var(--radius-pill);
            font-size: 0.72rem;
            font-weight: 600;
            border: 1px solid;
        }

        .g-sci-fi    { background: rgba(96,165,250,0.1);  border-color: rgba(96,165,250,0.3);  color: var(--blue);   }
        .g-self-help { background: rgba(52,211,153,0.1);  border-color: rgba(52,211,153,0.3);  color: var(--teal);   }
        .g-fiction   { background: rgba(167,139,250,0.1); border-color: rgba(167,139,250,0.3); color: var(--purple); }
        .g-thriller  { background: rgba(248,113,113,0.1); border-color: rgba(248,113,113,0.3); color: var(--red);    }
        .g-memoir    { background: rgba(244,114,182,0.1); border-color: rgba(244,114,182,0.3); color: var(--pink);   }

        .trending-price {
            font-size: 1.1rem;
            font-weight: 800;
            color: var(--gold);
            text-align: right;
        }

        .trending-change {
            font-size: 0.75rem;
            color: var(--teal);
            display: flex;
            align-items: center;
            gap: 2px;
        }

        .trending-change .material-symbols-rounded { font-size: 0.85rem; }

        /* ============================================================
           TESTIMONIALS
        ============================================================ */
        .testimonials-section {
            max-width: 1400px;
            margin: 0 auto;
            padding: 6rem 3rem;
        }

        .testimonials-grid {
            display: grid;
            grid-template-columns: 1.5fr 1fr 1fr;
            gap: 1.5rem;
        }

        .testi-card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
            padding: 2rem;
            transition: all 0.35s var(--transition);
            position: relative;
            overflow: hidden;
        }

        .testi-card::before {
            content: '"';
            position: absolute;
            top: -20px;
            right: 20px;
            font-size: 8rem;
            font-family: 'Syne', sans-serif;
            font-weight: 800;
            color: rgba(232,185,126,0.06);
            line-height: 1;
            pointer-events: none;
        }

        .testi-card:hover {
            border-color: var(--border-gold);
            transform: translateY(-5px);
            box-shadow: var(--shadow-card);
        }

        .testi-card-featured {
            grid-row: span 2;
            background: linear-gradient(135deg,
                rgba(232,185,126,0.08) 0%,
                rgba(232,185,126,0.03) 100%);
            border-color: var(--border-gold);
        }

        .testi-stars { display: flex; gap: 4px; margin-bottom: 1.2rem; }
        .testi-stars .material-symbols-rounded { font-size: 1rem; color: #fbbf24; }

        .testi-text {
            font-size: 1rem;
            color: var(--text-muted);
            line-height: 1.75;
            margin-bottom: 1.5rem;
        }

        .testi-card-featured .testi-text { font-size: 1.15rem; }

        .testi-user {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .testi-avatar {
            width: 42px;
            height: 42px;
            border-radius: 14px;
            background: linear-gradient(135deg, #2a2a3e, #1a1a2e);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.4rem;
            border: 1px solid var(--border-gold);
        }

        .testi-name   { font-weight: 700; font-size: 0.9rem; }
        .testi-handle { font-size: 0.78rem; color: var(--text-dim); }

        .testi-verified {
            margin-left: auto;
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 0.72rem;
            color: var(--teal);
        }

        .testi-verified .material-symbols-rounded { font-size: 0.9rem; }

        /* ============================================================
           PRICING / CTA SECTION
        ============================================================ */
        .cta-section {
            max-width: 1400px;
            margin: 0 auto 0;
            padding: 0 3rem 8rem;
        }

        .cta-card {
            background: linear-gradient(135deg,
                rgba(232,185,126,0.12) 0%,
                rgba(180,136,90,0.06) 50%,
                rgba(130,90,50,0.08) 100%);
            border: 1px solid var(--border-gold);
            border-radius: 50px;
            padding: 5rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .cta-card::before {
            content: '';
            position: absolute;
            top: -100px;
            left: 50%;
            transform: translateX(-50%);
            width: 600px;
            height: 300px;
            background: radial-gradient(ellipse, rgba(232,185,126,0.15) 0%, transparent 70%);
            pointer-events: none;
        }

        .cta-eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 0.4rem 1.2rem;
            border-radius: var(--radius-pill);
            background: rgba(232,185,126,0.1);
            border: 1px solid var(--border-gold);
            font-size: 0.8rem;
            font-weight: 600;
            color: var(--gold);
            text-transform: uppercase;
            letter-spacing: 1.5px;
            margin-bottom: 2rem;
        }

        .cta-title {
            font-family: 'Syne', sans-serif;
            font-size: clamp(2.5rem, 6vw, 4rem);
            font-weight: 800;
            letter-spacing: -0.03em;
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, #fff 0%, var(--gold) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .cta-sub {
            font-size: 1.1rem;
            color: var(--text-muted);
            max-width: 560px;
            margin: 0 auto 3rem;
            line-height: 1.7;
        }

        .cta-actions {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1.2rem;
            flex-wrap: wrap;
        }

        .btn-cta-main {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 1.1rem 2.8rem;
            border-radius: var(--radius-pill);
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            color: #1a0f00;
            font-size: 1.05rem;
            font-weight: 700;
            text-decoration: none;
            transition: all 0.35s var(--transition);
            box-shadow: 0 10px 40px var(--gold-glow);
            font-family: 'Inter', sans-serif;
        }

        .btn-cta-main:hover {
            transform: translateY(-3px);
            box-shadow: 0 20px 60px rgba(232,185,126,0.5);
            color: #1a0f00;
        }

        .cta-note {
            margin-top: 1.5rem;
            font-size: 0.82rem;
            color: var(--text-dim);
        }

        .perks-row {
            display: flex;
            justify-content: center;
            gap: 3rem;
            margin: 3rem 0;
            flex-wrap: wrap;
        }

        .perk-item {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 0.9rem;
            color: var(--text-muted);
        }

        .perk-item .material-symbols-rounded {
            font-size: 1.2rem;
            color: var(--teal);
        }

        /* ============================================================
           PORTAL CARDS (Login/Signup/Admin)
        ============================================================ */
        .portals-section {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 3rem 8rem;
        }

        .portals-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 1.8rem;
        }

        .portal-card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            padding: 2.5rem;
            text-decoration: none;
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
            transition: all 0.4s var(--transition);
            position: relative;
            overflow: hidden;
        }

        .portal-card::after {
            content: '';
            position: absolute;
            inset: 0;
            opacity: 0;
            transition: opacity 0.4s;
            border-radius: inherit;
        }

        .portal-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-card);
        }

        .portal-card:hover::after { opacity: 1; }

        .pc-purple { }
        .pc-purple:hover { border-color: rgba(167,139,250,0.4); }
        .pc-purple::after { background: radial-gradient(circle at top left, rgba(167,139,250,0.06) 0%, transparent 60%); }

        .pc-pink { }
        .pc-pink:hover { border-color: rgba(244,114,182,0.4); }
        .pc-pink::after { background: radial-gradient(circle at top left, rgba(244,114,182,0.06) 0%, transparent 60%); }

        .pc-red { }
        .pc-red:hover { border-color: rgba(248,113,113,0.4); }
        .pc-red::after { background: radial-gradient(circle at top left, rgba(248,113,113,0.06) 0%, transparent 60%); }

        .portal-icon-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .portal-icon {
            width: 60px;
            height: 60px;
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .portal-icon .material-symbols-rounded { font-size: 1.8rem; }

        .pi-purple { background: rgba(167,139,250,0.15); color: var(--purple); }
        .pi-pink   { background: rgba(244,114,182,0.15); color: var(--pink);   }
        .pi-red    { background: rgba(248,113,113,0.15); color: var(--red);    }

        .portal-arrow {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: var(--bg-card-h);
            border: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s var(--transition);
        }

        .portal-arrow .material-symbols-rounded { font-size: 1rem; color: var(--text-muted); }

        .portal-card:hover .portal-arrow {
            transform: translate(4px, -4px);
            border-color: var(--border-gold);
        }

        .portal-card:hover .portal-arrow .material-symbols-rounded { color: var(--gold); }

        .portal-title {
            font-family: 'Syne', sans-serif;
            font-size: 1.6rem;
            font-weight: 800;
            letter-spacing: -0.02em;
            color: var(--text-primary);
        }

        .portal-desc { font-size: 0.92rem; color: var(--text-muted); line-height: 1.65; }

        .portal-features {
            display: flex;
            flex-wrap: wrap;
            gap: 0.6rem;
            margin-top: 0.5rem;
        }

        .pf-tag {
            padding: 0.25rem 0.8rem;
            border-radius: var(--radius-pill);
            font-size: 0.75rem;
            font-weight: 600;
            background: var(--bg-card-h);
            border: 1px solid var(--border);
            color: var(--text-muted);
        }

        .portal-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 0.85rem 1.8rem;
            border-radius: var(--radius-pill);
            font-size: 0.9rem;
            font-weight: 700;
            transition: all 0.3s var(--transition);
            border: 1px solid;
            align-self: flex-start;
            font-family: 'Inter', sans-serif;
        }

        .pb-purple { background: rgba(167,139,250,0.1); border-color: rgba(167,139,250,0.3); color: var(--purple); }
        .pb-purple:hover { background: var(--purple); color: #fff; border-color: var(--purple); box-shadow: 0 8px 25px rgba(167,139,250,0.3); }

        .pb-pink { background: rgba(244,114,182,0.1); border-color: rgba(244,114,182,0.3); color: var(--pink); }
        .pb-pink:hover { background: var(--pink); color: #fff; border-color: var(--pink); box-shadow: 0 8px 25px rgba(244,114,182,0.3); }

        .pb-red { background: rgba(248,113,113,0.1); border-color: rgba(248,113,113,0.3); color: var(--red); }
        .pb-red:hover { background: var(--red); color: #fff; border-color: var(--red); box-shadow: 0 8px 25px rgba(248,113,113,0.3); }

        /* ============================================================
           QUOTE SECTION
        ============================================================ */
        .quote-band {
            border-top: 1px solid var(--border);
            border-bottom: 1px solid var(--border);
            padding: 5rem 3rem;
            text-align: center;
            background: linear-gradient(180deg, transparent, rgba(232,185,126,0.02), transparent);
        }

        .quote-mark {
            font-family: 'Syne', sans-serif;
            font-size: 7rem;
            font-weight: 800;
            color: rgba(232,185,126,0.12);
            line-height: 0.6;
            margin-bottom: 1.5rem;
            display: block;
        }

        .quote-body {
            font-family: 'Syne', sans-serif;
            font-size: clamp(1.4rem, 4vw, 2.2rem);
            font-weight: 600;
            max-width: 900px;
            margin: 0 auto 1.5rem;
            color: var(--text-primary);
            line-height: 1.4;
            letter-spacing: -0.02em;
        }

        .quote-by {
            color: var(--gold);
            font-size: 1rem;
            font-weight: 600;
        }

        /* ============================================================
           FOOTER
        ============================================================ */
        .footer {
            background: rgba(0,0,0,0.4);
            border-top: 1px solid var(--border);
        }

        .footer-inner {
            max-width: 1400px;
            margin: 0 auto;
            padding: 5rem 3rem 3rem;
        }

        .footer-top {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr;
            gap: 4rem;
            margin-bottom: 4rem;
        }

        .footer-brand-blurb {
            font-size: 0.92rem;
            color: var(--text-muted);
            line-height: 1.75;
            margin: 1.2rem 0 2rem;
            max-width: 300px;
        }

        .footer-socials {
            display: flex;
            gap: 0.8rem;
        }

        .social-btn {
            width: 40px;
            height: 40px;
            border-radius: 12px;
            background: var(--bg-card);
            border: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-muted);
            text-decoration: none;
            transition: all 0.3s;
            font-size: 0.9rem;
        }

        .social-btn:hover {
            border-color: var(--border-gold);
            color: var(--gold);
            background: rgba(232,185,126,0.08);
            transform: translateY(-3px);
        }

        .footer-col-title {
            font-weight: 700;
            font-size: 0.9rem;
            color: var(--text-primary);
            margin-bottom: 1.5rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .footer-links {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 0.85rem;
        }

        .footer-links a {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.9rem;
            transition: color 0.25s;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .footer-links a:hover { color: var(--gold); }

        .footer-bottom {
            border-top: 1px solid var(--border);
            padding-top: 2rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .footer-copy {
            font-size: 0.85rem;
            color: var(--text-dim);
        }

        .footer-legal {
            display: flex;
            gap: 2rem;
        }

        .footer-legal a {
            font-size: 0.85rem;
            color: var(--text-dim);
            text-decoration: none;
            transition: color 0.25s;
        }

        .footer-legal a:hover { color: var(--gold); }

        /* ============================================================
           ANIMATIONS
        ============================================================ */
        @keyframes fadeSlideUp {
            from { opacity: 0; transform: translateY(30px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeSlideRight {
            from { opacity: 0; transform: translateX(40px); }
            to   { opacity: 1; transform: translateX(0); }
        }

        .reveal {
            opacity: 0;
            transform: translateY(30px);
            transition: opacity 0.7s var(--transition), transform 0.7s var(--transition);
        }

        .reveal.visible {
            opacity: 1;
            transform: translateY(0);
        }

        .reveal-delay-1 { transition-delay: 0.1s; }
        .reveal-delay-2 { transition-delay: 0.2s; }
        .reveal-delay-3 { transition-delay: 0.3s; }
        .reveal-delay-4 { transition-delay: 0.4s; }

        /* ============================================================
           MOBILE RESPONSIVE
        ============================================================ */
        @media (max-width: 1200px) {
            .categories-grid { grid-template-columns: repeat(3, 1fr); }
            .books-grid { grid-template-columns: repeat(3, 1fr); }
            .testimonials-grid { grid-template-columns: 1fr 1fr; }
            .testi-card-featured { grid-row: auto; }
            .footer-top { grid-template-columns: 1fr 1fr; }
            .hero { grid-template-columns: 1fr; min-height: auto; padding-top: 3rem; }
            .hero-right { display: none; }
        }

        @media (max-width: 900px) {
            .navbar { padding: 1rem 1.5rem; }
            .nav-links { display: none; }
            .hamburger { display: flex; }
            .section-container, .testimonials-section,
            .cta-section, .portals-section, .trending-inner,
            .search-section, .hero { padding-left: 1.5rem; padding-right: 1.5rem; }
            .categories-grid { grid-template-columns: repeat(3, 1fr); }
            .books-grid { grid-template-columns: repeat(2, 1fr); }
            .portals-grid { grid-template-columns: 1fr; }
            .testimonials-grid { grid-template-columns: 1fr; }
            .footer-top { grid-template-columns: 1fr 1fr; gap: 2rem; }
            .cta-card { padding: 3rem 2rem; border-radius: 30px; }
        }

        @media (max-width: 600px) {
            .categories-grid { grid-template-columns: repeat(2, 1fr); }
            .books-grid { grid-template-columns: 1fr; }
            .search-wrapper { flex-wrap: wrap; padding: 0.8rem; }
            .search-divider, .search-filter { display: none; }
            .search-input { width: 100%; }
            .btn-search { width: 100%; justify-content: center; }
            .footer-top { grid-template-columns: 1fr; }
            .footer-bottom { flex-direction: column; text-align: center; }
            .perks-row { flex-direction: column; align-items: center; gap: 1rem; }
        }

        /* ============================================================
           UTILITY
        ============================================================ */
        .mt-auto { margin-top: auto; }
        .d-flex  { display: flex; }
        .ai-center { align-items: center; }
        .gap-1   { gap: 0.5rem; }
    </style>
</head>
<body>
    <!-- Background layers -->
    <div class="bg-mesh"></div>
    <canvas id="particle-canvas"></canvas>

    <form id="form1" runat="server">

        <!-- ============================================================
             NAVBAR
        ============================================================ -->
        <nav class="navbar" id="mainNav">
            <a href="Home.aspx" class="nav-brand">
                <div class="nav-logo-ring">
                    <span class="material-symbols-rounded">auto_stories</span>
                </div>
                <span class="nav-brand-name">Audible</span>
            </a>

            <ul class="nav-links">
                <li><a href="User/Books.aspx">Browse</a></li>
                <li><a href="#">Audiobooks</a></li>
                <li><a href="#">Podcasts</a></li>
                <li><a href="#">Pricing</a></li>
                <li><a href="#">Gift Cards</a></li>
            </ul>

            <div class="nav-actions">
                <a href="User/Login.aspx" class="btn-nav-login">Log In</a>
                <a href="User/Signup.aspx" class="btn-nav-signup">Start Free Trial</a>
                <div class="hamburger" id="hamburger">
                    <span></span><span></span><span></span>
                </div>
            </div>
        </nav>

        <!-- ============================================================
             HERO
        ============================================================ -->
        <section class="hero">
            <div class="hero-left">
                <div class="hero-eyebrow">
                    <span class="eyebrow-dot"></span>
                    #1 Premium Digital Library
                </div>

                <h1 class="hero-title">
                    <span class="line-plain">Discover Your</span>
                    <span class="line-grad">Next Great</span>
                    <span class="line-outline">Story.</span>
                </h1>

                <p class="hero-sub">
                    Immerse yourself in over 50,000 audiobooks, e-books, and exclusive podcasts.
                    Listen anywhere, anytime — on any device.
                </p>

                <div class="hero-cta-group">
                    <a href="User/Signup.aspx" class="btn-primary-glow">
                        <span class="material-symbols-rounded">play_circle</span>
                        Start Free Trial
                    </a>
                    <a href="User/Books.aspx" class="btn-ghost">
                        <span class="material-symbols-rounded">explore</span>
                        Explore Library
                    </a>
                </div>

                <div class="hero-trust">
                    <div class="trust-avatars">
                        <div class="trust-avatar">👤</div>
                        <div class="trust-avatar">🧑</div>
                        <div class="trust-avatar">👩</div>
                        <div class="trust-avatar">🧔</div>
                    </div>
                    <div class="trust-info">
                        <div class="trust-count">2M+ Readers</div>
                        <div class="trust-label">globally trust Audible</div>
                    </div>
                    <div class="trust-divider"></div>
                    <div class="trust-rating">
                        <div>
                            <div class="stars-row">
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                            </div>
                            <div style="display:flex;align-items:baseline;gap:4px;margin-top:2px">
                                <span class="rating-text">4.8</span>
                                <span class="rating-sub">App Store</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="hero-right">
                <div class="book-3d-scene">
                    <div class="glow-ring"></div>
                    <div class="glow-ring glow-ring-2"></div>

                    <!-- Main featured card -->
                    <div class="floating-book-card fbc-main">
                        <div class="fbc-cover fbc-cover-1">📚</div>
                        <div class="fbc-badge">★ Editor's Pick</div>
                        <div class="fbc-title">The Midnight Library</div>
                        <div class="fbc-author">Matt Haig</div>
                        <div class="fbc-price">$24.99</div>
                    </div>

                    <!-- Small cards floating around -->
                    <div class="floating-book-card fbc-small-1">
                        <div class="fbc-cover fbc-cover-2">🎧</div>
                        <div class="fbc-title">Atomic Habits</div>
                        <div class="fbc-author">James Clear</div>
                        <div class="fbc-price">$19.99</div>
                    </div>

                    <div class="floating-book-card fbc-small-2">
                        <div class="fbc-cover fbc-cover-3">🚀</div>
                        <div class="fbc-title">Project Hail Mary</div>
                        <div class="fbc-author">Andy Weir</div>
                        <div class="fbc-price">$27.99</div>
                    </div>

                    <div class="floating-book-card fbc-small-3">
                        <div class="fbc-cover fbc-cover-4">🌸</div>
                        <div class="fbc-title">Becoming</div>
                        <div class="fbc-author">M. Obama</div>
                        <div class="fbc-price">$29.99</div>
                    </div>

                    <!-- Notification pill -->
                    <div class="notif-pill">
                        <div class="notif-icon">🔥</div>
                        <div class="notif-text">
                            <div class="notif-top">New arrivals today</div>
                            <div class="notif-bot">47 books added this week</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- ============================================================
             SEARCH
        ============================================================ -->
        <section class="search-section reveal">
            <div class="search-wrapper">
                <div class="search-icon">
                    <span class="material-symbols-rounded">search</span>
                </div>
                <input class="search-input" type="text" placeholder="Search by title, author, narrator, genre…" />
                <div class="search-divider"></div>
                <div class="search-filter">
                    <span class="material-symbols-rounded">tune</span>
                    Filters
                </div>
                <button class="btn-search" type="button">
                    <span class="material-symbols-rounded">search</span>
                    Search
                </button>
            </div>
            <div class="search-tags">
                <span class="tag-label">Popular:</span>
                <a href="#" class="search-tag">Atomic Habits</a>
                <a href="#" class="search-tag">Sci-Fi</a>
                <a href="#" class="search-tag">Self Development</a>
                <a href="#" class="search-tag">Mystery</a>
                <a href="#" class="search-tag">True Crime</a>
                <a href="#" class="search-tag">Fantasy</a>
            </div>
        </section>

        <!-- ============================================================
             STATS TICKER
        ============================================================ -->
        <div class="stats-ticker">
            <div class="ticker-track" id="tickerTrack">
                <div class="ticker-item">
                    <span class="ticker-num" data-target="50000">100+</span>
                    <span class="ticker-desc">Audiobooks</span>
                </div>
                <span class="ticker-sep">✦</span>
                <div class="ticker-item">
                    <span class="ticker-num" data-target="2000000">1000+</span>
                    <span class="ticker-desc">Active Listeners</span>
                </div>
                <span class="ticker-sep">✦</span>
                <div class="ticker-item">
                    <span class="ticker-num" data-target="150">0</span>
                    <span class="ticker-desc">Countries</span>
                </div>
                <span class="ticker-sep">✦</span>
                <div class="ticker-item">
                    <span class="ticker-num">4.8★</span>
                    <span class="ticker-desc">App Rating</span>
                </div>
                <span class="ticker-sep">✦</span>
                <div class="ticker-item">
                    <span class="ticker-num" data-target="99">100</span>
                    <span class="ticker-desc">% Satisfaction</span>
                </div>
                <span class="ticker-sep">✦</span>
                <!-- Duplicate for seamless loop -->
                <div class="ticker-item">
                    <span class="ticker-num">50K+</span>
                    <span class="ticker-desc">Audiobooks</span>
                </div>
                <span class="ticker-sep">✦</span>
                <div class="ticker-item">
                    <span class="ticker-num">2M+</span>
                    <span class="ticker-desc">Active Listeners</span>
                </div>
                <span class="ticker-sep">✦</span>
                <div class="ticker-item">
                    <span class="ticker-num">150+</span>
                    <span class="ticker-desc">Countries</span>
                </div>
                <span class="ticker-sep">✦</span>
                <div class="ticker-item">
                    <span class="ticker-num">4.8★</span>
                    <span class="ticker-desc">App Rating</span>
                </div>
                <span class="ticker-sep">✦</span>
                <div class="ticker-item">
                    <span class="ticker-num">99%</span>
                    <span class="ticker-desc">Satisfaction</span>
                </div>
                <span class="ticker-sep">✦</span>
            </div>
        </div>

        <!-- ============================================================
             CATEGORIES
        ============================================================ -->
        <section class="section-container">
            <div class="section-header reveal">
                <div>
                    <div class="section-tag">Explore Genres</div>
                    <h2 class="section-title-h">Browse by Category</h2>
                </div>
                <a href="User/Books.aspx" class="link-see-all">
                    View All <span class="material-symbols-rounded">arrow_forward</span>
                </a>
            </div>

            <div class="categories-grid">
                <a href="#" class="cat-card reveal reveal-delay-1">
                    <div class="cat-icon-wrap ci-blue">
                        <span class="material-symbols-rounded">rocket_launch</span>
                    </div>
                    <div class="cat-name">Science Fiction</div>
                    <div class="cat-count">4,820 titles</div>
                </a>
                <a href="#" class="cat-card reveal reveal-delay-2">
                    <div class="cat-icon-wrap ci-purple">
                        <span class="material-symbols-rounded">psychology</span>
                    </div>
                    <div class="cat-name">Self Development</div>
                    <div class="cat-count">7,340 titles</div>
                </a>
                <a href="#" class="cat-card reveal reveal-delay-3">
                    <div class="cat-icon-wrap ci-red">
                        <span class="material-symbols-rounded">detective</span>
                    </div>
                    <div class="cat-name">Mystery & Thriller</div>
                    <div class="cat-count">5,210 titles</div>
                </a>
                <a href="#" class="cat-card reveal reveal-delay-1">
                    <div class="cat-icon-wrap ci-gold">
                        <span class="material-symbols-rounded">auto_stories</span>
                    </div>
                    <div class="cat-name">Classic Fiction</div>
                    <div class="cat-count">3,980 titles</div>
                </a>
                <a href="#" class="cat-card reveal reveal-delay-2">
                    <div class="cat-icon-wrap ci-teal">
                        <span class="material-symbols-rounded">eco</span>
                    </div>
                    <div class="cat-name">Nature & Science</div>
                    <div class="cat-count">2,660 titles</div>
                </a>
                <a href="#" class="cat-card reveal reveal-delay-3">
                    <div class="cat-icon-wrap ci-pink">
                        <span class="material-symbols-rounded">favorite</span>
                    </div>
                    <div class="cat-name">Romance</div>
                    <div class="cat-count">6,100 titles</div>
                </a>
            </div>
        </section>

        <!-- ============================================================
             FEATURED BOOKS GRID
        ============================================================ -->
        <section class="section-container" style="padding-top:0">
            <div class="section-header reveal">
                <div>
                    <div class="section-tag">Handpicked For You</div>
                    <h2 class="section-title-h">Featured This Week</h2>
                </div>
                <a href="User/Books.aspx" class="link-see-all">
                    See All Books <span class="material-symbols-rounded">arrow_forward</span>
                </a>
            </div>

            <div class="books-grid">
                <!-- Card 1 -->
                <a href="User/Books.aspx" class="book-card-v2 reveal reveal-delay-1">
                    <div class="bc2-cover bc2-grad-1">📚
                        <span class="bc2-ribbon">Bestseller</span>
                        <div class="bc2-wishlist"><span class="material-symbols-rounded">favorite</span></div>
                    </div>
                    <div class="bc2-body">
                        <div class="bc2-genre">Literary Fiction</div>
                        <div class="bc2-title">The Midnight Library</div>
                        <div class="bc2-author">Matt Haig</div>
                        <div class="bc2-meta">
                            <div class="bc2-stars">
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star_half</span>
                                <span class="star-count">(12.4k)</span>
                            </div>
                            <div class="bc2-duration">
                                <span class="material-symbols-rounded">schedule</span>8h 50m
                            </div>
                        </div>
                        <div class="bc2-footer">
                            <div>
                                <span class="bc2-price">$24.99</span>
                                <span class="bc2-price-old">$34.99</span>
                            </div>
                            <button class="btn-bc2-add">
                                <span class="material-symbols-rounded">add_shopping_cart</span> Add
                            </button>
                        </div>
                    </div>
                </a>

                <!-- Card 2 -->
                <a href="User/Books.aspx" class="book-card-v2 reveal reveal-delay-2">
                    <div class="bc2-cover bc2-grad-2">🎧
                        <span class="bc2-ribbon">Top Rated</span>
                        <div class="bc2-wishlist"><span class="material-symbols-rounded">favorite</span></div>
                    </div>
                    <div class="bc2-body">
                        <div class="bc2-genre">Self Help</div>
                        <div class="bc2-title">Atomic Habits</div>
                        <div class="bc2-author">James Clear</div>
                        <div class="bc2-meta">
                            <div class="bc2-stars">
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="star-count">(28.1k)</span>
                            </div>
                            <div class="bc2-duration">
                                <span class="material-symbols-rounded">schedule</span>5h 35m
                            </div>
                        </div>
                        <div class="bc2-footer">
                            <div>
                                <span class="bc2-price">$19.99</span>
                                <span class="bc2-price-old">$29.99</span>
                            </div>
                            <button class="btn-bc2-add">
                                <span class="material-symbols-rounded">add_shopping_cart</span> Add
                            </button>
                        </div>
                    </div>
                </a>

                <!-- Card 3 -->
                <a href="User/Books.aspx" class="book-card-v2 reveal reveal-delay-3">
                    <div class="bc2-cover bc2-grad-3">🚀
                        <span class="bc2-ribbon">New</span>
                        <div class="bc2-wishlist"><span class="material-symbols-rounded">favorite</span></div>
                    </div>
                    <div class="bc2-body">
                        <div class="bc2-genre">Science Fiction</div>
                        <div class="bc2-title">Project Hail Mary</div>
                        <div class="bc2-author">Andy Weir</div>
                        <div class="bc2-meta">
                            <div class="bc2-stars">
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star_border</span>
                                <span class="star-count">(9.7k)</span>
                            </div>
                            <div class="bc2-duration">
                                <span class="material-symbols-rounded">schedule</span>16h 10m
                            </div>
                        </div>
                        <div class="bc2-footer">
                            <div>
                                <span class="bc2-price">$27.99</span>
                                <span class="bc2-price-old">$38.99</span>
                            </div>
                            <button class="btn-bc2-add">
                                <span class="material-symbols-rounded">add_shopping_cart</span> Add
                            </button>
                        </div>
                    </div>
                </a>

                <!-- Card 4 -->
                <a href="User/Books.aspx" class="book-card-v2 reveal reveal-delay-4">
                    <div class="bc2-cover bc2-grad-4">🌸
                        <span class="bc2-ribbon">Award Winner</span>
                        <div class="bc2-wishlist"><span class="material-symbols-rounded">favorite</span></div>
                    </div>
                    <div class="bc2-body">
                        <div class="bc2-genre">Memoir</div>
                        <div class="bc2-title">Becoming</div>
                        <div class="bc2-author">Michelle Obama</div>
                        <div class="bc2-meta">
                            <div class="bc2-stars">
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="material-symbols-rounded">star</span>
                                <span class="star-count">(41.2k)</span>
                            </div>
                            <div class="bc2-duration">
                                <span class="material-symbols-rounded">schedule</span>19h 3m
                            </div>
                        </div>
                        <div class="bc2-footer">
                            <div>
                                <span class="bc2-price">$29.99</span>
                                <span class="bc2-price-old">$39.99</span>
                            </div>
                            <button class="btn-bc2-add">
                                <span class="material-symbols-rounded">add_shopping_cart</span> Add
                            </button>
                        </div>
                    </div>
                </a>
            </div>
        </section>

        <!-- ============================================================
             TRENDING / BESTSELLER LIST
        ============================================================ -->
        <div class="trending-section">
            <div class="trending-inner">
                <div class="section-header reveal">
                    <div>
                        <div class="section-tag">Charts</div>
                        <h2 class="section-title-h">Top Bestsellers</h2>
                    </div>
                    <a href="User/Books.aspx" class="link-see-all">
                        Full Chart <span class="material-symbols-rounded">arrow_forward</span>
                    </a>
                </div>

                <div class="trending-list">
                    <a href="User/Books.aspx" class="trending-item reveal">
                        <span class="trending-rank">01</span>
                        <div class="trending-thumb bc2-grad-2" style="border-radius:12px">🎧</div>
                        <div class="trending-info">
                            <div class="trending-title">Atomic Habits</div>
                            <div class="trending-author">James Clear · 5h 35m</div>
                        </div>
                        <span class="trending-genre g-self-help">Self Help</span>
                        <div style="text-align:right">
                            <div class="trending-price">$19.99</div>
                            <div class="trending-change"><span class="material-symbols-rounded">trending_up</span> +320 this week</div>
                        </div>
                    </a>

                    <a href="User/Books.aspx" class="trending-item reveal reveal-delay-1">
                        <span class="trending-rank">02</span>
                        <div class="trending-thumb bc2-grad-3" style="border-radius:12px">🚀</div>
                        <div class="trending-info">
                            <div class="trending-title">Project Hail Mary</div>
                            <div class="trending-author">Andy Weir · 16h 10m</div>
                        </div>
                        <span class="trending-genre g-sci-fi">Sci-Fi</span>
                        <div style="text-align:right">
                            <div class="trending-price">$27.99</div>
                            <div class="trending-change"><span class="material-symbols-rounded">trending_up</span> +215 this week</div>
                        </div>
                    </a>

                    <a href="User/Books.aspx" class="trending-item reveal reveal-delay-2">
                        <span class="trending-rank">03</span>
                        <div class="trending-thumb bc2-grad-1" style="border-radius:12px">📚</div>
                        <div class="trending-info">
                            <div class="trending-title">The Midnight Library</div>
                            <div class="trending-author">Matt Haig · 8h 50m</div>
                        </div>
                        <span class="trending-genre g-fiction">Fiction</span>
                        <div style="text-align:right">
                            <div class="trending-price">$24.99</div>
                            <div class="trending-change"><span class="material-symbols-rounded">trending_up</span> +198 this week</div>
                        </div>
                    </a>

                    <a href="User/Books.aspx" class="trending-item reveal reveal-delay-3">
                        <span class="trending-rank">04</span>
                        <div class="trending-thumb bc2-grad-4" style="border-radius:12px">🌸</div>
                        <div class="trending-info">
                            <div class="trending-title">Becoming</div>
                            <div class="trending-author">Michelle Obama · 19h 3m</div>
                        </div>
                        <span class="trending-genre g-memoir">Memoir</span>
                        <div style="text-align:right">
                            <div class="trending-price">$29.99</div>
                            <div class="trending-change"><span class="material-symbols-rounded">trending_up</span> +175 this week</div>
                        </div>
                    </a>

                    <a href="User/Books.aspx" class="trending-item reveal reveal-delay-4">
                        <span class="trending-rank">05</span>
                        <div class="trending-thumb bc2-grad-5" style="border-radius:12px">🔪</div>
                        <div class="trending-info">
                            <div class="trending-title">Gone Girl</div>
                            <div class="trending-author">Gillian Flynn · 11h 22m</div>
                        </div>
                        <span class="trending-genre g-thriller">Thriller</span>
                        <div style="text-align:right">
                            <div class="trending-price">$21.99</div>
                            <div class="trending-change"><span class="material-symbols-rounded">trending_up</span> +144 this week</div>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        <!-- ============================================================
             PORTAL CARDS (Login / Signup / Admin)
        ============================================================ -->
        <section class="portals-section">
            <div class="section-header reveal" style="margin-bottom:3rem">
                <div>
                    <div class="section-tag">Access</div>
                    <h2 class="section-title-h">Your Portal Awaits</h2>
                </div>
            </div>

            <div class="portals-grid">
                <!-- Login -->
                <a href="User/Login.aspx" class="portal-card pc-purple">
                    <div class="portal-icon-row">
                        <div class="portal-icon pi-purple">
                            <span class="material-symbols-rounded">login</span>
                        </div>
                        <div class="portal-arrow">
                            <span class="material-symbols-rounded">arrow_outward</span>
                        </div>
                    </div>
                    <div>
                        <div class="portal-title">Log In</div>
                        <div class="portal-desc" style="margin-top:0.6rem">
                            Welcome back! Access your library, continue listening,
                            and pick up right where you left off.
                        </div>
                    </div>
                    <div class="portal-features">
                        <span class="pf-tag">My Library</span>
                        <span class="pf-tag">Bookmarks</span>
                        <span class="pf-tag">History</span>
                        <span class="pf-tag">Wishlist</span>
                    </div>
                    <span class="portal-btn pb-purple">
                        <span class="material-symbols-rounded">login</span> Log In Now
                    </span>
                </a>

                <!-- Sign Up -->
                <a href="User/Signup.aspx" class="portal-card pc-pink">
                    <div class="portal-icon-row">
                        <div class="portal-icon pi-pink">
                            <span class="material-symbols-rounded">how_to_reg</span>
                        </div>
                        <div class="portal-arrow">
                            <span class="material-symbols-rounded">arrow_outward</span>
                        </div>
                    </div>
                    <div>
                        <div class="portal-title">Sign Up Free</div>
                        <div class="portal-desc" style="margin-top:0.6rem">
                            Join millions of book lovers. Get your first month free
                            with unlimited access to our entire library.
                        </div>
                    </div>
                    <div class="portal-features">
                        <span class="pf-tag">30-Day Free Trial</span>
                        <span class="pf-tag">50K+ Titles</span>
                        <span class="pf-tag">Offline Mode</span>
                    </div>
                    <span class="portal-btn pb-pink">
                        <span class="material-symbols-rounded">how_to_reg</span> Create Account
                    </span>
                </a>

                <!-- Admin -->
                <a href="Admin/AdminLogin.aspx" class="portal-card pc-red">
                    <div class="portal-icon-row">
                        <div class="portal-icon pi-red">
                            <span class="material-symbols-rounded">admin_panel_settings</span>
                        </div>
                        <div class="portal-arrow">
                            <span class="material-symbols-rounded">arrow_outward</span>
                        </div>
                    </div>
                    <div>
                        <div class="portal-title">Admin Portal</div>
                        <div class="portal-desc" style="margin-top:0.6rem">
                            Manage your store, add titles, configure pricing,
                            and monitor analytics from your secure dashboard.
                        </div>
                    </div>
                    <div class="portal-features">
                        <span class="pf-tag">Dashboard</span>
                        <span class="pf-tag">Inventory</span>
                        <span class="pf-tag">Analytics</span>
                        <span class="pf-tag">Users</span>
                    </div>
                    <span class="portal-btn pb-red">
                        <span class="material-symbols-rounded">admin_panel_settings</span> Admin Login
                    </span>
                </a>
            </div>
        </section>

        <!-- ============================================================
             TESTIMONIALS
        ============================================================ -->
        <section class="testimonials-section">
            <div class="section-header reveal">
                <div>
                    <div class="section-tag">Social Proof</div>
                    <h2 class="section-title-h">What Readers Say</h2>
                </div>
            </div>

            <div class="testimonials-grid">
                <!-- Featured testimonial -->
                <div class="testi-card testi-card-featured reveal">
                    <div class="testi-stars">
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                    </div>
                    <p class="testi-text">
                        "Audible completely transformed my commute. I've finished over 40 books
                        this year alone! The narration quality is exceptional and the catalogue
                        is genuinely unmatched. I can't imagine going back to any other platform.
                        The offline mode is a lifesaver on long flights."
                    </p>
                    <div class="testi-user">
                        <div class="testi-avatar">😊</div>
                        <div>
                            <div class="testi-name">Sarah Mitchell</div>
                            <div class="testi-handle">@sarahmreads · New York</div>
                        </div>
                        <div class="testi-verified">
                            <span class="material-symbols-rounded">verified</span> Verified
                        </div>
                    </div>
                </div>

                <!-- Normal testimonials -->
                <div class="testi-card reveal reveal-delay-1">
                    <div class="testi-stars">
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                    </div>
                    <p class="testi-text">
                        "The selection of self-help audiobooks is incredible.
                        Atomic Habits narrated by the author himself is a
                        completely different experience!"
                    </p>
                    <div class="testi-user">
                        <div class="testi-avatar">🧔</div>
                        <div>
                            <div class="testi-name">Marcus J.</div>
                            <div class="testi-handle">@marcusreads</div>
                        </div>
                        <div class="testi-verified">
                            <span class="material-symbols-rounded">verified</span> Verified
                        </div>
                    </div>
                </div>

                <div class="testi-card reveal reveal-delay-2">
                    <div class="testi-stars">
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star_half</span>
                    </div>
                    <p class="testi-text">
                        "As a busy parent, audiobooks are my lifeline. The
                        sleep timer and variable speed features are perfect
                        for bedtime listening."
                    </p>
                    <div class="testi-user">
                        <div class="testi-avatar">👩</div>
                        <div>
                            <div class="testi-name">Emily Chen</div>
                            <div class="testi-handle">@emilyreadsmore</div>
                        </div>
                        <div class="testi-verified">
                            <span class="material-symbols-rounded">verified</span> Verified
                        </div>
                    </div>
                </div>

                <div class="testi-card reveal reveal-delay-3">
                    <div class="testi-stars">
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                        <span class="material-symbols-rounded">star</span>
                    </div>
                    <p class="testi-text">
                        "Best investment I've made this year. The sci-fi
                        collection is phenomenal and new titles drop every
                        single week without fail."
                    </p>
                    <div class="testi-user">
                        <div class="testi-avatar">🧑‍💻</div>
                        <div>
                            <div class="testi-name">David K.</div>
                            <div class="testi-handle">@dkscifibooks</div>
                        </div>
                        <div class="testi-verified">
                            <span class="material-symbols-rounded">verified</span> Verified
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- ============================================================
             QUOTE BAND
        ============================================================ -->
        <div class="quote-band reveal">
            <span class="quote-mark">"</span>
            <p class="quote-body">
                A reader lives a thousand lives before he dies.
                The man who never reads lives only one.
            </p>
            <div class="quote-by">— George R.R. Martin</div>
        </div>

        <!-- ============================================================
             CTA
        ============================================================ -->
        <section class="cta-section">
            <div class="cta-card reveal">
                <span class="cta-eyebrow">
                    <span class="material-symbols-rounded" style="font-size:1rem">bolt</span>
                    Limited Offer
                </span>
                <h2 class="cta-title">Start Your Story Today</h2>
                <p class="cta-sub">
                    Get unlimited access to our entire library of 50,000+ audiobooks
                    and e-books. First month completely free — no credit card required.
                </p>

                <div class="perks-row">
                    <div class="perk-item">
                        <span class="material-symbols-rounded">check_circle</span>
                        No credit card needed
                    </div>
                    <div class="perk-item">
                        <span class="material-symbols-rounded">check_circle</span>
                        Cancel anytime
                    </div>
                    <div class="perk-item">
                        <span class="material-symbols-rounded">check_circle</span>
                        Full library access
                    </div>
                    <div class="perk-item">
                        <span class="material-symbols-rounded">check_circle</span>
                        Offline listening
                    </div>
                </div>

                <div class="cta-actions">
                    <a href="User/Signup.aspx" class="btn-cta-main">
                        <span class="material-symbols-rounded">rocket_launch</span>
                        Get Started Free
                    </a>
                    <a href="User/Books.aspx" class="btn-ghost">
                        <span class="material-symbols-rounded">explore</span>
                        Browse First
                    </a>
                </div>

                <p class="cta-note">🔒 Secure & encrypted · 30-day money-back guarantee</p>
            </div>
        </section>

        <!-- ============================================================
             FOOTER
        ============================================================ -->
        <footer class="footer">
            <div class="footer-inner">
                <div class="footer-top">
                    <!-- Brand column -->
                    <div>
                        <a href="Home.aspx" class="nav-brand" style="display:inline-flex">
                            <div class="nav-logo-ring">
                                <span class="material-symbols-rounded">auto_stories</span>
                            </div>
                            <span class="nav-brand-name">Audible</span>
                        </a>
                        <p class="footer-brand-blurb">
                            The world's largest selection of audiobooks and spoken word content.
                            Listen on any device, anywhere, anytime.
                        </p>
                        <div class="footer-socials">
                            <a href="#" class="social-btn">𝕏</a>
                            <a href="#" class="social-btn">in</a>
                            <a href="#" class="social-btn">f</a>
                            <a href="#" class="social-btn">▶</a>
                        </div>
                    </div>

                    <!-- Links -->
                    <div>
                        <div class="footer-col-title">Explore</div>
                        <ul class="footer-links">
                            <li><a href="User/Books.aspx">Browse All Books</a></li>
                            <li><a href="#">Audiobooks</a></li>
                            <li><a href="#">Podcasts</a></li>
                            <li><a href="#">New Releases</a></li>
                            <li><a href="#">Best Sellers</a></li>
                        </ul>
                    </div>
                    <div>
                        <div class="footer-col-title">Account</div>
                        <ul class="footer-links">
                            <li><a href="User/Login.aspx">Log In</a></li>
                            <li><a href="User/Signup.aspx">Sign Up</a></li>
                            <li><a href="#">My Library</a></li>
                            <li><a href="#">Subscription Plans</a></li>
                            <li><a href="#">Gift Cards</a></li>
                        </ul>
                    </div>
                    <div>
                        <div class="footer-col-title">Company</div>
                        <ul class="footer-links">
                            <li><a href="#">About Us</a></li>
                            <li><a href="#">Blog</a></li>
                            <li><a href="#">Careers</a></li>
                            <li><a href="#">Press</a></li>
                            <li><a href="#">Contact</a></li>
                        </ul>
                    </div>
                </div>

                <div class="footer-bottom">
                    <span class="footer-copy">© 2025 Audible Premium. All rights reserved.</span>
                    <div class="footer-legal">
                        <a href="#">Privacy Policy</a>
                        <a href="#">Terms of Service</a>
                        <a href="#">Cookie Settings</a>
                    </div>
                </div>
            </div>
        </footer>

    </form>

    <!-- ============================================================
         JAVASCRIPT
    ============================================================ -->
    <script>
        /* ---- Navbar Scroll Shrink ---- */
        const nav = document.getElementById('mainNav');
        window.addEventListener('scroll', () => {
            nav.classList.toggle('scrolled', window.scrollY > 60);
        });

        /* ---- Hamburger ---- */
        document.getElementById('hamburger').addEventListener('click', function () {
            const links = document.querySelector('.nav-links');
            if (links.style.display === 'flex') {
                links.style.display = 'none';
            } else {
                links.style.cssText = `
                    display:flex; flex-direction:column; position:fixed;
                    top:70px; left:0; right:0; background:rgba(12,12,14,0.97);
                    padding:2rem; gap:1.5rem; border-bottom:1px solid rgba(255,255,255,0.07);
                    backdrop-filter:blur(20px); z-index:998;
                `;
            }
        });

        /* ---- Scroll Reveal ---- */
        const revealEls = document.querySelectorAll('.reveal');
        const revealObserver = new IntersectionObserver((entries) => {
            entries.forEach(e => {
                if (e.isIntersecting) {
                    e.target.classList.add('visible');
                    revealObserver.unobserve(e.target);
                }
            });
        }, { threshold: 0.12 });
        revealEls.forEach(el => revealObserver.observe(el));

        /* ---- Wishlist Heart Toggle ---- */
        document.querySelectorAll('.bc2-wishlist').forEach(btn => {
            btn.addEventListener('click', function (e) {
                e.preventDefault();
                e.stopPropagation();
                const icon = this.querySelector('.material-symbols-rounded');
                const isActive = this.dataset.active === 'true';
                if (isActive) {
                    icon.textContent = 'favorite';
                    icon.style.color = '';
                    this.style.background = '';
                    this.dataset.active = 'false';
                } else {
                    icon.textContent = 'favorite';
                    icon.style.color = '#f87171';
                    this.style.background = 'rgba(248,113,113,0.15)';
                    this.style.borderColor = 'rgba(248,113,113,0.4)';
                    this.dataset.active = 'true';
                }
            });
        });

        /* ---- Add to Cart Button Feedback ---- */
        document.querySelectorAll('.btn-bc2-add').forEach(btn => {
            btn.addEventListener('click', function (e) {
                e.preventDefault();
                e.stopPropagation();
                const original = this.innerHTML;
                this.innerHTML = `<span class="material-symbols-rounded">check_circle</span> Added!`;
                this.style.background = 'rgba(52,211,153,0.2)';
                this.style.borderColor = 'rgba(52,211,153,0.5)';
                this.style.color = '#34d399';
                setTimeout(() => {
                    this.innerHTML = original;
                    this.style.background = '';
                    this.style.borderColor = '';
                    this.style.color = '';
                }, 1800);
            });
        });

        /* ---- Search Tags ---- */
        document.querySelectorAll('.search-tag').forEach(tag => {
            tag.addEventListener('click', function (e) {
                e.preventDefault();
                document.querySelector('.search-input').value = this.textContent;
                document.querySelector('.search-input').focus();
            });
        });

        /* ---- Particle Canvas ---- */
        (function () {
            const canvas = document.getElementById('particle-canvas');
            const ctx = canvas.getContext('2d');
            let W, H, particles = [];

            function resize() {
                W = canvas.width = window.innerWidth;
                H = canvas.height = window.innerHeight;
            }

            function Particle() {
                this.reset();
            }

            Particle.prototype.reset = function () {
                this.x = Math.random() * W;
                this.y = Math.random() * H;
                this.r = Math.random() * 1.5 + 0.3;
                this.vx = (Math.random() - 0.5) * 0.3;
                this.vy = (Math.random() - 0.5) * 0.3;
                this.a = Math.random() * 0.5 + 0.1;
                this.gold = Math.random() > 0.5;
            };

            Particle.prototype.update = function () {
                this.x += this.vx;
                this.y += this.vy;
                if (this.x < 0 || this.x > W || this.y < 0 || this.y > H) this.reset();
            };

            Particle.prototype.draw = function () {
                ctx.beginPath();
                ctx.arc(this.x, this.y, this.r, 0, Math.PI * 2);
                ctx.fillStyle = this.gold
                    ? `rgba(232,185,126,${this.a})`
                    : `rgba(167,139,250,${this.a * 0.5})`;
                ctx.fill();
            };

            function init() {
                resize();
                particles = Array.from({ length: 120 }, () => new Particle());
            }

            function loop() {
                ctx.clearRect(0, 0, W, H);
                particles.forEach(p => { p.update(); p.draw(); });
                requestAnimationFrame(loop);
            }

            window.addEventListener('resize', () => {
                resize();
                particles.forEach(p => p.reset());
            });

            init();
            loop();
        })();

        /* ---- Smooth Anchor Scroll ---- */
        document.querySelectorAll('a[href^="#"]').forEach(a => {
            a.addEventListener('click', function (e) {
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    e.preventDefault();
                    target.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }
            });
        });
    </script>
</body>
</html>