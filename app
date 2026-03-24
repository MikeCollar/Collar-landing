<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Collar — Receive USD from anywhere. Instantly.</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600&display=swap" rel="stylesheet">
<style>
*,*::before,*::after{margin:0;padding:0;box-sizing:border-box}
:root{
  --ink:#07070d;--ink2:#111118;--ink3:#1c1c26;
  --muted:#5c5c72;--subtle:#8888a0;--dim:#b0b0c4;
  --line:rgba(255,255,255,0.06);--line2:rgba(255,255,255,0.10);--line3:rgba(255,255,255,0.16);
  --white:#ffffff;
  --gold:#c8a44a;--gold2:#e2c06a;--gold3:#f0d080;
  --goldl:rgba(200,164,74,0.10);--goldb:rgba(200,164,74,0.22);
  --green:#28d49a;--greenl:rgba(40,212,154,0.10);
  --blue:#4477ff;--bluel:rgba(68,119,255,0.10);
  --r:8px;--r2:16px;--r3:24px;
}
html{scroll-behavior:smooth}
body{background:var(--ink);color:var(--white);font-family:'DM Sans',sans-serif;font-size:16px;line-height:1.6;overflow-x:hidden}
body::before{content:'';position:fixed;inset:0;background-image:url("data:image/svg+xml,%3Csvg viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.85' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.035'/%3E%3C/svg%3E");pointer-events:none;z-index:0;opacity:.7}

nav{position:fixed;top:0;left:0;right:0;z-index:100;padding:0 52px;height:68px;display:flex;align-items:center;justify-content:space-between;background:rgba(7,7,13,0.92);backdrop-filter:blur(24px);border-bottom:1px solid var(--line)}
.logo{font-family:'DM Serif Display',serif;font-size:21px;letter-spacing:-0.3px;color:var(--white);text-decoration:none}
.logo span{color:var(--gold)}
.nav-links{display:flex;gap:32px;list-style:none}
.nav-links a{color:var(--subtle);text-decoration:none;font-size:14px;transition:color .2s}
.nav-links a:hover{color:var(--white)}
.nav-cta{background:var(--gold)!important;color:var(--ink)!important;padding:9px 22px;border-radius:100px;font-weight:600!important;font-size:13px!important;transition:all .2s!important}
.nav-cta:hover{background:var(--gold2)!important;transform:translateY(-1px)}

.hero{position:relative;min-height:100vh;display:flex;flex-direction:column;align-items:center;justify-content:center;text-align:center;padding:140px 24px 80px;overflow:hidden}
.hero-bg-img{position:absolute;inset:0;background:url('https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=1800&q=80') center/cover no-repeat;opacity:.055}
.hero-grad{position:absolute;inset:0;background:radial-gradient(ellipse 120% 70% at 50% -10%,rgba(200,164,74,.14) 0%,rgba(68,119,255,.05) 45%,transparent 70%)}
.hero-grid{position:absolute;inset:0;background-image:linear-gradient(rgba(255,255,255,.022) 1px,transparent 1px),linear-gradient(90deg,rgba(255,255,255,.022) 1px,transparent 1px);background-size:64px 64px;mask-image:radial-gradient(ellipse 90% 60% at 50% 0%,black 10%,transparent 80%)}
.hero-fade{position:absolute;bottom:0;left:0;right:0;height:280px;background:linear-gradient(to top,var(--ink),transparent)}

.badge{display:inline-flex;align-items:center;gap:8px;background:var(--goldl);border:1px solid var(--goldb);border-radius:100px;padding:6px 16px;font-size:12px;font-weight:500;color:var(--gold2);letter-spacing:.08em;text-transform:uppercase;margin-bottom:32px;position:relative}
.bdot{width:6px;height:6px;border-radius:50%;background:var(--gold);animation:pulse 2s ease-in-out infinite}
@keyframes pulse{0%,100%{opacity:1}50%{opacity:.25}}

h1{font-family:'DM Serif Display',serif;font-size:clamp(42px,6.5vw,82px);line-height:1.03;letter-spacing:-2.5px;color:var(--white);max-width:920px;margin-bottom:28px;position:relative}
h1 em{font-style:italic;color:var(--gold)}
.hero-sub{font-size:clamp(16px,1.8vw,19px);color:var(--subtle);max-width:560px;line-height:1.75;margin-bottom:48px;font-weight:300;position:relative}
.hero-actions{display:flex;gap:12px;align-items:center;flex-wrap:wrap;justify-content:center;margin-bottom:72px;position:relative}
.btn-primary{background:var(--gold);color:var(--ink);padding:15px 34px;border-radius:100px;font-weight:600;font-size:15px;text-decoration:none;transition:all .2s}
.btn-primary:hover{background:var(--gold2);transform:translateY(-2px);box-shadow:0 10px 36px rgba(200,164,74,.28)}
.btn-ghost{color:var(--dim);padding:15px 28px;border-radius:100px;font-weight:400;font-size:15px;text-decoration:none;border:1px solid var(--line2);transition:all .2s}
.btn-ghost:hover{color:var(--white);border-color:var(--line3)}

.hero-stats{display:flex;border:1px solid var(--line2);border-radius:var(--r3);overflow:hidden;background:rgba(255,255,255,.025);backdrop-filter:blur(10px);position:relative}
.stat{padding:22px 44px;text-align:center;border-right:1px solid var(--line2)}
.stat:last-child{border-right:none}
.stat-num{font-family:'DM Serif Display',serif;font-size:30px;color:var(--white);line-height:1;margin-bottom:4px}
.stat-num span{color:var(--gold)}
.stat-label{font-size:11px;color:var(--subtle);text-transform:uppercase;letter-spacing:.09em}

.strip{border-top:1px solid var(--line);border-bottom:1px solid var(--line);padding:22px 52px;display:flex;align-items:center;justify-content:center;gap:12px;background:rgba(255,255,255,.012);flex-wrap:wrap}
.strip-label{font-size:11px;color:var(--muted);text-transform:uppercase;letter-spacing:.12em;margin-right:6px}
.partner-pill{display:flex;align-items:center;gap:7px;padding:7px 16px;border:1px solid var(--line2);border-radius:100px;font-size:12px;font-weight:500;color:var(--subtle);background:rgba(255,255,255,.025);transition:all .2s}
.partner-pill:hover{color:var(--white);border-color:var(--line3)}
.pi{width:16px;height:16px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:9px;font-weight:800}
.pi-b{background:#0055ee;color:#fff}.pi-s{background:#6655cc;color:#fff}.pi-c{background:#00bb88;color:#003322}.pi-t{background:#1a1a2e;color:#fff;font-size:7px}

.section{position:relative;z-index:1;padding:96px 52px;max-width:1200px;margin:0 auto}
.section-full{position:relative;z-index:1;padding:96px 52px;background:rgba(255,255,255,.012);border-top:1px solid var(--line);border-bottom:1px solid var(--line)}
.section-full-inner{max-width:1200px;margin:0 auto}
.section-label{font-size:11px;text-transform:uppercase;letter-spacing:.14em;color:var(--gold);font-weight:600;margin-bottom:18px}
h2{font-family:'DM Serif Display',serif;font-size:clamp(30px,4vw,52px);line-height:1.08;letter-spacing:-1.5px;color:var(--white);margin-bottom:18px}
h2 em{font-style:italic;color:var(--gold)}
.intro{font-size:18px;color:var(--subtle);max-width:540px;line-height:1.7;font-weight:300}

/* HOW IT WORKS — FLOW VISUAL */
.flow-wrap{margin-top:64px;display:flex;flex-direction:column;gap:0}
.flow-step{display:grid;grid-template-columns:64px 1fr;gap:24px;position:relative;padding-bottom:40px}
.flow-step:last-child{padding-bottom:0}
.flow-step::before{content:'';position:absolute;left:31px;top:56px;bottom:0;width:1px;background:linear-gradient(to bottom,var(--goldb),transparent);display:block}
.flow-step:last-child::before{display:none}
.flow-circle{width:64px;height:64px;border-radius:50%;background:var(--ink2);border:1px solid var(--line2);display:flex;align-items:center;justify-content:center;font-family:'DM Serif Display',serif;font-size:22px;color:var(--gold);flex-shrink:0;position:relative;z-index:1;transition:all .2s}
.flow-step:hover .flow-circle{background:var(--goldl);border-color:var(--goldb)}
.flow-body{padding-top:14px}
.flow-who{font-size:11px;text-transform:uppercase;letter-spacing:.1em;color:var(--gold);font-weight:600;margin-bottom:6px}
.flow-title{font-size:18px;font-weight:600;color:var(--white);margin-bottom:8px;line-height:1.3}
.flow-desc{font-size:14px;color:var(--muted);line-height:1.65;max-width:560px}
.flow-tag{display:inline-flex;align-items:center;gap:6px;margin-top:12px;padding:4px 12px;border-radius:100px;font-size:11px;font-weight:600;text-transform:uppercase;letter-spacing:.06em}
.ft-bridge{background:rgba(0,85,238,.1);color:#6699ff;border:1px solid rgba(0,85,238,.2)}
.ft-collar{background:var(--goldl);color:var(--gold2);border:1px solid var(--goldb)}
.ft-chain{background:rgba(102,85,204,.1);color:#aa99ff;border:1px solid rgba(102,85,204,.2)}
.ft-free{background:rgba(40,212,154,.08);color:var(--green);border:1px solid rgba(40,212,154,.18)}

/* PROBLEM */
.problem-layout{display:grid;grid-template-columns:1fr 1fr;gap:80px;align-items:center}
.problem-visual{position:relative;border-radius:var(--r3);overflow:hidden;aspect-ratio:4/5}
.problem-visual img{width:100%;height:100%;object-fit:cover;filter:grayscale(20%) brightness(.68)}
.problem-overlay{position:absolute;bottom:0;left:0;right:0;padding:32px;background:linear-gradient(to top,rgba(7,7,13,.95) 40%,transparent)}
.problem-overlay-title{font-family:'DM Serif Display',serif;font-size:19px;color:var(--white);margin-bottom:5px}
.problem-overlay-sub{font-size:13px;color:var(--subtle)}
.pain-list{list-style:none;display:flex;flex-direction:column;gap:14px;margin-top:36px}
.pain-item{display:flex;gap:14px;align-items:flex-start;padding:20px;border:1px solid var(--line2);border-radius:var(--r2);background:rgba(255,255,255,.02);transition:background .2s}
.pain-item:hover{background:rgba(255,255,255,.04)}
.pain-icon{width:36px;height:36px;border-radius:var(--r);background:rgba(200,164,74,.08);border:1px solid rgba(200,164,74,.16);display:flex;align-items:center;justify-content:center;font-size:16px;flex-shrink:0;margin-top:1px}
.pain-title{font-size:14px;font-weight:600;color:var(--white);margin-bottom:4px}
.pain-desc{font-size:13px;color:var(--muted);line-height:1.6}

/* BENTO */
.bento{display:grid;grid-template-columns:repeat(3,1fr);gap:14px;margin-top:56px}
.bento-card{border:1px solid var(--line2);border-radius:var(--r3);background:rgba(255,255,255,.025);padding:32px;overflow:hidden;position:relative;transition:all .25s}
.bento-card::before{content:'';position:absolute;top:0;left:0;right:0;height:1px;background:linear-gradient(90deg,transparent,var(--gold),transparent);opacity:0;transition:opacity .3s}
.bento-card:hover{background:rgba(255,255,255,.04);transform:translateY(-2px)}
.bento-card:hover::before{opacity:.5}
.bento-card.span2{grid-column:span 2}
.bento-visual{position:absolute;right:0;top:0;bottom:0;width:40%;overflow:hidden}
.bento-visual img{width:100%;height:100%;object-fit:cover;opacity:.14;filter:grayscale(20%)}
.bento-visual::after{content:'';position:absolute;inset:0;background:linear-gradient(90deg,var(--ink2) 15%,transparent)}
.bento-icon{font-size:24px;margin-bottom:16px;display:block}
.bento-title{font-size:15px;font-weight:600;color:var(--white);margin-bottom:8px;line-height:1.3}
.bento-desc{font-size:13px;color:var(--muted);line-height:1.65}
.pill-row{display:flex;flex-wrap:wrap;gap:6px;margin-top:16px}
.pill{padding:4px 11px;border-radius:100px;font-size:11px;font-weight:500}
.pill-gold{background:var(--goldl);color:var(--gold2);border:1px solid var(--goldb)}
.pill-green{background:var(--greenl);color:var(--green);border:1px solid rgba(40,212,154,.2)}
.pill-blue{background:var(--bluel);color:#88aaff;border:1px solid rgba(68,119,255,.2)}

/* WALLET MOCKUP */
.wallet-card{background:var(--ink2);border:1px solid var(--line2);border-radius:var(--r3);padding:28px;max-width:380px}
.wc-header{display:flex;justify-content:space-between;align-items:center;margin-bottom:24px}
.wc-name{font-size:13px;font-weight:600;color:var(--white)}
.wc-sub{font-size:11px;color:var(--muted);margin-top:2px}
.wc-badge{padding:4px 11px;border-radius:100px;font-size:11px;font-weight:600;background:var(--greenl);color:var(--green);border:1px solid rgba(40,212,154,.22)}
.wc-balance{font-family:'DM Serif Display',serif;font-size:38px;color:var(--white);letter-spacing:-1.5px;margin-bottom:4px}
.wc-balance-label{font-size:12px;color:var(--muted);margin-bottom:24px}
.wc-divider{height:1px;background:var(--line2);margin:20px 0}
.wc-row{display:flex;justify-content:space-between;align-items:center;margin-bottom:10px}
.wc-row:last-child{margin-bottom:0}
.wc-row-label{font-size:12px;color:var(--muted)}
.wc-row-val{font-size:13px;font-weight:600;color:var(--white)}
.wc-row-val.gold{color:var(--gold)}
.wc-row-val.green{color:var(--green)}
.wc-txs{margin-top:20px}
.wc-tx-label{font-size:11px;text-transform:uppercase;letter-spacing:.08em;color:var(--muted);margin-bottom:12px}
.wc-tx{display:flex;justify-content:space-between;align-items:center;padding:10px 0;border-bottom:1px solid var(--line)}
.wc-tx:last-child{border-bottom:none}
.wc-tx-name{font-size:12px;color:var(--dim)}
.wc-tx-time{font-size:11px;color:var(--muted)}
.wc-tx-amt{font-size:13px;font-weight:600;color:var(--green)}

/* INFRA */
.infra-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:14px;margin-top:56px}
.infra-card{padding:28px 20px;border:1px solid var(--line2);border-radius:var(--r3);background:rgba(255,255,255,.02);text-align:center;transition:all .25s}
.infra-card:hover{background:rgba(255,255,255,.04);transform:translateY(-3px);border-color:var(--line3)}
.infra-logo{width:48px;height:48px;border-radius:12px;margin:0 auto 14px;display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:800}
.il-b{background:#0055ee;color:#fff}.il-s{background:#6655cc;color:#fff}.il-c{background:#00bb88;color:#002a1e}.il-su{background:#1a1a2e;color:#e2c06a;font-size:10px}
.infra-name{font-size:14px;font-weight:600;color:var(--white);margin-bottom:3px}
.infra-role{font-size:10px;color:var(--gold);text-transform:uppercase;letter-spacing:.08em;margin-bottom:9px;font-weight:600}
.infra-desc{font-size:12px;color:var(--muted);line-height:1.5}

/* CTA */
.cta-wrap{padding:120px 52px;text-align:center;position:relative;overflow:hidden;z-index:1}
.cta-glow{position:absolute;bottom:-80px;left:50%;transform:translateX(-50%);width:700px;height:400px;background:radial-gradient(ellipse,rgba(200,164,74,.09) 0%,transparent 70%);pointer-events:none}
.cta-box{max-width:680px;margin:0 auto;border:1px solid rgba(200,164,74,.18);border-radius:28px;padding:72px 60px;background:rgba(200,164,74,.025);position:relative}
.cta-sub{font-size:17px;color:var(--subtle);margin-bottom:40px;font-weight:300}
.form-row{display:flex;gap:10px;max-width:460px;margin:0 auto}
.form-input{flex:1;background:rgba(255,255,255,.06);border:1px solid var(--line2);border-radius:100px;padding:14px 22px;font-size:14px;color:var(--white);font-family:'DM Sans',sans-serif;outline:none;transition:border-color .2s}
.form-input::placeholder{color:var(--muted)}
.form-input:focus{border-color:rgba(200,164,74,.4)}
.form-btn{background:var(--gold);color:var(--ink);border:none;border-radius:100px;padding:14px 26px;font-size:14px;font-weight:600;cursor:pointer;font-family:'DM Sans',sans-serif;transition:all .2s;white-space:nowrap}
.form-btn:hover{background:var(--gold2);transform:translateY(-1px)}
.form-note{font-size:12px;color:var(--muted);margin-top:12px}

/* REGIONS */
.regions{display:flex;gap:10px;flex-wrap:wrap;margin-top:20px}
.region{display:flex;align-items:center;gap:6px;padding:6px 14px;border-radius:100px;border:1px solid var(--line2);background:rgba(255,255,255,.02);font-size:12px;color:var(--dim)}
.region-dot{width:6px;height:6px;border-radius:50%;background:var(--green)}

footer{border-top:1px solid var(--line);padding:32px 52px;display:flex;align-items:center;justify-content:space-between;position:relative;z-index:1}
.footer-logo{font-family:'DM Serif Display',serif;font-size:18px;color:var(--white)}
.footer-logo span{color:var(--gold)}
.footer-links{display:flex;gap:28px;list-style:none}
.footer-links a{font-size:13px;color:var(--muted);text-decoration:none;transition:color .2s}
.footer-links a:hover{color:var(--white)}
.footer-copy{font-size:12px;color:var(--muted)}

.fade-up{opacity:0;transform:translateY(22px);animation:fadeUp .7s ease forwards}
@keyframes fadeUp{to{opacity:1;transform:translateY(0)}}
.d1{animation-delay:.08s}.d2{animation-delay:.18s}.d3{animation-delay:.3s}.d4{animation-delay:.44s}.d5{animation-delay:.58s}

@media(max-width:960px){
  nav{padding:0 24px}.nav-links{display:none}
  .section,.section-full{padding:64px 24px}
  .problem-layout{grid-template-columns:1fr}
  .problem-visual{aspect-ratio:16/9}
  .bento{grid-template-columns:1fr}.bento-card.span2{grid-column:span 1}
  .bento-visual{display:none}
  .infra-grid{grid-template-columns:1fr 1fr}
  .hero-stats{flex-wrap:wrap}.stat{flex:1;min-width:110px}
  footer{flex-direction:column;gap:16px;text-align:center}
  .form-row{flex-direction:column}
  .cta-box{padding:44px 24px}.cta-wrap{padding:72px 24px}
  .flow-step{grid-template-columns:48px 1fr;gap:16px}
  .flow-circle{width:48px;height:48px;font-size:18px}
}
</style>
</head>
<body>

<nav>
  <a href="#" class="logo">Collar<span>.</span></a>
  <ul class="nav-links">
    <li><a href="#como-funciona">How it works</a></li>
    <li><a href="#beneficios">For agencies</a></li>
    <li><a href="#infraestructura">Infrastructure</a></li>
    <li><a href="#contacto" class="nav-cta">Join the waitlist</a></li>
  </ul>
</nav>

<!-- HERO -->
<div class="hero">
  <div class="hero-bg-img"></div>
  <div class="hero-grad"></div>
  <div class="hero-grid"></div>
  <div class="hero-fade"></div>

  <div class="badge fade-up"><div class="bdot"></div>Now open — Venezuela · Colombia · Panama · Mexico</div>
  <h1 class="fade-up d1">Receive dollars from<br>the US. <em>In minutes.</em></h1>
  <p class="hero-sub fade-up d2">
    Collar gives real estate agencies in Latin America a USDC wallet that receives payments directly from U.S. buyers — no bank account in the US required, no wire delays, no intermediaries.
  </p>
  <div class="hero-actions fade-up d3">
    <a href="#contacto" class="btn-primary">Join the waitlist</a>
    <a href="#como-funciona" class="btn-ghost">See how it works →</a>
  </div>
  <div class="hero-stats fade-up d4">
    <div class="stat">
      <div class="stat-num">&lt;<span>1h</span></div>
      <div class="stat-label">Funds in your wallet</div>
    </div>
    <div class="stat">
      <div class="stat-num">1<span>:1</span></div>
      <div class="stat-label">USD-backed USDC</div>
    </div>
    <div class="stat">
      <div class="stat-num">0</div>
      <div class="stat-label">US bank account needed</div>
    </div>
    <div class="stat">
      <div class="stat-num">24<span>/7</span></div>
      <div class="stat-label">Available to withdraw</div>
    </div>
  </div>
</div>

<!-- STRIP -->
<div class="strip">
  <span class="strip-label">Powered by</span>
  <div class="partner-pill"><div class="pi pi-b">B</div> Bridge</div>
  <div class="partner-pill"><div class="pi pi-s">✦</div> Stellar</div>
  <div class="partner-pill"><div class="pi pi-c">$</div> Circle USDC</div>
  <div class="partner-pill"><div class="pi pi-t">S</div> Sumsub</div>
</div>

<!-- PROBLEMA -->
<section class="section" id="problema">
  <div class="problem-layout">
    <div>
      <p class="section-label">The problem</p>
      <h2>Getting paid in dollars<br>from the US is <em>broken.</em></h2>
      <p class="intro">Real estate agencies in LATAM lose deals every week because there's no simple way to receive USD from abroad.</p>
      <ul class="pain-list">
        <li class="pain-item">
          <div class="pain-icon">🏦</div>
          <div><div class="pain-title">You need a US bank account you don't have</div><div class="pain-desc">Traditional wire transfers require both parties to have US bank accounts. Most agencies in LATAM don't — and getting one takes months.</div></div>
        </li>
        <li class="pain-item">
          <div class="pain-icon">⏳</div>
          <div><div class="pain-title">International wires take 5 to 15 days</div><div class="pain-desc">By the time the money arrives, the deal has often fallen through. Buyers lose confidence and sellers lose patience.</div></div>
        </li>
        <li class="pain-item">
          <div class="pain-icon">💸</div>
          <div><div class="pain-title">Banks charge 3–5% in fees</div><div class="pain-desc">On a $50,000 transaction, that's up to $2,500 lost in commissions, exchange rate spreads, and intermediary fees.</div></div>
        </li>
        <li class="pain-item">
          <div class="pain-icon">🔓</div>
          <div><div class="pain-title">No guarantee for either party</div><div class="pain-desc">Buyers won't wire money without a guarantee. Sellers won't sign without seeing funds. There's no infrastructure to bridge that gap.</div></div>
        </li>
      </ul>
    </div>
    <div class="problem-visual">
      <img src="https://images.unsplash.com/photo-1582407947304-fd86f28f81a8?w=900&q=80" alt="Real estate LATAM">
      <div class="problem-overlay">
        <div class="problem-overlay-title">The deal you lose every month</div>
        <div class="problem-overlay-sub">A buyer in Miami, ready to pay. No infrastructure to receive it.</div>
      </div>
    </div>
  </div>
</section>

<!-- CÓMO FUNCIONA -->
<div class="section-full" id="como-funciona">
  <div class="section-full-inner">
    <p class="section-label">How it works</p>
    <h2>Three steps from offer<br>to <em>USDC in your wallet.</em></h2>
    <p class="intro" style="margin-bottom:0">No US bank account. No wire delays. No complexity on your side.</p>

    <div style="display:grid;grid-template-columns:1fr 1fr;gap:80px;align-items:start;margin-top:56px">
      <div class="flow-wrap">

        <div class="flow-step">
          <div class="flow-circle">1</div>
          <div class="flow-body">
            <div class="flow-who">Your agency</div>
            <div class="flow-title">You onboard and get verified</div>
            <div class="flow-desc">Sign up on Collar, complete identity verification through Sumsub, and activate your USDC wallet. Takes less than 10 minutes.</div>
            <span class="flow-tag ft-collar">Collar + Sumsub KYC</span>
          </div>
        </div>

        <div class="flow-step">
          <div class="flow-circle">2</div>
          <div class="flow-body">
            <div class="flow-who">Your buyer in the US</div>
            <div class="flow-title">Buyer sends USD from their US bank</div>
            <div class="flow-desc">You share Collar's payment link with your buyer. They send USD via ACH or wire from any US bank — the same way they'd pay any bill. No crypto knowledge needed on their side.</div>
            <span class="flow-tag ft-bridge">via Bridge · NMLS #2450917</span>
          </div>
        </div>

        <div class="flow-step">
          <div class="flow-circle">3</div>
          <div class="flow-body">
            <div class="flow-who">Automatic</div>
            <div class="flow-title">USDC arrive in your wallet</div>
            <div class="flow-desc">Bridge converts the USD to USDC. Collar routes the USDC directly to your agency's Stellar wallet. Funds are available within the hour. No routing number, no bank account on your side required.</div>
            <span class="flow-tag ft-chain">Stellar blockchain</span>
          </div>
        </div>

        <div class="flow-step">
          <div class="flow-circle">4</div>
          <div class="flow-body">
            <div class="flow-who">Your wallet</div>
            <div class="flow-title">You control your USDC</div>
            <div class="flow-desc">Your USDC are yours. Pay your seller directly from your Collar wallet, hold them as digital dollars, or convert to local currency via Binance, Bitso, or any exchange of your choice — whenever you want.</div>
            <span class="flow-tag ft-free">Your funds, your decision</span>
          </div>
        </div>

      </div>

      <!-- Wallet mockup -->
      <div style="position:sticky;top:88px;display:flex;flex-direction:column;gap:20px">
        <img src="https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=800&q=80" alt="Real estate" style="width:100%;aspect-ratio:16/9;object-fit:cover;border-radius:var(--r3);filter:grayscale(15%) brightness(.65)">
        <div class="wallet-card">
          <div class="wc-header">
            <div>
              <div class="wc-name">Realty Margarita — Agency</div>
              <div class="wc-sub">USDC Wallet · Stellar Network</div>
            </div>
            <div class="wc-badge">● Active</div>
          </div>
          <div class="wc-balance">$47,200</div>
          <div class="wc-balance-label">USDC available · 1 USDC = 1 USD</div>
          <div class="wc-divider"></div>
          <div class="wc-row"><span class="wc-row-label">Last received</span><span class="wc-row-val green">+$30,000 USDC</span></div>
          <div class="wc-row"><span class="wc-row-label">From</span><span class="wc-row-val">Buyer · Miami, FL</span></div>
          <div class="wc-row"><span class="wc-row-label">Time to arrive</span><span class="wc-row-val gold">38 minutes</span></div>
          <div class="wc-txs">
            <div class="wc-tx-label">Recent transactions</div>
            <div class="wc-tx">
              <div><div class="wc-tx-name">Carlos M. — Casa Playa El Agua</div><div class="wc-tx-time">Today, 2:14pm</div></div>
              <div class="wc-tx-amt">+$30,000</div>
            </div>
            <div class="wc-tx">
              <div><div class="wc-tx-name">Andrea L. — Apto Pampatar</div><div class="wc-tx-time">Yesterday, 11:08am</div></div>
              <div class="wc-tx-amt">+$12,500</div>
            </div>
            <div class="wc-tx">
              <div><div class="wc-tx-name">Robert K. — Villa Porlamar</div><div class="wc-tx-time">Mar 18, 9:45am</div></div>
              <div class="wc-tx-amt">+$22,000</div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- BENEFICIOS -->
<section class="section" id="beneficios">
  <p class="section-label">For your agency</p>
  <h2>Everything you need.<br><em>Nothing you don't.</em></h2>

  <div class="bento">
    <div class="bento-card span2" style="position:relative;min-height:200px">
      <div class="bento-visual"><img src="https://images.unsplash.com/photo-1448630360428-65456885c650?w=800&q=80" alt="Real estate deal"></div>
      <span class="bento-icon">💳</span>
      <div class="bento-title">Your own USDC wallet — no US bank needed</div>
      <div class="bento-desc">Collar gives your agency a dedicated USDC wallet on Stellar. You receive dollar-denominated payments from US buyers without needing a bank account in the United States. Your wallet, your funds, your control.</div>
      <div class="pill-row">
        <span class="pill pill-gold">Non-custodial</span>
        <span class="pill pill-green">1:1 USD backed</span>
        <span class="pill pill-blue">Stellar network</span>
      </div>
    </div>

    <div class="bento-card">
      <span class="bento-icon">⚡</span>
      <div class="bento-title">Funds in under an hour</div>
      <div class="bento-desc">From the moment the buyer sends their ACH or wire, your USDC arrive in under 60 minutes. No 5-day waits, no bank holidays, no lost transactions.</div>
    </div>

    <div class="bento-card">
      <span class="bento-icon">🔐</span>
      <div class="bento-title">Simple 10-minute onboarding</div>
      <div class="bento-desc">Complete your KYC/KYB verification through Sumsub directly on Collar's platform. No paperwork, no branch visits, no waiting weeks for approval.</div>
    </div>

    <div class="bento-card">
      <span class="bento-icon">🌎</span>
      <div class="bento-title">Convert when you want</div>
      <div class="bento-desc">Hold USDC as stable dollars or convert to local currency through Binance, Bitso, or any exchange. You decide when and how to access your money.</div>
    </div>

    <div class="bento-card">
      <span class="bento-icon">📊</span>
      <div class="bento-title">Full transaction dashboard</div>
      <div class="bento-desc">See every payment, every transaction hash, and your complete history in one place. Share it with your sellers as proof of funds at any moment.</div>
    </div>

    <div class="bento-card">
      <span class="bento-icon">🤝</span>
      <div class="bento-title">Pay your sellers directly</div>
      <div class="bento-desc">Once the payment is received, USDC are send automaticlly to your sellers from your Collar wallet. Instant, on-chain, verifiable — no intermediaries involved.</div>
    </div>
  </div>

  <!-- Regions -->
  <div style="margin-top:56px;padding:36px;border:1px solid var(--line2);border-radius:var(--r3);background:rgba(255,255,255,.02)">
    <p class="section-label" style="margin-bottom:12px">Available in</p>
    <div class="regions">
      <div class="region"><div class="region-dot"></div>Venezuela</div>
      <div class="region"><div class="region-dot"></div>Colombia</div>
      <div class="region"><div class="region-dot"></div>Panama</div>
      <div class="region"><div class="region-dot"></div>Mexico</div>
      <div class="region" style="border-style:dashed;opacity:.5"><div class="region-dot" style="background:var(--muted)"></div>More coming soon</div>
    </div>
  </div>
</section>

<!-- INFRAESTRUCTURA -->
<div class="section-full" id="infraestructura">
  <div class="section-full-inner" style="text-align:center">
    <p class="section-label">Infrastructure</p>
    <h2>Built on technology<br><em>regulated and trusted globally.</em></h2>
    <p class="intro" style="margin:0 auto">Every component of Collar runs on licensed, audited, enterprise-grade infrastructure.</p>

    <div class="infra-grid">
      <div class="infra-card">
        <div class="infra-logo il-b">B</div>
        <div class="infra-name">Bridge</div>
        <div class="infra-role">US payments</div>
        <div class="infra-desc">Licensed money transmission (NMLS #2450917). Acquired by Stripe. Converts USD from US buyers to USDC instantly.</div>
      </div>
      <div class="infra-card">
        <div class="infra-logo il-s">✦</div>
        <div class="infra-name">Stellar</div>
        <div class="infra-role">Blockchain</div>
        <div class="infra-desc">Enterprise-grade blockchain built for financial settlement. Fast, low-cost transactions with full on-chain transparency.</div>
      </div>
      <div class="infra-card">
        <div class="infra-logo il-c">$</div>
        <div class="infra-name">Circle USDC</div>
        <div class="infra-role">Digital dollar</div>
        <div class="infra-desc">The world's most trusted regulated digital dollar. 1:1 USD-backed, fully audited, redeemable at any time.</div>
      </div>
      <div class="infra-card">
        <div class="infra-logo il-su">KYC</div>
        <div class="infra-name">Sumsub</div>
        <div class="infra-role">Identity verification</div>
        <div class="infra-desc">Global KYC/KYB provider used by Revolut, Binance, and 2,000+ companies. Verifies agencies in minutes, not weeks.</div>
      </div>
    </div>
  </div>
</div>

<!-- CTA -->
<div class="cta-wrap" id="contacto">
  <div class="cta-glow"></div>
  <div class="cta-box">
    <p class="section-label">Early access</p>
    <h2>Start receiving dollars<br>from the US <em>this week.</em></h2>
    <p class="cta-sub">Limited spots for founding agencies in Venezuela, Colombia, Panama, and Mexico. Zero onboarding cost for early partners.</p>
    <div class="form-row">
      <input type="email" class="form-input" placeholder="Your agency email">
      <button class="form-btn" id="submit-btn">Join the waitlist</button>
    </div>
    <p class="form-note">We respond within 24 hours. No spam.</p>
  </div>
</div>

<footer>
  <div class="footer-logo">Collar<span>.</span></div>
  <ul class="footer-links">
    <li><a href="#como-funciona">How it works</a></li>
    <li><a href="#beneficios">For agencies</a></li>
    <li><a href="#infraestructura">Infrastructure</a></li>
    <li><a href="#contacto">Contact</a></li>
  </ul>
  <div class="footer-copy">© 2026 Collar Acquisitions LLC · Florida, United States</div>
</footer>

<script>
const io = new IntersectionObserver(entries => {
  entries.forEach(e => { if(e.isIntersecting){ e.target.style.opacity='1'; e.target.style.transform='translateY(0)'; }});
}, {threshold:0.07});
document.querySelectorAll('.pain-item,.bento-card,.flow-step,.infra-card,.wc-tx,.problem-visual').forEach(el => {
  el.style.opacity='0'; el.style.transform='translateY(16px)';
  el.style.transition='opacity .55s ease, transform .55s ease';
  io.observe(el);
});
document.querySelectorAll('.bento-card').forEach((el,i) => { el.style.transitionDelay=(i*.06)+'s'; });
document.querySelectorAll('.flow-step').forEach((el,i) => { el.style.transitionDelay=(i*.08)+'s'; });
document.querySelectorAll('.wc-tx').forEach((el,i) => { el.style.transitionDelay=(i*.1)+'s'; });
document.getElementById('submit-btn').addEventListener('click', () => {
  const inp = document.querySelector('.form-input');
  if(inp.value && inp.value.includes('@')){
    inp.value=''; inp.placeholder='✓ You\'re on the list — we\'ll reach out soon';
    inp.style.borderColor='rgba(40,212,154,.4)'; inp.style.color='#28d49a';
    const btn = document.getElementById('submit-btn');
    btn.textContent='Done ✓'; btn.style.background='#28d49a';
  }
});
</script>
</body>
</html>
