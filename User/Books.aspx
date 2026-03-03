<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Books.aspx.cs" Inherits="Audible.User.Books" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Browse Books · Audible Premium</title>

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
            --radius-xl:   24px;
            --radius-2xl:  32px;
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
            position: relative;
        }

        /* Background mesh */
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

        #particle-canvas {
            position: fixed;
            inset: 0;
            z-index: 0;
            pointer-events: none;
            opacity: 0.5;
        }

        #form1 {
            position: relative;
            z-index: 10;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Scrollbar */
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: rgba(255,255,255,0.04); }
        ::-webkit-scrollbar-thumb { background: var(--gold-dark); border-radius: 10px; }

        /* ============================================================
           NAVBAR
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

        .nav-links a.active {
            color: var(--gold);
        }
        .nav-links a.active::after {
            width: 100%;
        }

        .nav-actions {
            display: flex;
            align-items: center;
            gap: 1rem;
            position: relative;
        }

        .btn-nav-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--bg-card);
            border: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-muted);
            text-decoration: none;
            transition: all 0.3s;
        }

        .btn-nav-icon:hover {
            border-color: var(--border-gold);
            color: var(--gold);
        }

        /* Profile Dropdown */
        .profile-dropdown {
            position: relative;
            display: inline-block;
        }

        .btn-nav-profile {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 0.4rem 1rem 0.4rem 0.4rem;
            border-radius: var(--radius-pill);
            background: var(--bg-card);
            border: 1px solid var(--border);
            text-decoration: none;
            transition: all 0.3s;
            cursor: pointer;
        }

        .btn-nav-profile:hover {
            border-color: var(--border-gold);
            background: var(--bg-card-h);
        }

        .profile-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            color: #1a0f00;
            font-weight: 700;
            font-size: 0.9rem;
            text-transform: uppercase;
        }

        .profile-name {
            color: var(--text-primary);
            font-size: 0.9rem;
            font-weight: 500;
            max-width: 100px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        .profile-chevron {
            color: var(--text-muted);
            font-size: 1rem;
            transition: transform 0.3s;
        }

        .btn-nav-profile[aria-expanded="true"] .profile-chevron {
            transform: rotate(180deg);
        }

        /* Dropdown Menu */
        .dropdown-menu {
            position: absolute;
            top: calc(100% + 10px);
            right: 0;
            min-width: 200px;
            background: rgba(20,20,25,0.95);
            backdrop-filter: blur(20px);
            border: 1px solid var(--border-gold);
            border-radius: var(--radius-xl);
            padding: 0.5rem;
            box-shadow: var(--shadow-card);
            opacity: 0;
            visibility: hidden;
            transform: translateY(-10px);
            transition: all 0.3s var(--transition);
            z-index: 1000;
        }

        .dropdown-menu.show {
            opacity: 1;
            visibility: visible;
            transform: translateY(0);
        }

        .dropdown-header {
            padding: 0.75rem 1rem;
            border-bottom: 1px solid var(--border);
            margin-bottom: 0.5rem;
        }

        .dropdown-user-name {
            font-weight: 600;
            color: var(--text-primary);
            font-size: 0.9rem;
        }

        .dropdown-user-email {
            font-size: 0.75rem;
            color: var(--text-muted);
            margin-top: 0.2rem;
        }

        .dropdown-item {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 0.75rem 1rem;
            color: var(--text-muted);
            text-decoration: none;
            border-radius: var(--radius-pill);
            transition: all 0.3s;
            font-size: 0.9rem;
        }

        .dropdown-item:hover {
            background: rgba(232,185,126,0.1);
            color: var(--gold);
        }

        .dropdown-item .material-symbols-rounded {
            font-size: 1.1rem;
        }

        .dropdown-divider {
            height: 1px;
            background: var(--border);
            margin: 0.5rem 0;
        }

        .logout-item {
            color: #f87171;
        }

        .logout-item:hover {
            background: rgba(248,113,113,0.1);
            color: #f87171;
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
        .books-hero {
            padding: 3rem 3rem 2rem;
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
        }

        .hero-header {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 2rem;
            margin-bottom: 2.5rem;
        }

        .hero-title-section {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
        }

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
            width: fit-content;
        }

        .hero-eyebrow .material-symbols-rounded {
            font-size: 1rem;
        }

        .hero-title {
            font-family: 'Syne', sans-serif;
            font-size: clamp(2.5rem, 5vw, 3.8rem);
            font-weight: 800;
            line-height: 1.1;
            letter-spacing: -0.03em;
            margin-bottom: 0.5rem;
        }

        .hero-title span {
            color: var(--gold);
        }

        .hero-stats {
            display: flex;
            align-items: center;
            gap: 2rem;
            flex-wrap: wrap;
        }

        .stat-badge {
            display: flex;
            align-items: center;
            gap: 0.6rem;
            padding: 0.8rem 1.5rem;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
        }

        .stat-badge .material-symbols-rounded {
            color: var(--gold);
        }

        .stat-badge div {
            display: flex;
            flex-direction: column;
        }

        .stat-value {
            font-weight: 700;
            font-size: 1.1rem;
            color: var(--text-primary);
        }

        .stat-label {
            font-size: 0.75rem;
            color: var(--text-muted);
        }

        /* ============================================================
           FILTER BAR
        ============================================================ */
        .filter-section {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 3rem 2rem;
            width: 100%;
        }

        .filter-wrapper {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-2xl);
            padding: 1.5rem;
            backdrop-filter: blur(20px);
            display: flex;
            flex-direction: column;
            gap: 1.2rem;
        }

        .filter-row {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .filter-chip {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 0.6rem 1.2rem;
            border-radius: var(--radius-pill);
            background: transparent;
            border: 1px solid var(--border);
            color: var(--text-muted);
            font-size: 0.9rem;
            cursor: pointer;
            transition: all 0.25s;
            text-decoration: none;
        }

        .filter-chip:hover {
            border-color: var(--border-gold);
            color: var(--gold);
        }

        .filter-chip.active {
            background: var(--gold);
            border-color: var(--gold);
            color: #1a0f00;
        }

        .filter-chip .material-symbols-rounded {
            font-size: 1.1rem;
        }

        .filter-divider {
            width: 1px;
            height: 30px;
            background: var(--border);
        }

        .filter-search {
            flex: 1;
            display: flex;
            align-items: center;
            gap: 0.8rem;
            padding: 0.4rem 1.2rem;
            background: rgba(0,0,0,0.2);
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
        }

        .filter-search input {
            flex: 1;
            background: transparent;
            border: none;
            outline: none;
            color: var(--text-primary);
            font-size: 0.95rem;
        }

        .filter-search input::placeholder {
            color: var(--text-dim);
        }

        .filter-search .material-symbols-rounded {
            color: var(--text-muted);
            font-size: 1.2rem;
        }

        .filter-sort {
            display: flex;
            align-items: center;
            gap: 0.8rem;
        }

        .sort-select {
            background: rgba(0,0,0,0.2);
            border: 1px solid var(--border);
            border-radius: var(--radius-pill);
            padding: 0.6rem 1.8rem 0.6rem 1.2rem;
            color: var(--text-primary);
            font-size: 0.9rem;
            cursor: pointer;
            outline: none;
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='rgba(255,255,255,0.5)' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 0.8rem center;
        }

        /* ============================================================
           BOOKS GRID
        ============================================================ */
        .books-main {
            flex: 1;
            max-width: 1400px;
            margin: 0 auto;
            padding: 1rem 3rem 4rem;
            width: 100%;
        }

        .books-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }

        .books-header h3 {
            font-family: 'Syne', sans-serif;
            font-weight: 600;
            font-size: 1.3rem;
        }

        .books-header span {
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        .books-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 2rem;
        }

        .book-card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius-xl);
            overflow: hidden;
            transition: all 0.4s var(--transition);
            cursor: pointer;
            position: relative;
            text-decoration: none;
            display: block;
            animation: fadeInUp 0.6s ease forwards;
            opacity: 0;
            transform: translateY(20px);
        }

        @keyframes fadeInUp {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .book-card:hover {
            transform: translateY(-8px);
            border-color: var(--border-gold);
            box-shadow: 0 30px 60px rgba(0,0,0,0.4), 0 0 40px var(--gold-glow);
        }

        .book-cover {
            height: 280px;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            background: linear-gradient(135deg, #1a1a2e, #16213e);
        }

        .book-cover img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s var(--transition);
        }

        .book-card:hover .book-cover img {
            transform: scale(1.05);
        }

        .book-cover::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 60%;
            background: linear-gradient(to top, var(--bg-deep), transparent);
            opacity: 0.8;
        }

        .book-badge {
            position: absolute;
            top: 14px;
            left: 14px;
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            color: #1a0f00;
            font-size: 0.7rem;
            font-weight: 800;
            padding: 0.25rem 0.9rem;
            border-radius: var(--radius-pill);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            z-index: 2;
        }

        .book-wishlist {
            position: absolute;
            top: 10px;
            right: 10px;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: rgba(0,0,0,0.6);
            border: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 2;
            transition: all 0.3s;
            backdrop-filter: blur(10px);
            cursor: pointer;
        }

        .book-wishlist .material-symbols-rounded {
            font-size: 1.1rem;
            color: var(--text-muted);
        }

        .book-wishlist:hover {
            background: rgba(232,185,126,0.2);
            border-color: var(--border-gold);
        }

        .book-wishlist:hover .material-symbols-rounded {
            color: var(--gold);
        }

        .book-wishlist.active {
            background: rgba(248,113,113,0.2);
            border-color: rgba(248,113,113,0.4);
        }

        .book-wishlist.active .material-symbols-rounded {
            color: #f87171;
        }

        .book-info {
            padding: 1.5rem;
        }

        .book-genre {
            font-size: 0.7rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: var(--gold);
            margin-bottom: 0.5rem;
        }

        .book-title {
            font-size: 1.2rem;
            font-weight: 700;
            margin-bottom: 0.35rem;
            color: var(--text-primary);
            line-height: 1.3;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .book-author {
            font-size: 0.85rem;
            color: var(--text-muted);
            margin-bottom: 1rem;
        }

        .book-meta {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1rem;
        }

        .book-rating {
            display: flex;
            align-items: center;
            gap: 2px;
        }

        .book-rating .material-symbols-rounded {
            font-size: 0.9rem;
            color: #fbbf24;
        }

        .rating-count {
            font-size: 0.78rem;
            color: var(--text-muted);
            margin-left: 4px;
        }

        .book-price {
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--gold);
        }

        .book-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-top: 1px solid var(--border);
            padding-top: 1rem;
            margin-top: 0.5rem;
        }

        .btn-book-buy {
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 0.6rem 1.2rem;
            border-radius: var(--radius-pill);
            background: rgba(232,185,126,0.1);
            border: 1px solid var(--border-gold);
            color: var(--gold);
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Inter', sans-serif;
            border: none;
        }

        .btn-book-buy:hover {
            background: var(--gold);
            color: #1a0f00;
        }

        .btn-book-buy .material-symbols-rounded {
            font-size: 1rem;
        }

        .book-duration {
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 0.78rem;
            color: var(--text-dim);
        }

        .book-duration .material-symbols-rounded {
            font-size: 0.9rem;
        }

        /* Empty state */
        .empty-state {
            grid-column: 1 / -1;
            text-align: center;
            padding: 5rem 2rem;
            background: var(--bg-card);
            border-radius: var(--radius-2xl);
            border: 1px solid var(--border);
        }

        .empty-state .material-symbols-rounded {
            font-size: 4rem;
            color: var(--text-dim);
            margin-bottom: 1rem;
        }

        .empty-state h3 {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
            color: var(--text-primary);
        }

        .empty-state p {
            color: var(--text-muted);
            margin-bottom: 2rem;
        }

        .empty-state .btn-primary {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 1rem 2rem;
            border-radius: var(--radius-pill);
            background: linear-gradient(135deg, var(--gold), var(--gold-dark));
            color: #1a0f00;
            text-decoration: none;
            font-weight: 700;
        }

        /* ============================================================
           PAGINATION
        ============================================================ */
        .pagination-section {
            display: flex;
            justify-content: center;
            margin-top: 3rem;
        }

        .pagination {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            background: var(--bg-card);
            padding: 0.5rem;
            border-radius: var(--radius-pill);
            border: 1px solid var(--border);
        }

        .page-item {
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            color: var(--text-muted);
            text-decoration: none;
            transition: all 0.3s;
            font-size: 0.9rem;
        }

        .page-item:hover {
            color: var(--gold);
            background: rgba(232,185,126,0.1);
        }

        .page-item.active {
            background: var(--gold);
            color: #1a0f00;
            font-weight: 700;
        }

        .page-dots {
            color: var(--text-dim);
            padding: 0 0.5rem;
        }

        /* ============================================================
           FOOTER
        ============================================================ */
        .footer {
            background: rgba(0,0,0,0.4);
            border-top: 1px solid var(--border);
            margin-top: auto;
        }

        .footer-inner {
            max-width: 1400px;
            margin: 0 auto;
            padding: 3rem 3rem 2rem;
        }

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
           RESPONSIVE
        ============================================================ */
        @media (max-width: 1200px) {
            .navbar { padding: 1rem 2rem; }
            .books-hero, .filter-section, .books-main { padding-left: 2rem; padding-right: 2rem; }
        }

        @media (max-width: 900px) {
            .nav-links { display: none; }
            .hamburger { display: flex; }
            .hero-header { flex-direction: column; align-items: flex-start; }
            .filter-row { flex-direction: column; align-items: stretch; }
            .filter-divider { display: none; }
            .filter-search { width: 100%; }
            .books-grid { grid-template-columns: repeat(auto-fill, minmax(240px, 1fr)); }
        }

        @media (max-width: 600px) {
            .navbar { padding: 1rem; }
            .books-hero, .filter-section, .books-main { padding-left: 1rem; padding-right: 1rem; }
            .books-grid { grid-template-columns: 1fr; }
            .stat-badge { width: 100%; }
            .footer-bottom { flex-direction: column; text-align: center; }
            .profile-name { display: none; }
            .dropdown-menu {
                position: fixed;
                top: auto;
                bottom: 0;
                left: 0;
                right: 0;
                width: 100%;
                border-radius: var(--radius-2xl) var(--radius-2xl) 0 0;
                transform: translateY(100%);
            }
            .dropdown-menu.show {
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>
    <!-- Background layers -->
    <div class="bg-mesh"></div>
    <canvas id="particle-canvas"></canvas>

    <form id="form1" runat="server">
        <!-- ============================================================
             NAVBAR - WITH LOGOUT DROPDOWN
        ============================================================ -->
        <nav class="navbar" id="mainNav">
            <a href="../Home.aspx" class="nav-brand">
                <div class="nav-logo-ring">
                    <span class="material-symbols-rounded">auto_stories</span>
                </div>
                <span class="nav-brand-name">Audible</span>
            </a>

            <ul class="nav-links">
                <li><a href="../Home.aspx">Home</a></li>
                <li><a href="Books.aspx" class="active">Browse</a></li>
                <li><a href="#">Audiobooks</a></li>
                <li><a href="#">Podcasts</a></li>
                <li><a href="#">Pricing</a></li>
            </ul>

            <div class="nav-actions">
                <a href="#" class="btn-nav-icon">
                    <span class="material-symbols-rounded">search</span>
                </a>
                <a href="#" class="btn-nav-icon">
                    <span class="material-symbols-rounded">shopping_cart</span>
                </a>
                
                <!-- Profile Dropdown -->
                <div class="profile-dropdown" id="profileDropdown">
                    <div class="btn-nav-profile" id="profileButton" aria-expanded="false">
                        <div class="profile-avatar"><%= GetUserInitials() %></div>
                        <span class="profile-name"><%= GetUserName() %></span>
                        <span class="material-symbols-rounded profile-chevron">expand_more</span>
                    </div>

                    <div class="dropdown-menu" id="dropdownMenu">
                        <div class="dropdown-header">
                            <div class="dropdown-user-name"><%= GetUserName() %></div>
                            <div class="dropdown-user-email"><%= GetUserEmail() %></div>
                        </div>
                        
                        <a href="#" class="dropdown-item">
                            <span class="material-symbols-rounded">person</span>
                            My Profile
                        </a>
                        <a href="#" class="dropdown-item">
                            <span class="material-symbols-rounded">library_books</span>
                            My Library
                        </a>
                        <a href="#" class="dropdown-item">
                            <span class="material-symbols-rounded">bookmark</span>
                            Wishlist
                        </a>
                        <a href="#" class="dropdown-item">
                            <span class="material-symbols-rounded">settings</span>
                            Settings
                        </a>
                        
                        <div class="dropdown-divider"></div>
                        
                        <asp:LinkButton ID="btnLogout" runat="server" 
                            CssClass="dropdown-item logout-item"
                            OnClick="btnLogout_Click">
                            <span class="material-symbols-rounded">logout</span>
                            Sign Out
                        </asp:LinkButton>
                    </div>
                </div>

                <div class="hamburger" id="hamburger">
                    <span></span><span></span><span></span>
                </div>
            </div>
        </nav>

        <!-- ============================================================
             HERO SECTION
        ============================================================ -->
        <section class="books-hero">
            <div class="hero-header">
                <div class="hero-title-section">
                    <div class="hero-eyebrow">
                        <span class="material-symbols-rounded">menu_book</span>
                        DIGITAL LIBRARY
                    </div>
                    <h1 class="hero-title">
                        Welcome Back, <span><%= GetUserFirstName() %></span>
                    </h1>
                </div>

                <div class="hero-stats">
                    <div class="stat-badge">
                        <span class="material-symbols-rounded">headphones</span>
                        <div>
                            <span class="stat-value">50,000+</span>
                            <span class="stat-label">Audiobooks</span>
                        </div>
                    </div>
                    <div class="stat-badge">
                        <span class="material-symbols-rounded">menu_book</span>
                        <div>
                            <span class="stat-value">15,000+</span>
                            <span class="stat-label">E-Books</span>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- ============================================================
             FILTER SECTION
        ============================================================ -->
        <section class="filter-section">
            <div class="filter-wrapper">
                <div class="filter-row">
                    <a href="#" class="filter-chip active">All Books</a>
                    <a href="#" class="filter-chip">Audiobooks</a>
                    <a href="#" class="filter-chip">E-Books</a>
                    <a href="#" class="filter-chip">Bestsellers</a>
                    <a href="#" class="filter-chip">New Releases</a>
                    <span class="filter-divider"></span>
                    <a href="#" class="filter-chip">
                        <span class="material-symbols-rounded">filter_alt</span>
                        More Filters
                    </a>
                </div>

                <div class="filter-row">
                    <div class="filter-search">
                        <span class="material-symbols-rounded">search</span>
                        <input type="text" placeholder="Search by title, author..." id="searchInput" />
                    </div>

                    <div class="filter-sort">
                        <span class="material-symbols-rounded" style="color: var(--text-muted);">sort</span>
                        <select class="sort-select" id="sortSelect">
                            <option value="popular">Most Popular</option>
                            <option value="price_low">Price: Low to High</option>
                            <option value="price_high">Price: High to Low</option>
                        </select>
                    </div>
                </div>
            </div>
        </section>

        <!-- ============================================================
             BOOKS GRID
        ============================================================ -->
        <main class="books-main">
            <div class="books-header">
                <h3>Recommended For You</h3>
                <span>Showing <span id="itemCount">0</span> books</span>
            </div>

            <div class="books-grid" id="booksGrid">
                <asp:Repeater ID="rptBooks" runat="server">
                    <ItemTemplate>
                        <div class="book-card" style="animation-delay: <%# (Container.ItemIndex * 0.05) %>s">
                            <div class="book-cover">
                                <img src='../Images/<%# Eval("Image") %>' alt='<%# Eval("Title") %>' />
                                
                                <!-- Simple badge based on BookId -->
                                <%# GetSimpleBadge(Container.DataItem) %>
                                
                                <div class="book-wishlist" data-book-id='<%# Eval("BookId") %>'>
                                    <span class="material-symbols-rounded">favorite</span>
                                </div>
                            </div>

                            <div class="book-info">
                                <h4 class="book-title"><%# Eval("Title") %></h4>
                                <div class="book-author"><%# GetAuthor(Container.DataItem) %></div>

                                <div class="book-meta">
                                    <div class="book-rating">
                                        <%# RenderSimpleStars() %>
                                        <span class="rating-count">(124)</span>
                                    </div>
                                    <span class="book-price">₹ <%# Eval("Price", "{0:N0}") %></span>
                                </div>

                                <div class="book-footer">
                                    <asp:Button ID="btnBuy" runat="server"
                                        Text="Buy Now"
                                        CommandArgument='<%# Eval("BookId") %>'
                                        OnCommand="btnBuy_Command"
                                        CssClass="btn-book-buy"
                                        UseSubmitBehavior="false" />
                                    
                                    <span class="book-duration">
                                        <span class="material-symbols-rounded">schedule</span>
                                        8h 30m
                                    </span>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- Empty state -->
            <div class="empty-state" style="display: none;" id="emptyState">
                <span class="material-symbols-rounded">menu_book</span>
                <h3>No books found</h3>
                <p>Try adjusting your filters or search criteria</p>
                <a href="Books.aspx" class="btn-primary">Clear Filters</a>
            </div>
        </main>

        <!-- ============================================================
             FOOTER
        ============================================================ -->
        <footer class="footer">
            <div class="footer-inner">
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
        // Navbar scroll effect
        const nav = document.getElementById('mainNav');
        window.addEventListener('scroll', () => {
            nav.classList.toggle('scrolled', window.scrollY > 60);
        });

        // Dropdown functionality
        const profileButton = document.getElementById('profileButton');
        const dropdownMenu = document.getElementById('dropdownMenu');
        const profileDropdown = document.getElementById('profileDropdown');

        if (profileButton && dropdownMenu) {
            profileButton.addEventListener('click', function (e) {
                e.preventDefault();
                e.stopPropagation();

                const isExpanded = this.getAttribute('aria-expanded') === 'true';
                this.setAttribute('aria-expanded', !isExpanded);
                dropdownMenu.classList.toggle('show');
            });

            // Close dropdown when clicking outside
            document.addEventListener('click', function (e) {
                if (!profileDropdown.contains(e.target)) {
                    profileButton.setAttribute('aria-expanded', 'false');
                    dropdownMenu.classList.remove('show');
                }
            });
        }

        // Hamburger menu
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

        // Update item count
        function updateItemCount() {
            const count = document.querySelectorAll('.book-card').length;
            const itemCountSpan = document.getElementById('itemCount');
            if (itemCountSpan) {
                itemCountSpan.textContent = count;
            }

            const emptyState = document.getElementById('emptyState');
            if (emptyState) {
                if (count === 0) {
                    emptyState.style.display = 'block';
                } else {
                    emptyState.style.display = 'none';
                }
            }
        }

        // Wishlist toggle
        document.querySelectorAll('.book-wishlist').forEach(btn => {
            btn.addEventListener('click', function (e) {
                e.preventDefault();
                e.stopPropagation();
                const icon = this.querySelector('.material-symbols-rounded');
                this.classList.toggle('active');

                if (this.classList.contains('active')) {
                    icon.textContent = 'favorite';
                    showToast('Added to wishlist');
                } else {
                    icon.textContent = 'favorite';
                    showToast('Removed from wishlist');
                }
            });
        });

        // Search functionality
        const searchInput = document.getElementById('searchInput');
        if (searchInput) {
            searchInput.addEventListener('input', function (e) {
                const searchTerm = e.target.value.toLowerCase();
                const bookCards = document.querySelectorAll('.book-card');

                bookCards.forEach(card => {
                    const title = card.querySelector('.book-title').textContent.toLowerCase();
                    const author = card.querySelector('.book-author')?.textContent.toLowerCase() || '';

                    if (title.includes(searchTerm) || author.includes(searchTerm)) {
                        card.style.display = 'block';
                    } else {
                        card.style.display = 'none';
                    }
                });

                updateItemCount();
            });
        }

        // Sort functionality
        const sortSelect = document.getElementById('sortSelect');
        if (sortSelect) {
            sortSelect.addEventListener('change', function () {
                const sortValue = this.value;
                const bookGrid = document.getElementById('booksGrid');
                const bookCards = Array.from(document.querySelectorAll('.book-card'));

                bookCards.sort((a, b) => {
                    const getPrice = (card) => {
                        const priceText = card.querySelector('.book-price').textContent;
                        return parseInt(priceText.replace(/[^0-9]/g, ''));
                    };

                    switch (sortValue) {
                        case 'price_low':
                            return getPrice(a) - getPrice(b);
                        case 'price_high':
                            return getPrice(b) - getPrice(a);
                        default:
                            return 0;
                    }
                });

                bookCards.forEach(card => bookGrid.appendChild(card));
                showToast(`Sorted by: ${sortSelect.options[sortSelect.selectedIndex].text}`);
            });
        }

        // Filter chips
        document.querySelectorAll('.filter-chip').forEach(chip => {
            chip.addEventListener('click', function (e) {
                e.preventDefault();
                const siblings = this.parentElement.querySelectorAll('.filter-chip');
                siblings.forEach(s => s.classList.remove('active'));
                this.classList.add('active');
                showToast(`Filter: ${this.textContent.trim()}`);
            });
        });

        // Toast notification
        function showToast(message) {
            const toast = document.createElement('div');
            toast.style.cssText = `
                position: fixed;
                bottom: 20px;
                right: 20px;
                background: var(--gold);
                color: #1a0f00;
                padding: 0.8rem 1.5rem;
                border-radius: var(--radius-pill);
                font-weight: 600;
                z-index: 9999;
                animation: slideIn 0.3s ease;
            `;
            toast.textContent = message;
            document.body.appendChild(toast);

            setTimeout(() => {
                toast.style.animation = 'slideOut 0.3s ease';
                setTimeout(() => toast.remove(), 300);
            }, 2000);
        }

        // Add animation styles for toast
        const style = document.createElement('style');
        style.textContent = `
            @keyframes slideIn {
                from { transform: translateX(100%); opacity: 0; }
                to { transform: translateX(0); opacity: 1; }
            }
            @keyframes slideOut {
                from { transform: translateX(0); opacity: 1; }
                to { transform: translateX(100%); opacity: 0; }
            }
        `;
        document.head.appendChild(style);

        // Particle canvas background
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
                particles = Array.from({ length: 80 }, () => new Particle());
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

        // Initialize
        document.addEventListener('DOMContentLoaded', updateItemCount);
    </script>

    <!-- Server-side helper methods -->
    <script runat="server">
        // Get user's full name from session
        protected string GetUserName()
        {
            if (Session["UserName"] != null)
            {
                return Session["UserName"].ToString();
            }
            return "Guest";
        }

        // Get user's email from session
        protected string GetUserEmail()
        {
            if (Session["UserEmail"] != null)
            {
                return Session["UserEmail"].ToString();
            }
            return "guest@audible.com";
        }

        // Get user's first name for welcome message
        protected string GetUserFirstName()
        {
            if (Session["UserName"] != null)
            {
                string fullName = Session["UserName"].ToString();
                if (fullName.Contains(" "))
                {
                    return fullName.Split(' ')[0];
                }
                return fullName;
            }
            return "Reader";
        }

        // Get user initials for avatar (first two letters of name)
        protected string GetUserInitials()
        {
            if (Session["UserName"] != null)
            {
                string fullName = Session["UserName"].ToString();
                string[] names = fullName.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                
                if (names.Length >= 2)
                {
                    // Return first letter of first name and first letter of last name
                    return names[0][0].ToString().ToUpper() + names[names.Length - 1][0].ToString().ToUpper();
                }
                else if (names.Length == 1 && names[0].Length > 0)
                {
                    // Return first two letters of single name
                    string name = names[0];
                    if (name.Length >= 2)
                    {
                        return name.Substring(0, 2).ToUpper();
                    }
                    else
                    {
                        return name[0].ToString().ToUpper() + name[0].ToString().ToUpper();
                    }
                }
            }
            
            // Fallback if no user is logged in
            return "GU";
        }

        protected string GetSimpleBadge(object dataItem)
        {
            System.Data.DataRowView row = dataItem as System.Data.DataRowView;
            if (row != null)
            {
                int bookId = Convert.ToInt32(row["BookId"]);
                if (bookId % 3 == 0)
                    return "<span class='book-badge'>Bestseller</span>";
                else if (bookId % 3 == 1)
                    return "<span class='book-badge' style='background: linear-gradient(135deg, #60a5fa, #3b82f6);'>New</span>";
            }
            return "";
        }

        protected string GetAuthor(object dataItem)
        {
            try
            {
                object author = DataBinder.Eval(dataItem, "Author");
                if (author != null && author != DBNull.Value)
                    return "by " + author.ToString();
            }
            catch
            {
                // Author property doesn't exist
            }
            return "";
        }

        protected string RenderSimpleStars()
        {
            return "<span class='material-symbols-rounded'>star</span>" +
                   "<span class='material-symbols-rounded'>star</span>" +
                   "<span class='material-symbols-rounded'>star</span>" +
                   "<span class='material-symbols-rounded'>star</span>" +
                   "<span class='material-symbols-rounded'>star_half</span>";
        }

        // Logout functionality
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../Home.aspx");
        }
    </script>
</body>
</html>