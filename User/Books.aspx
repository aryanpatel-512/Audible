<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Books.aspx.cs" Inherits="Audible.User.Books" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Browse Books · Audible Premium</title>

<link rel="preconnect" href="https://fonts.googleapis.com" />
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="crossorigin" />
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;800;900&family=DM+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet" />

<style>
/* =========================================================
   ROOT & RESET
========================================================= */
*, *::before, *::after { margin:0; padding:0; box-sizing:border-box; }

:root {
    --amber:        #e8a44a;
    --amber-lt:     #f5c97e;
    --amber-dk:     #b87530;
    --amber-glow:   rgba(232,164,74,.28);
    --bg:           #080810;
    --bg-1:         rgba(255,255,255,.035);
    --bg-2:         rgba(255,255,255,.06);
    --border:       rgba(255,255,255,.07);
    --border-a:     rgba(232,164,74,.22);
    --tx:           #f0ede8;
    --tx-m:         rgba(240,237,232,.55);
    --tx-d:         rgba(240,237,232,.28);
    --teal:         #4ecdc4;
    --indigo:       #818cf8;
    --rose:         #fb7185;
    --r-sm:         12px;
    --r-md:         18px;
    --r-lg:         28px;
    --r-xl:         40px;
    --ease:         cubic-bezier(.22,1,.36,1);
    --shadow:       0 24px 64px -12px rgba(0,0,0,.8);
}

html { scroll-behavior:smooth; }

body {
    font-family:'DM Sans', sans-serif;
    background: var(--bg);
    color: var(--tx);
    min-height:100vh;
    overflow-x:hidden;
    line-height:1.65;
}

/* ── Scrollbar ── */
::-webkit-scrollbar { width:5px; }
::-webkit-scrollbar-track { background:transparent; }
::-webkit-scrollbar-thumb { background:var(--amber-dk); border-radius:10px; }

/* ── Background ── */
.bg-layer {
    position:fixed; inset:0; z-index:0; pointer-events:none;
    background:
        radial-gradient(ellipse 70% 55% at 15% 8%,  rgba(100,50,180,.14) 0%, transparent 65%),
        radial-gradient(ellipse 55% 45% at 85% 85%, rgba(232,164,74,.10) 0%, transparent 60%),
        radial-gradient(ellipse 40% 60% at 55% 40%, rgba(78,205,196,.06) 0%, transparent 55%),
        var(--bg);
}

#grain {
    position:fixed; inset:0; z-index:1; pointer-events:none; opacity:.04;
    background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 256 256' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E");
    background-size:256px;
}

#app {
    position:relative; z-index:10;
    display:flex; flex-direction:column; min-height:100vh;
}

/* =========================================================
   NAVBAR
========================================================= */
.nav {
    position:sticky; top:0; z-index:900;
    display:flex; align-items:center; justify-content:space-between;
    padding:.9rem 2.5rem;
    background:rgba(8,8,16,.72);
    backdrop-filter:blur(32px) saturate(160%);
    border-bottom:1px solid var(--border);
    transition:all .4s var(--ease);
}
.nav.scrolled {
    padding:.65rem 2.5rem;
    background:rgba(8,8,16,.94);
    box-shadow:0 8px 40px rgba(0,0,0,.5);
}

.nav-brand { display:flex; align-items:center; gap:11px; text-decoration:none; }
.nav-icon-wrap {
    width:40px; height:40px; border-radius:11px;
    background:linear-gradient(135deg, var(--amber), var(--amber-dk));
    display:flex; align-items:center; justify-content:center;
    box-shadow:0 0 20px var(--amber-glow);
    font-size:1.3rem; color:#fff;
}
.nav-wordmark {
    font-family:'Playfair Display', serif;
    font-size:1.45rem; font-weight:800; letter-spacing:-.02em;
    background:linear-gradient(90deg, #fff 0%, var(--amber-lt) 100%);
    -webkit-background-clip:text; -webkit-text-fill-color:transparent;
    background-clip:text;
}

.nav-links { display:flex; gap:2.2rem; list-style:none; }
.nav-links a {
    color:var(--tx-m); text-decoration:none; font-size:.875rem; font-weight:500;
    position:relative; transition:color .25s;
}
.nav-links a::after {
    content:''; position:absolute; bottom:-3px; left:0;
    width:0; height:1.5px; background:var(--amber);
    transition:width .3s var(--ease);
}
.nav-links a:hover, .nav-links a.active { color:var(--tx); }
.nav-links a.active::after, .nav-links a:hover::after { width:100%; }

.nav-right { display:flex; align-items:center; gap:.75rem; }

.icon-btn {
    width:38px; height:38px; border-radius:50%;
    background:var(--bg-1); border:1px solid var(--border);
    display:flex; align-items:center; justify-content:center;
    color:var(--tx-m); cursor:pointer; text-decoration:none;
    transition:all .25s; font-size:1.1rem;
}
.icon-btn:hover { border-color:var(--border-a); color:var(--amber); }

/* Profile pill */
.profile-wrap { position:relative; }
.profile-pill {
    display:flex; align-items:center; gap:9px;
    padding:.35rem .9rem .35rem .35rem;
    border-radius:var(--r-xl); background:var(--bg-1);
    border:1px solid var(--border); cursor:pointer;
    transition:all .25s;
}
.profile-pill:hover { border-color:var(--border-a); background:var(--bg-2); }
.avatar {
    width:30px; height:30px; border-radius:50%;
    background:linear-gradient(135deg, var(--amber), var(--amber-dk));
    display:flex; align-items:center; justify-content:center;
    font-size:.78rem; font-weight:700; color:#1a0a00;
}
.profile-name { font-size:.85rem; font-weight:500; color:var(--tx); max-width:90px; overflow:hidden; text-overflow:ellipsis; white-space:nowrap; }
.chevron { font-size:.9rem; color:var(--tx-m); transition:transform .3s; }
.profile-pill[aria-expanded="true"] .chevron { transform:rotate(180deg); }

.dropdown {
    position:absolute; top:calc(100% + 10px); right:0; min-width:210px;
    background:rgba(16,16,24,.97); border:1px solid var(--border-a);
    border-radius:var(--r-md); padding:.4rem;
    box-shadow:var(--shadow);
    opacity:0; visibility:hidden; transform:translateY(-8px) scale(.97);
    transition:all .28s var(--ease); z-index:1000;
}
.dropdown.open { opacity:1; visibility:visible; transform:none; }

.dd-header { padding:.7rem 1rem; border-bottom:1px solid var(--border); margin-bottom:.4rem; }
.dd-name { font-weight:600; font-size:.875rem; }
.dd-email { font-size:.72rem; color:var(--tx-m); margin-top:.15rem; }

.dd-item {
    display:flex; align-items:center; gap:10px;
    padding:.65rem 1rem; border-radius:var(--r-sm);
    color:var(--tx-m); text-decoration:none; font-size:.875rem;
    transition:all .2s; background:none; border:none; width:100%; cursor:pointer;
    font-family:inherit;
}
.dd-item:hover { background:rgba(232,164,74,.08); color:var(--amber); }
.dd-sep { height:1px; background:var(--border); margin:.4rem 0; }
.dd-item.danger { color:var(--rose); }
.dd-item.danger:hover { background:rgba(251,113,133,.08); color:var(--rose); }

/* =========================================================
   PAGE HEADER
========================================================= */
.page-header {
    max-width:1380px; margin:0 auto; width:100%;
    padding:2.8rem 2.5rem 0;
}
.ph-top { display:flex; align-items:flex-end; justify-content:space-between; flex-wrap:wrap; gap:1.5rem; margin-bottom:2rem; }

.ph-eyebrow {
    display:inline-flex; align-items:center; gap:7px;
    padding:.35rem 1rem; border-radius:var(--r-xl);
    background:rgba(232,164,74,.07); border:1px solid var(--border-a);
    font-size:.72rem; font-weight:700; letter-spacing:1.8px; text-transform:uppercase;
    color:var(--amber); margin-bottom:.6rem;
}
.ph-title {
    font-family:'Playfair Display', serif;
    font-size:clamp(2.2rem,4.5vw,3.5rem);
    font-weight:900; line-height:1.08; letter-spacing:-.02em;
}
.ph-title em { font-style:normal; color:var(--amber); }

.stats { display:flex; gap:1rem; flex-wrap:wrap; }
.stat {
    display:flex; align-items:center; gap:.6rem;
    padding:.7rem 1.3rem; border-radius:var(--r-xl);
    background:var(--bg-1); border:1px solid var(--border);
}
.stat-icon { font-size:1.2rem; }
.stat-val { font-size:1rem; font-weight:700; }
.stat-lbl { font-size:.7rem; color:var(--tx-m); }

/* =========================================================
   FILTER BAR
========================================================= */
.filter-bar {
    max-width:1380px; margin:.2rem auto 0; width:100%;
    padding:1.5rem 2.5rem;
}
.filter-inner {
    background:var(--bg-1); border:1px solid var(--border);
    border-radius:var(--r-lg); padding:1.3rem 1.5rem;
    display:flex; flex-direction:column; gap:1rem;
}

.chips { display:flex; flex-wrap:wrap; gap:.6rem; align-items:center; }

.chip {
    display:inline-flex; align-items:center; gap:5px;
    padding:.45rem 1.1rem; border-radius:var(--r-xl);
    border:1px solid var(--border); background:transparent;
    color:var(--tx-m); font-size:.83rem; font-weight:500;
    cursor:pointer; transition:all .22s; text-decoration:none;
    font-family:inherit;
}
.chip:hover { border-color:var(--border-a); color:var(--amber); }
.chip.active { background:var(--amber); border-color:var(--amber); color:#1a0a00; font-weight:700; }

.filter-tools { display:flex; gap:.8rem; flex-wrap:wrap; }

.search-box {
    flex:1; min-width:200px;
    display:flex; align-items:center; gap:.7rem;
    padding:.5rem 1.2rem; border-radius:var(--r-xl);
    background:rgba(0,0,0,.25); border:1px solid var(--border);
    transition:border-color .25s;
}
.search-box:focus-within { border-color:var(--border-a); }
.search-box input {
    flex:1; background:none; border:none; outline:none;
    color:var(--tx); font-size:.9rem; font-family:inherit;
}
.search-box input::placeholder { color:var(--tx-d); }
.search-icon { color:var(--tx-m); font-size:1rem; }

.sort-wrap { display:flex; align-items:center; gap:.6rem; }
.sort-lbl { font-size:.8rem; color:var(--tx-m); white-space:nowrap; }
.sort-sel {
    background:rgba(0,0,0,.25); border:1px solid var(--border);
    border-radius:var(--r-xl); padding:.5rem 2rem .5rem 1rem;
    color:var(--tx); font-size:.85rem; font-family:inherit;
    cursor:pointer; outline:none; appearance:none;
    background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='14' height='14' viewBox='0 0 24 24' fill='none' stroke='rgba(240,237,232,0.45)' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
    background-repeat:no-repeat; background-position:right .7rem center;
}

/* =========================================================
   GRID
========================================================= */
.books-section {
    flex:1; max-width:1380px; margin:0 auto;
    padding:1rem 2.5rem 4rem; width:100%;
}
.section-row {
    display:flex; justify-content:space-between; align-items:center;
    margin-bottom:1.8rem;
}
.section-title { font-family:'Playfair Display', serif; font-size:1.35rem; font-weight:700; }
.book-count { font-size:.85rem; color:var(--tx-m); }
.book-count strong { color:var(--amber); }

.grid {
    display:grid;
    grid-template-columns:repeat(auto-fill, minmax(270px, 1fr));
    gap:1.8rem;
}

/* ── Card ── */
.book-card {
    background:var(--bg-1); border:1px solid var(--border);
    border-radius:var(--r-lg); overflow:hidden;
    display:block; text-decoration:none;
    transition:transform .4s var(--ease), border-color .3s, box-shadow .4s;
    opacity:0; transform:translateY(22px);
    animation:rise .55s var(--ease) forwards;
    position:relative;
}
@keyframes rise { to { opacity:1; transform:none; } }

.book-card:hover {
    transform:translateY(-7px);
    border-color:var(--border-a);
    box-shadow:0 32px 64px rgba(0,0,0,.45), 0 0 40px var(--amber-glow);
}

/* cover */
.cover {
    height:270px; position:relative; overflow:hidden;
    background:linear-gradient(160deg,#12122a,#1c1830);
    display:flex; align-items:center; justify-content:center;
}
.cover img {
    width:100%; height:100%; object-fit:cover;
    transition:transform .6s var(--ease);
}
.book-card:hover .cover img { transform:scale(1.06); }
.cover-overlay {
    position:absolute; inset:0;
    background:linear-gradient(to top, rgba(8,8,16,.85) 0%, transparent 55%);
}

/* fallback when no image */
.cover-placeholder {
    width:100%; height:100%;
    display:flex; flex-direction:column; align-items:center; justify-content:center; gap:.5rem;
    background:linear-gradient(135deg, rgba(100,50,180,.25), rgba(232,164,74,.12));
    color:var(--tx-m);
}
.cover-placeholder .ph-icon { font-size:3.5rem; opacity:.35; }
.cover-placeholder .ph-title { font-size:.75rem; font-weight:600; opacity:.5; letter-spacing:1px; text-transform:uppercase; }

/* badges */
.badge {
    position:absolute; top:13px; left:13px; z-index:3;
    font-size:.65rem; font-weight:800; letter-spacing:.8px; text-transform:uppercase;
    padding:.22rem .85rem; border-radius:var(--r-xl);
}
.badge-bestseller { background:linear-gradient(135deg,var(--amber),var(--amber-dk)); color:#1a0a00; }
.badge-new        { background:linear-gradient(135deg,#4ecdc4,#2ab5ac); color:#001a19; }
.badge-featured   { background:linear-gradient(135deg,#818cf8,#6366f1); color:#fff; }

/* wishlist */
.wish-btn {
    position:absolute; top:11px; right:11px; z-index:3;
    width:34px; height:34px; border-radius:50%;
    background:rgba(0,0,0,.55); border:1px solid var(--border);
    display:flex; align-items:center; justify-content:center;
    cursor:pointer; backdrop-filter:blur(8px);
    transition:all .25s; font-size:1rem; color:var(--tx-m);
}
.wish-btn:hover { border-color:rgba(251,113,133,.4); color:var(--rose); background:rgba(251,113,133,.15); }
.wish-btn.wished { background:rgba(251,113,133,.18); border-color:rgba(251,113,133,.4); color:var(--rose); }

/* category pill over cover */
.cat-pill {
    position:absolute; bottom:13px; left:13px; z-index:3;
    padding:.25rem .8rem; border-radius:var(--r-xl);
    background:rgba(8,8,16,.7); backdrop-filter:blur(10px);
    border:1px solid var(--border); font-size:.68rem; font-weight:600;
    color:var(--tx-m); text-transform:uppercase; letter-spacing:1px;
}

/* body */
.card-body { padding:1.3rem; }
.book-title {
    font-family:'Playfair Display', serif;
    font-size:1.05rem; font-weight:700; line-height:1.3;
    margin-bottom:.25rem; white-space:nowrap; overflow:hidden; text-overflow:ellipsis;
    color:var(--tx);
}
.book-author { font-size:.8rem; color:var(--tx-m); margin-bottom:.6rem; }
.book-desc { font-size:.78rem; color:var(--tx-d); line-height:1.55; margin-bottom:.9rem;
    display:-webkit-box; -webkit-line-clamp:2; -webkit-box-orient:vertical; overflow:hidden; }

.meta-row { display:flex; align-items:center; justify-content:space-between; margin-bottom:.9rem; }
.stars { display:flex; gap:1px; }
.star { color:#fbbf24; font-size:.85rem; }
.star.half { opacity:.5; }
.rating-ct { font-size:.72rem; color:var(--tx-m); margin-left:5px; }
.price { font-size:1.25rem; font-weight:700; color:var(--amber); letter-spacing:-.01em; }

.card-footer { display:flex; align-items:center; justify-content:space-between; border-top:1px solid var(--border); padding-top:.9rem; }

.buy-btn {
    display:inline-flex; align-items:center; gap:6px;
    padding:.55rem 1.2rem; border-radius:var(--r-xl);
    background:rgba(232,164,74,.1); border:1px solid var(--border-a);
    color:var(--amber); font-size:.85rem; font-weight:600;
    cursor:pointer; font-family:inherit;
    transition:background .25s, color .25s, transform .2s;
}
.buy-btn:hover { background:var(--amber); color:#1a0a00; transform:scale(1.03); }

.duration { display:flex; align-items:center; gap:4px; font-size:.73rem; color:var(--tx-d); }

/* ── Empty state ── */
.empty {
    grid-column:1/-1; text-align:center;
    padding:5rem 2rem; background:var(--bg-1);
    border:1px solid var(--border); border-radius:var(--r-lg);
}
.empty-icon { font-size:3.5rem; color:var(--tx-d); display:block; margin-bottom:1rem; }
.empty h3 { font-size:1.4rem; margin-bottom:.5rem; }
.empty p { color:var(--tx-m); margin-bottom:1.8rem; }
.empty .clr-btn {
    display:inline-flex; align-items:center; gap:8px;
    padding:.8rem 1.8rem; border-radius:var(--r-xl);
    background:linear-gradient(135deg,var(--amber),var(--amber-dk));
    color:#1a0a00; font-weight:700; text-decoration:none; font-size:.9rem;
}

/* =========================================================
   FOOTER
========================================================= */
.footer {
    border-top:1px solid var(--border);
    background:rgba(0,0,0,.35); margin-top:auto;
}
.footer-inner {
    max-width:1380px; margin:0 auto; padding:2rem 2.5rem;
    display:flex; align-items:center; justify-content:space-between; flex-wrap:wrap; gap:1rem;
}
.footer-copy { font-size:.82rem; color:var(--tx-d); }
.footer-links { display:flex; gap:1.8rem; }
.footer-links a { font-size:.82rem; color:var(--tx-d); text-decoration:none; transition:color .2s; }
.footer-links a:hover { color:var(--amber); }

/* =========================================================
   RESPONSIVE
========================================================= */
@media(max-width:1100px){
    .nav,.page-header,.filter-bar,.books-section{ padding-left:1.5rem; padding-right:1.5rem; }
}
@media(max-width:800px){
    .nav-links{ display:none; }
    .ph-top{ flex-direction:column; align-items:flex-start; }
    .filter-tools{ flex-direction:column; }
    .search-box{ width:100%; }
    .grid{ grid-template-columns:repeat(auto-fill,minmax(230px,1fr)); }
}
@media(max-width:520px){
    .nav,.page-header,.filter-bar,.books-section{ padding-left:1rem; padding-right:1rem; }
    .grid{ grid-template-columns:1fr 1fr; gap:1rem; }
    .cover{ height:200px; }
    .profile-name{ display:none; }
    .dropdown{ position:fixed; top:auto; bottom:0; left:0; right:0; width:100%; border-radius:var(--r-lg) var(--r-lg) 0 0; }
    .dropdown.open{ transform:none; }
}
@media(max-width:380px){
    .grid{ grid-template-columns:1fr; }
}

/* ── Toast ── */
.toast {
    position:fixed; bottom:24px; right:24px; z-index:9999;
    padding:.75rem 1.4rem; border-radius:var(--r-xl);
    background:var(--amber); color:#1a0a00;
    font-weight:700; font-size:.875rem;
    box-shadow:0 8px 32px var(--amber-glow);
    animation:toastIn .3s var(--ease);
}
@keyframes toastIn  { from{transform:translateX(110%);opacity:0} to{transform:none;opacity:1} }
@keyframes toastOut { from{transform:none;opacity:1} to{transform:translateX(110%);opacity:0} }
.toast.out { animation:toastOut .3s var(--ease) forwards; }
</style>
</head>
<body>

<div class="bg-layer"></div>
<div id="grain"></div>

<form id="form1" runat="server">
<div id="app">

<!-- ===================== NAVBAR ===================== -->
<nav class="nav" id="nav">
    <a href="../Home.aspx" class="nav-brand">
        <div class="nav-icon-wrap">📚</div>
        <span class="nav-wordmark">Audible</span>
    </a>

    <ul class="nav-links">
        <li><a href="../Home.aspx">Home</a></li>
        <li><a href="Books.aspx" class="active">Browse</a></li>
        <li><a href="#">Audiobooks</a></li>
        <li><a href="#">Podcasts</a></li>
        <li><a href="#">Pricing</a></li>
    </ul>

    <div class="nav-right">
        <a href="#" class="icon-btn" title="Search">🔍</a>
        <a href="#" class="icon-btn" title="Cart">🛒</a>

        <div class="profile-wrap" id="profileWrap">
            <div class="profile-pill" id="profilePill" aria-expanded="false" tabindex="0" role="button">
                <div class="avatar"><%= GetUserInitials() %></div>
                <span class="profile-name"><%= GetUserName() %></span>
                <span class="chevron">▾</span>
            </div>

            <div class="dropdown" id="dropdown">
                <div class="dd-header">
                    <div class="dd-name"><%= GetUserName() %></div>
                    <div class="dd-email"><%= GetUserEmail() %></div>
                </div>

                <a href="#" class="dd-item">👤 My Profile</a>
                <a href="#" class="dd-item">📚 My Library</a>
                <a href="#" class="dd-item">🔖 Wishlist</a>
                <a href="#" class="dd-item">⚙️ Settings</a>

                <div class="dd-sep"></div>

                <asp:LinkButton ID="btnLogout" runat="server"
                    CssClass="dd-item danger"
                    OnClick="btnLogout_Click"
                    OnClientClick="return confirm('Sign out?');">
                    🚪 Sign Out
                </asp:LinkButton>
            </div>
        </div>
    </div>
</nav>

<!-- ===================== PAGE HEADER ===================== -->
<header class="page-header">
    <div class="ph-top">
        <div>
            <div class="ph-eyebrow">📖 Digital Library</div>
            <h1 class="ph-title">Welcome back, <em><%= GetUserFirstName() %></em></h1>
        </div>
        <div class="stats">
            <div class="stat">
                <span class="stat-icon">🎧</span>
                <div>
                    <div class="stat-val">50,000+</div>
                    <div class="stat-lbl">Audiobooks</div>
                </div>
            </div>
            <div class="stat">
                <span class="stat-icon">📖</span>
                <div>
                    <div class="stat-val">15,000+</div>
                    <div class="stat-lbl">E-Books</div>
                </div>
            </div>
        </div>
    </div>
</header>

<!-- ===================== FILTER BAR ===================== -->
<section class="filter-bar">
    <div class="filter-inner">
        <!-- Category chips (JS-driven client-side filter) -->
        <div class="chips" id="chipRow">
            <button class="chip active" data-filter="all" type="button">All Books</button>
            <button class="chip" data-filter="Fiction" type="button">Fiction</button>
            <button class="chip" data-filter="Non-Fiction" type="button">Non-Fiction</button>
            <button class="chip" data-filter="Mystery" type="button">Mystery</button>
            <button class="chip" data-filter="Science" type="button">Science</button>
            <button class="chip" data-filter="Biography" type="button">Biography</button>
            <button class="chip" data-filter="Self-Help" type="button">Self-Help</button>
            <button class="chip" data-filter="Romance" type="button">Romance</button>
        </div>

        <div class="filter-tools">
            <div class="search-box">
                <span class="search-icon">🔍</span>
                <input type="text" id="searchInput" placeholder="Search by title, author, category…" autocomplete="off" />
            </div>
            <div class="sort-wrap">
                <span class="sort-lbl">Sort by</span>
                <select class="sort-sel" id="sortSel">
                    <option value="default">Default</option>
                    <option value="price_asc">Price ↑</option>
                    <option value="price_desc">Price ↓</option>
                    <option value="title_az">Title A–Z</option>
                    <option value="title_za">Title Z–A</option>
                </select>
            </div>
        </div>
    </div>
</section>

<!-- ===================== BOOKS GRID ===================== -->
<main class="books-section">
    <div class="section-row">
        <h2 class="section-title">Recommended For You</h2>
        <span class="book-count">Showing <strong id="visibleCount"><asp:Literal ID="litBookCount" runat="server" /></strong> books</span>
    </div>

    <div class="grid" id="booksGrid">
        <asp:Repeater ID="rptBooks" runat="server">
            <ItemTemplate>
                <!-- data-* attrs drive JS filter/sort -->
                <div class="book-card"
                     data-title='<%# Eval("Title") %>'
                     data-author='<%# GetAuthor(Container.DataItem) %>'
                     data-category='<%# GetCategory(Container.DataItem) %>'
                     data-price='<%# Eval("Price") %>'
                     style="animation-delay:<%# (Container.ItemIndex * 0.055).ToString("F2") %>s">

                    <!-- COVER -->
                    <div class="cover">
                        <%# string.IsNullOrWhiteSpace(Eval("Image")?.ToString()) ?
                            "<div class='cover-placeholder'><span class='ph-icon'>📚</span><span class='ph-title'>No Cover</span></div>" :
                            "<img src='../Images/" + Eval("Image") + "' alt='" + Eval("Title") + "' onerror=\"this.parentElement.innerHTML='<div class=cover-placeholder><span class=ph-icon>📚</span><span class=ph-title>No Cover</span></div>'\" />" %>

                        <div class="cover-overlay"></div>
                        <%# GetBadge(Container.DataItem) %>

                        <button class="wish-btn" type="button"
                                data-book="<%# Eval("BookId") %>"
                                title="Add to Wishlist" aria-label="Wishlist">♡</button>

                        <span class="cat-pill"><%# GetCategory(Container.DataItem) %></span>
                    </div>

                    <!-- BODY -->
                    <div class="card-body">
                        <div class="book-title" title="<%# Eval("Title") %>"><%# Eval("Title") %></div>
                        <div class="book-author"><%# GetAuthor(Container.DataItem) %></div>
                        <div class="book-desc"><%# GetDescription(Container.DataItem) %></div>

                        <div class="meta-row">
                            <div style="display:flex;align-items:center">
                                <div class="stars"><%# RenderStars() %></div>
                                <span class="rating-ct">(<%# (new Random(Convert.ToInt32(Eval("BookId")))).Next(80,600) %>)</span>
                            </div>
                            <span class="price">₹ <%# Eval("Price", "{0:N0}") %></span>
                        </div>

                        <div class="card-footer">
                            <asp:Button ID="btnBuy" runat="server"
                                Text="Buy Now"
                                CommandArgument='<%# Eval("BookId") %>'
                                OnCommand="btnBuy_Command"
                                CssClass="buy-btn"
                                UseSubmitBehavior="false" />

                            <span class="duration">🕐 8h 30m</span>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <!-- Empty state (shown by JS) -->
    <div class="empty" id="emptyState" style="display:none">
        <span class="empty-icon">📭</span>
        <h3>No books found</h3>
        <p>Try a different search term, filter, or sort option.</p>
        <a href="Books.aspx" class="clr-btn">Clear All Filters</a>
    </div>
</main>

<!-- ===================== FOOTER ===================== -->
<footer class="footer">
    <div class="footer-inner">
        <span class="footer-copy">© 2025 Audible Premium. All rights reserved.</span>
        <div class="footer-links">
            <a href="#">Privacy</a>
            <a href="#">Terms</a>
            <a href="#">Cookies</a>
        </div>
    </div>
</footer>

</div><!-- #app -->
</form>

<script>
    /* ── Navbar scroll ── */
    const nav = document.getElementById('nav');
    window.addEventListener('scroll', () => nav.classList.toggle('scrolled', scrollY > 60), { passive: true });

    /* ── Profile dropdown ── */
    const pill = document.getElementById('profilePill');
    const dd = document.getElementById('dropdown');
    const wrap = document.getElementById('profileWrap');

    pill.addEventListener('click', e => {
        e.stopPropagation();
        const open = dd.classList.toggle('open');
        pill.setAttribute('aria-expanded', open);
    });
    document.addEventListener('click', e => {
        if (!wrap.contains(e.target)) { dd.classList.remove('open'); pill.setAttribute('aria-expanded', 'false'); }
    });
    pill.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') pill.click(); });

    /* ── Toast ── */
    function toast(msg) {
        const t = document.createElement('div');
        t.className = 'toast'; t.textContent = msg;
        document.body.appendChild(t);
        setTimeout(() => { t.classList.add('out'); setTimeout(() => t.remove(), 320); }, 2200);
    }

    /* ── Wishlist ── */
    document.querySelectorAll('.wish-btn').forEach(b => {
        b.addEventListener('click', e => {
            e.stopPropagation();
            const wished = b.classList.toggle('wished');
            b.textContent = wished ? '♥' : '♡';
            toast(wished ? 'Added to wishlist ♥' : 'Removed from wishlist');
        });
    });

    /* ── Filter / Search / Sort engine ── */
    const grid = document.getElementById('booksGrid');
    const emptyEl = document.getElementById('emptyState');
    const countEl = document.getElementById('visibleCount');
    const searchInp = document.getElementById('searchInput');
    const sortSel = document.getElementById('sortSel');
    const chipRow = document.getElementById('chipRow');

    let activeFilter = 'all';
    let searchTerm = '';
    let sortMode = 'default';

    function getCards() { return Array.from(grid.querySelectorAll('.book-card')); }

    function applyFilters() {
        let cards = getCards();

        // 1. category chip
        cards.forEach(c => {
            const cat = (c.dataset.category || '').toLowerCase();
            const passes = activeFilter === 'all' || cat === activeFilter.toLowerCase();
            c._catOk = passes;
        });

        // 2. search
        cards.forEach(c => {
            const title = (c.dataset.title || '').toLowerCase();
            const author = (c.dataset.author || '').toLowerCase();
            const cat = (c.dataset.category || '').toLowerCase();
            c._searchOk = !searchTerm || title.includes(searchTerm) || author.includes(searchTerm) || cat.includes(searchTerm);
        });

        // 3. visibility
        let visible = cards.filter(c => c._catOk && c._searchOk);
        cards.forEach(c => c.style.display = (c._catOk && c._searchOk) ? '' : 'none');

        // 4. sort visible cards
        visible.sort((a, b) => {
            const pa = parseInt(a.dataset.price) || 0, pb = parseInt(b.dataset.price) || 0;
            const ta = a.dataset.title || '', tb = b.dataset.title || '';
            if (sortMode === 'price_asc') return pa - pb;
            if (sortMode === 'price_desc') return pb - pa;
            if (sortMode === 'title_az') return ta.localeCompare(tb);
            if (sortMode === 'title_za') return tb.localeCompare(ta);
            return 0;
        });
        visible.forEach(c => grid.appendChild(c));

        // 5. count + empty state
        countEl.textContent = visible.length;
        emptyEl.style.display = visible.length === 0 ? 'block' : 'none';
    }

    /* Chips */
    chipRow.querySelectorAll('.chip').forEach(ch => {
        ch.addEventListener('click', () => {
            chipRow.querySelectorAll('.chip').forEach(x => x.classList.remove('active'));
            ch.classList.add('active');
            activeFilter = ch.dataset.filter;
            applyFilters();
        });
    });

    /* Search */
    searchInp.addEventListener('input', e => { searchTerm = e.target.value.trim().toLowerCase(); applyFilters(); });

    /* Sort */
    sortSel.addEventListener('change', () => { sortMode = sortSel.value; applyFilters(); toast('Sorted: ' + sortSel.options[sortSel.selectedIndex].text); });

    /* init count */
    applyFilters();
</script>
</body>
</html>