<!DOCTYPE html>
<html lang="it">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover" />
  <meta name="theme-color" content="#ffd6e8" />
  <meta name="apple-mobile-web-app-capable" content="yes" />
  <meta name="apple-mobile-web-app-status-bar-style" content="default" />
  <meta name="apple-mobile-web-app-title" content="Buon Compleanno" />
  <title>Buon Compleanno ✨ Il Tuo Regalo Extra</title>

  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;0,700;1,600&family=Quicksand:wght@500;600;700&display=swap" rel="stylesheet" />

  <style>
    :root {
      --pink-50: #fff0f6;
      --pink-100: #ffe0ed;
      --pink-200: #ffc2dc;
      --pink-300: #ff94c2;
      --pink-400: #ff5c9e;
      --pink-500: #ec2d79;
      --pink-600: #c9185b;
      --text-dark: #4a1530;
      --text-muted: #7f4160;
      --glass-bg: rgba(255, 255, 255, 0.80);
      --glass-border: rgba(255, 255, 255, 0.94);
      --shadow-soft: 0 18px 46px rgba(236, 45, 121, 0.16);
      --shadow-card: 0 10px 26px rgba(201, 24, 91, 0.10);
      --safe-top: env(safe-area-inset-top, 0px);
      --safe-bottom: env(safe-area-inset-bottom, 0px);
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      -webkit-tap-highlight-color: transparent;
    }

    html {
      height: 100%;
      overflow-x: hidden;
      -webkit-text-size-adjust: 100%;
    }

    body {
      min-height: 100vh;
      min-height: 100dvh;
      width: 100%;
      font-family: 'Quicksand', -apple-system, BlinkMacSystemFont, sans-serif;
      color: var(--text-dark);
      overflow-x: hidden;
      touch-action: manipulation;
      background: linear-gradient(-45deg, #ffe3ef, #ffd1e6, #fff0f6, #ffc2df, #ffe9f3);
      background-size: 400% 400%;
      -webkit-animation: gradientFlow 16s ease infinite;
      animation: gradientFlow 16s ease infinite;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: calc(18px + var(--safe-top)) 14px calc(24px + var(--safe-bottom));
      position: relative;
    }

    @keyframes gradientFlow {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    /* Sfere luminose morbide */
    .bg-orb {
      position: fixed;
      border-radius: 50%;
      -webkit-filter: blur(55px);
      filter: blur(55px);
      opacity: 0.5;
      pointer-events: none;
      z-index: 0;
      will-change: transform;
      animation: orbFloat 14s ease-in-out infinite alternate;
    }
    .orb-1 { width: 250px; height: 250px; background: #ff85b8; top: -80px; left: -80px; }
    .orb-2 { width: 290px; height: 290px; background: #ffb3d4; bottom: -90px; right: -90px; animation-delay: -5s; }
    .orb-3 { width: 190px; height: 190px; background: #ffd1e8; top: 45%; left: 55%; animation-delay: -9s; }

    @keyframes orbFloat {
      0% { transform: translate3d(0, 0, 0) scale(1); }
      100% { transform: translate3d(26px, -22px, 0) scale(1.1); }
    }

    /* Canvas Retina per petali/cuori e coriandoli */
    #ambient-canvas,
    #confetti-canvas {
      position: fixed;
      inset: 0;
      width: 100%;
      height: 100%;
      pointer-events: none;
    }
    #ambient-canvas { z-index: 1; }
    #confetti-canvas { z-index: 50; }

    /* Card principale effetto vetro compatibile Safari */
    .app-shell {
      position: relative;
      z-index: 10;
      width: 100%;
      max-width: 720px;
      background: var(--glass-bg);
      -webkit-backdrop-filter: blur(18px);
      backdrop-filter: blur(18px);
      border: 1.5px solid var(--glass-border);
      border-radius: 30px;
      box-shadow: var(--shadow-soft), inset 0 1px 0 rgba(255, 255, 255, 0.95);
      padding: clamp(22px, 5vw, 48px) clamp(18px, 4.5vw, 46px);
      overflow: hidden;
      animation: shellEntrance 0.8s cubic-bezier(0.22, 1, 0.36, 1) forwards;
    }

    @keyframes shellEntrance {
      from { opacity: 0; transform: translateY(24px) scale(0.97); }
      to { opacity: 1; transform: translateY(0) scale(1); }
    }

    .app-shell::before {
      content: "";
      position: absolute;
      top: -55px;
      right: -55px;
      width: 160px;
      height: 160px;
      background: radial-gradient(circle, rgba(255, 148, 194, 0.35), transparent 70%);
      pointer-events: none;
    }

    /* Schermate */
    .screen {
      display: none;
      opacity: 0;
      transform: translateY(16px);
    }
    .screen.active {
      display: block;
      animation: screenIn 0.48s cubic-bezier(0.22, 1, 0.36, 1) forwards;
    }

    @keyframes screenIn {
      from { opacity: 0; transform: translateY(18px) scale(0.985); }
      to { opacity: 1; transform: translateY(0) scale(1); }
    }

    /* ==================== SCHERMATA 0: AUGURI ==================== */
    .hero {
      text-align: center;
      padding: 8px 0 4px;
    }

    .gift-badge {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      width: 82px;
      height: 82px;
      border-radius: 26px;
      background: linear-gradient(135deg, #ff7eb3, #ec2d79);
      box-shadow: 0 14px 30px rgba(236, 45, 121, 0.3);
      font-size: 2.35rem;
      margin-bottom: 20px;
      position: relative;
      animation: floatGift 3.4s ease-in-out infinite;
      cursor: pointer;
      transition: transform 0.2s ease;
    }
    .gift-badge:active { transform: scale(0.92); }
    .gift-badge::after {
      content: "✨";
      position: absolute;
      top: -9px;
      right: -9px;
      font-size: 1.25rem;
      animation: twinkle 2s ease-in-out infinite;
    }

    @keyframes floatGift {
      0%, 100% { transform: translateY(0) rotate(0deg); }
      50% { transform: translateY(-8px) rotate(2.5deg); }
    }

    @keyframes twinkle {
      0%, 100% { transform: scale(1) rotate(0deg); opacity: 1; }
      50% { transform: scale(1.25) rotate(18deg); opacity: 0.7; }
    }

    .pill-label {
      display: inline-block;
      padding: 6px 15px;
      border-radius: 999px;
      background: rgba(255, 255, 255, 0.9);
      border: 1px solid var(--pink-200);
      color: var(--pink-600);
      font-size: 0.76rem;
      font-weight: 700;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      margin-bottom: 14px;
      box-shadow: 0 4px 12px rgba(236, 45, 121, 0.08);
    }

    h1.hero-title {
      font-family: 'Playfair Display', Georgia, serif;
      font-size: clamp(2rem, 8.2vw, 3.3rem);
      line-height: 1.15;
      margin-bottom: 16px;
      background: linear-gradient(110deg, #b51758 0%, #ff4d94 45%, #d61f69 65%, #ff82b5 100%);
      background-size: 220% auto;
      -webkit-background-clip: text;
      background-clip: text;
      -webkit-text-fill-color: transparent;
      color: transparent;
      animation: shimmerText 5s linear infinite;
    }

    @keyframes shimmerText {
      to { background-position: 220% center; }
    }

    .hero-subtitle {
      max-width: 540px;
      margin: 0 auto 28px;
      font-size: clamp(0.98rem, 3.8vw, 1.12rem);
      line-height: 1.65;
      color: var(--text-muted);
      font-weight: 500;
    }
    .hero-subtitle strong {
      color: var(--pink-600);
      font-weight: 700;
    }

    /* Bottoni */
    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 9px;
      min-height: 50px;
      border: none;
      border-radius: 999px;
      padding: 13px 28px;
      font-family: inherit;
      font-size: 1rem;
      font-weight: 700;
      cursor: pointer;
      -webkit-user-select: none;
      user-select: none;
      transition: transform 0.2s cubic-bezier(0.22, 1, 0.36, 1), box-shadow 0.2s ease, background 0.2s ease;
      position: relative;
      overflow: hidden;
    }

    .btn-primary {
      background: linear-gradient(135deg, #ff5e9c 0%, #ec2d79 55%, #c9185b 100%);
      color: #fff;
      box-shadow: 0 10px 24px rgba(236, 45, 121, 0.34);
    }
    .btn-primary::before {
      content: "";
      position: absolute;
      top: 0;
      left: -120%;
      width: 70%;
      height: 100%;
      background: linear-gradient(120deg, transparent, rgba(255, 255, 255, 0.38), transparent);
      transition: left 0.65s ease;
    }
    .btn-primary:hover::before { left: 140%; }
    .btn-primary:active { transform: scale(0.96); }

    .btn-secondary {
      background: rgba(255, 255, 255, 0.92);
      color: var(--pink-600);
      border: 1.5px solid var(--pink-200);
      padding: 12px 22px;
    }
    .btn-secondary:active {
      transform: scale(0.96);
      background: #fff;
    }

    /* ==================== SCHERMATA 1: TASTO NO CHE SCAPPA ==================== */
    .accept-screen {
      text-align: center;
      padding: 4px 0;
    }

    .accept-emoji {
      font-size: 2.7rem;
      display: inline-block;
      margin-bottom: 10px;
      animation: floatGift 3s ease-in-out infinite;
    }

    .accept-arena {
      position: relative;
      width: 100%;
      height: clamp(220px, 34dvh, 270px);
      margin: 18px 0 14px;
      border-radius: 24px;
      background: linear-gradient(145deg, rgba(255, 255, 255, 0.74), rgba(255, 224, 237, 0.5));
      border: 2px dashed rgba(255, 148, 194, 0.75);
      overflow: hidden;
      touch-action: none;
      box-shadow: inset 0 6px 20px rgba(236, 45, 121, 0.06);
    }

    .btn-runaway-no {
      position: absolute;
      min-width: 112px;
      min-height: 48px;
      padding: 12px 30px;
      border-radius: 999px;
      border: 2px solid var(--pink-400);
      background: linear-gradient(135deg, #ffffff 0%, #ffe6f1 100%);
      color: var(--pink-600);
      font-family: inherit;
      font-size: 1.05rem;
      font-weight: 700;
      letter-spacing: 0.08em;
      cursor: pointer;
      -webkit-user-select: none;
      user-select: none;
      touch-action: none;
      box-shadow: 0 10px 22px rgba(236, 45, 121, 0.18);
      transition: left 0.2s cubic-bezier(0.22, 1, 0.36, 1),
                  top 0.2s cubic-bezier(0.22, 1, 0.36, 1),
                  transform 0.2s cubic-bezier(0.22, 1, 0.36, 1);
      will-change: left, top, transform;
      z-index: 2;
    }

    .secret-accept-wrap {
      min-height: 50px;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-top: 4px;
    }

    .secret-accept-link {
      -webkit-appearance: none;
      appearance: none;
      border: 1px solid transparent;
      background: transparent;
      font-family: inherit;
      font-size: 0.82rem;
      line-height: 1.4;
      font-weight: 700;
      letter-spacing: 0.04em;
      color: var(--pink-600);
      padding: 10px 16px;
      border-radius: 999px;
      cursor: pointer;
      opacity: 0;
      transform: translateY(10px) scale(0.96);
      pointer-events: none;
      transition: opacity 0.8s ease, transform 0.7s cubic-bezier(0.22, 1, 0.36, 1), background 0.25s ease;
    }

    .secret-accept-link.visible {
      opacity: 1;
      transform: translateY(0) scale(1);
      pointer-events: auto;
      animation: gentlePulse 2.4s ease-in-out 0.9s infinite;
    }

    .secret-accept-link:active,
    .secret-accept-link:hover {
      background: rgba(255, 255, 255, 0.94);
      border-color: var(--pink-200);
      box-shadow: 0 6px 16px rgba(236, 45, 121, 0.16);
    }

    @keyframes gentlePulse {
      0%, 100% { transform: scale(1); }
      50% { transform: scale(1.04); }
    }

    /* ==================== WIZARD ==================== */
    .wizard-header { margin-bottom: 22px; }

    .steps-nav {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 6px;
      margin-bottom: 12px;
    }

    .step-indicator {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 7px;
      font-size: 0.84rem;
      font-weight: 700;
      color: #b47d96;
      transition: color 0.3s ease;
    }
    .step-indicator .dot {
      width: 28px;
      height: 28px;
      flex-shrink: 0;
      border-radius: 50%;
      display: grid;
      place-items: center;
      background: rgba(255, 255, 255, 0.92);
      border: 1.5px solid var(--pink-200);
      font-size: 0.8rem;
      transition: all 0.3s ease;
    }
    .step-indicator.active { color: var(--pink-600); }
    .step-indicator.active .dot {
      background: linear-gradient(135deg, #ff6aa5, #ec2d79);
      border-color: transparent;
      color: #fff;
      box-shadow: 0 5px 14px rgba(236, 45, 121, 0.34);
      transform: scale(1.08);
    }
    .step-indicator.done { color: var(--pink-500); }
    .step-indicator.done .dot {
      background: var(--pink-100);
      border-color: var(--pink-400);
      color: var(--pink-600);
    }

    .progress-track {
      height: 7px;
      width: 100%;
      background: rgba(255, 194, 220, 0.45);
      border-radius: 999px;
      overflow: hidden;
    }
    .progress-fill {
      height: 100%;
      width: 33.33%;
      border-radius: 999px;
      background: linear-gradient(90deg, #ff85b8, #ec2d79);
      transition: width 0.45s cubic-bezier(0.22, 1, 0.36, 1);
    }

    .step-title {
      font-family: 'Playfair Display', Georgia, serif;
      font-size: clamp(1.5rem, 6.2vw, 2.15rem);
      line-height: 1.2;
      color: var(--text-dark);
      margin-bottom: 8px;
      text-align: center;
    }
    .step-desc {
      text-align: center;
      color: var(--text-muted);
      font-size: clamp(0.92rem, 3.6vw, 0.98rem);
      line-height: 1.5;
      margin-bottom: 22px;
    }

    /* Card scelte */
    .options-grid {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 14px;
      margin-bottom: 22px;
    }

    .choice-card {
      position: relative;
      background: rgba(255, 255, 255, 0.86);
      border: 2px solid rgba(255, 194, 220, 0.72);
      border-radius: 22px;
      padding: 18px 16px;
      text-align: left;
      cursor: pointer;
      transition: transform 0.22s cubic-bezier(0.22, 1, 0.36, 1),
                  border-color 0.22s ease,
                  box-shadow 0.22s ease,
                  background 0.22s ease;
      display: flex;
      flex-direction: column;
      gap: 7px;
      width: 100%;
      font-family: inherit;
    }
    .choice-card:active { transform: scale(0.98); }
    .choice-card.selected {
      background: linear-gradient(145deg, #fff 0%, #fff0f7 100%);
      border-color: var(--pink-500);
      box-shadow: 0 12px 26px rgba(236, 45, 121, 0.2);
    }

    @media (hover: hover) {
      .choice-card:hover {
        transform: translateY(-4px);
        background: rgba(255, 255, 255, 0.96);
        border-color: var(--pink-300);
        box-shadow: var(--shadow-card);
      }
      .choice-card.selected:hover { border-color: var(--pink-500); }
    }

    .choice-check {
      position: absolute;
      top: 14px;
      right: 14px;
      width: 26px;
      height: 26px;
      border-radius: 50%;
      border: 2px solid var(--pink-200);
      background: #fff;
      display: grid;
      place-items: center;
      font-size: 0.85rem;
      color: transparent;
      transition: all 0.25s cubic-bezier(0.34, 1.56, 0.64, 1);
    }
    .choice-card.selected .choice-check {
      background: linear-gradient(135deg, #ff6aa5, #ec2d79);
      border-color: transparent;
      color: #fff;
      transform: scale(1.08);
    }

    .choice-icon {
      width: 48px;
      height: 48px;
      flex-shrink: 0;
      border-radius: 15px;
      background: linear-gradient(135deg, #ffe0ed, #ffc2dc);
      display: grid;
      place-items: center;
      font-size: 1.5rem;
      margin-bottom: 2px;
      transition: transform 0.25s ease;
    }
    .choice-card.selected .choice-icon { transform: scale(1.06) rotate(-3deg); }

    .choice-body {
      display: flex;
      flex-direction: column;
      gap: 5px;
      min-width: 0;
    }
    .choice-title {
      font-weight: 700;
      font-size: 1.02rem;
      color: var(--text-dark);
      padding-right: 28px;
    }
    .choice-text {
      font-size: 0.88rem;
      line-height: 1.45;
      color: var(--text-muted);
    }
    .choice-tag {
      display: inline-block;
      align-self: flex-start;
      margin-top: 3px;
      padding: 4px 10px;
      border-radius: 999px;
      background: var(--pink-50);
      color: var(--pink-600);
      font-size: 0.73rem;
      font-weight: 700;
    }

    /* Input data e campi testo ottimizzati per Safari iOS */
    .date-box {
      background: rgba(255, 255, 255, 0.88);
      border: 2px solid rgba(255, 194, 220, 0.72);
      border-radius: 22px;
      padding: 16px;
      margin-bottom: 18px;
    }

    .field-label {
      display: block;
      font-weight: 700;
      font-size: 0.9rem;
      color: var(--pink-600);
      margin-bottom: 10px;
    }

    .date-row {
      display: flex;
      gap: 10px;
      flex-wrap: wrap;
      align-items: center;
    }

    .styled-input {
      flex: 1;
      min-width: 0;
      width: 100%;
      min-height: 48px;
      padding: 12px 15px;
      border-radius: 15px;
      border: 1.5px solid var(--pink-200);
      background: #fff;
      font-family: inherit;
      font-size: 16px;
      font-weight: 600;
      color: var(--text-dark);
      outline: none;
      -webkit-appearance: none;
      appearance: none;
      display: block;
      transition: border-color 0.2s ease, box-shadow 0.2s ease;
    }
    .styled-input:focus {
      border-color: var(--pink-500);
      box-shadow: 0 0 0 4px rgba(236, 45, 121, 0.14);
    }

    .chip-toggle {
      min-height: 48px;
      padding: 12px 18px;
      border-radius: 15px;
      border: 1.5px solid var(--pink-200);
      background: var(--pink-50);
      color: var(--pink-600);
      font-family: inherit;
      font-size: 0.92rem;
      font-weight: 700;
      cursor: pointer;
      transition: all 0.2s ease;
    }
    .chip-toggle.active {
      background: linear-gradient(135deg, #ff6aa5, #ec2d79);
      color: #fff;
      border-color: transparent;
      box-shadow: 0 8px 18px rgba(236, 45, 121, 0.25);
    }

    .moment-grid {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 10px;
      margin-bottom: 22px;
    }

    .moment-card {
      min-height: 54px;
      background: rgba(255, 255, 255, 0.86);
      border: 2px solid rgba(255, 194, 220, 0.68);
      border-radius: 17px;
      padding: 12px 14px;
      cursor: pointer;
      display: flex;
      align-items: center;
      gap: 10px;
      text-align: left;
      font-family: inherit;
      font-size: 0.94rem;
      font-weight: 700;
      color: var(--text-dark);
      transition: all 0.2s ease;
    }
    .moment-card span.m-ico { font-size: 1.3rem; flex-shrink: 0; }
    .moment-card:active { transform: scale(0.97); }
    .moment-card.selected {
      background: linear-gradient(135deg, #fff, #ffeaf3);
      border-color: var(--pink-500);
      color: var(--pink-600);
      box-shadow: 0 8px 20px rgba(236, 45, 121, 0.16);
    }

    .extra-input-wrap {
      margin-top: -8px;
      margin-bottom: 18px;
      animation: screenIn 0.35s ease forwards;
    }

    .wizard-actions {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
      margin-top: 8px;
    }

    /* ==================== BUONO REGALO FINALE ==================== */
    .ticket-wrap { text-align: center; }

    .ticket {
      position: relative;
      background: linear-gradient(145deg, #ffffff 0%, #fff0f7 55%, #ffe0ef 100%);
      border: 2px solid #ff9ec7;
      border-radius: 26px;
      padding: 22px 18px;
      margin: 18px 0 24px;
      box-shadow: 0 16px 38px rgba(236, 45, 121, 0.18);
      overflow: hidden;
      text-align: left;
    }

    .ticket::before {
      content: "";
      position: absolute;
      inset: 0;
      background: linear-gradient(
        115deg,
        transparent 25%,
        rgba(255, 255, 255, 0.65) 45%,
        rgba(255, 182, 217, 0.28) 55%,
        transparent 75%
      );
      background-size: 250% 250%;
      animation: foilShine 5s ease-in-out infinite;
      pointer-events: none;
    }

    @keyframes foilShine {
      0% { background-position: 200% 0%; }
      50% { background-position: -100% 100%; }
      100% { background-position: 200% 0%; }
    }

    .ticket-top {
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 8px;
      padding-bottom: 14px;
      margin-bottom: 16px;
      border-bottom: 2px dashed rgba(236, 45, 121, 0.28);
      position: relative;
      z-index: 1;
    }
    .ticket-brand {
      font-family: 'Playfair Display', Georgia, serif;
      font-size: 1.2rem;
      font-weight: 700;
      color: var(--pink-600);
    }
    .ticket-code {
      font-size: 0.72rem;
      font-weight: 700;
      letter-spacing: 0.07em;
      padding: 5px 11px;
      border-radius: 999px;
      background: linear-gradient(135deg, #ff7eb3, #ec2d79);
      color: #fff;
    }

    .ticket-rows {
      display: grid;
      gap: 12px;
      position: relative;
      z-index: 1;
    }

    .ticket-row {
      display: flex;
      align-items: flex-start;
      gap: 12px;
      background: rgba(255, 255, 255, 0.84);
      border-radius: 15px;
      padding: 12px 14px;
      border: 1px solid rgba(255, 194, 220, 0.65);
    }
    .ticket-row-icon { font-size: 1.35rem; line-height: 1; margin-top: 2px; flex-shrink: 0; }
    .ticket-row-label {
      font-size: 0.72rem;
      text-transform: uppercase;
      letter-spacing: 0.08em;
      color: var(--pink-500);
      font-weight: 700;
      margin-bottom: 2px;
    }
    .ticket-row-value {
      font-size: 0.98rem;
      font-weight: 700;
      color: var(--text-dark);
      word-break: break-word;
    }

    .final-actions {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
      justify-content: center;
    }

    /* Toast */
    .toast {
      position: fixed;
      bottom: calc(20px + var(--safe-bottom));
      left: 50%;
      max-width: calc(100vw - 32px);
      text-align: center;
      transform: translateX(-50%) translateY(90px);
      background: linear-gradient(135deg, #c9185b, #ec2d79);
      color: #fff;
      padding: 12px 22px;
      border-radius: 999px;
      font-weight: 700;
      font-size: 0.9rem;
      box-shadow: 0 12px 28px rgba(201, 24, 91, 0.35);
      z-index: 100;
      opacity: 0;
      transition: transform 0.35s cubic-bezier(0.22, 1, 0.36, 1), opacity 0.3s ease;
      pointer-events: none;
    }
    .toast.show {
      opacity: 1;
      transform: translateX(-50%) translateY(0);
    }

    .shake { animation: shakeAnim 0.38s ease; }
    @keyframes shakeAnim {
      0%, 100% { transform: translateX(0); }
      20% { transform: translateX(-6px); }
      40% { transform: translateX(6px); }
      60% { transform: translateX(-4px); }
      80% { transform: translateX(4px); }
    }

    /* Layout iPhone / smartphone */
    @media (max-width: 600px) {
      body {
        align-items: flex-start;
        padding: calc(14px + var(--safe-top)) 12px calc(22px + var(--safe-bottom));
      }
      .app-shell {
        border-radius: 26px;
        margin: auto 0;
      }
      .hero .btn-primary { width: 100%; }
      .step-indicator {
        flex-direction: column;
        gap: 4px;
        font-size: 0.74rem;
      }
      .options-grid {
        grid-template-columns: 1fr;
        gap: 11px;
      }
      .choice-card {
        flex-direction: row;
        align-items: flex-start;
        gap: 13px;
        padding: 15px 14px;
        border-radius: 20px;
      }
      .choice-icon {
        width: 44px;
        height: 44px;
        font-size: 1.35rem;
        margin-bottom: 0;
      }
      .choice-check {
        top: 13px;
        right: 13px;
        width: 24px;
        height: 24px;
      }
      .date-row {
        flex-direction: column;
        align-items: stretch;
      }
      .chip-toggle { width: 100%; }
      .moment-grid {
        grid-template-columns: 1fr;
        gap: 9px;
      }
      .wizard-actions .btn-secondary {
        flex: 0 0 auto;
        padding: 12px 18px;
        font-size: 0.94rem;
      }
      .wizard-actions .btn-primary {
        flex: 1;
        padding: 12px 18px;
        font-size: 0.95rem;
      }
      .final-actions { flex-direction: column; }
      .final-actions .btn { width: 100%; }
    }
  </style>
</head>
<body>
  <div class="bg-orb orb-1"></div>
  <div class="bg-orb orb-2"></div>
  <div class="bg-orb orb-3"></div>

  <canvas id="ambient-canvas"></canvas>
  <canvas id="confetti-canvas"></canvas>

  <main class="app-shell" id="app-shell">
    <!-- SCHERMATA 0: AUGURI -->
    <section class="screen active" id="screen-hero">
      <div class="hero">
        <div class="gift-badge" id="hero-gift" title="Tocca per i coriandoli!">🎁</div>
        <div><span class="pill-label">Un pensiero speciale solo per te</span></div>
        <h1 class="hero-title">Tanti auguri di<br />Buon Compleanno!</h1>
        <p class="hero-subtitle">
          Perché un giorno così bello merita di essere festeggiato ancora un po'…
          <strong>in aggiunta al regalo che hai già ricevuto, puoi sceglierne anche un altro</strong>,
          creando l'appuntamento perfetto tutto su misura per te.
        </p>
        <button class="btn btn-primary" id="btn-start">
          <span>Vai avanti</span>
          <span>✨</span>
        </button>
      </div>
    </section>

    <!-- SCHERMATA 1: ACCETTAZIONE CON TASTO NO CHE SCAPPA -->
    <section class="screen" id="screen-accept">
      <div class="accept-screen">
        <div class="accept-emoji">🎀</div>
        <div><span class="pill-label">Prima di iniziare…</span></div>
        <h2 class="step-title">Vuoi accettare questo regalo extra?</h2>
        <p class="step-desc" style="margin-bottom: 4px;">
          Scegli pure liberamente qui sotto… se ci riesci 😌
        </p>

        <div class="accept-arena" id="accept-arena">
          <button type="button" class="btn-runaway-no" id="btn-no" tabindex="-1">NO</button>
        </div>

        <div class="secret-accept-wrap">
          <button type="button" class="secret-accept-link" id="btn-secret-accept">
            NON ME L'ASPETTAVO, QUINDI LO ACCETTI??
          </button>
        </div>
      </div>
    </section>

    <!-- SCHERMATA 2: SCELTA DEL REGALO -->
    <section class="screen" id="screen-wizard">
      <div class="wizard-header">
        <div class="steps-nav">
          <div class="step-indicator active" data-step-ind="1">
            <span class="dot">1</span>
            <span class="label-txt">Dove</span>
          </div>
          <div class="step-indicator" data-step-ind="2">
            <span class="dot">2</span>
            <span class="label-txt">Quando</span>
          </div>
          <div class="step-indicator" data-step-ind="3">
            <span class="dot">3</span>
            <span class="label-txt">Con chi</span>
          </div>
        </div>
        <div class="progress-track">
          <div class="progress-fill" id="progress-fill"></div>
        </div>
      </div>

      <!-- STEP 1: DOVE -->
      <div class="step-panel" id="step-1">
        <h2 class="step-title">Dove ti piacerebbe andare?</h2>
        <p class="step-desc">Scegli l'atmosfera che ti fa battere il cuore oggi</p>
        <div class="options-grid" id="where-grid"></div>
      </div>

      <!-- STEP 2: QUANDO -->
      <div class="step-panel" id="step-2" style="display: none;">
        <h2 class="step-title">Quando lo facciamo?</h2>
        <p class="step-desc">Scegli il giorno e il momento perfetto per te</p>

        <div class="date-box">
          <label class="field-label" for="date-input">📅 Scegli una data (oppure lascia fare alla magia)</label>
          <div class="date-row">
            <input type="date" id="date-input" class="styled-input" />
            <button type="button" class="chip-toggle" id="btn-surprise-date">
              ✨ Decidiamo insieme
            </button>
          </div>
        </div>

        <label class="field-label" style="margin-left: 4px;">🕰️ Che momento della giornata preferisci?</label>
        <div class="moment-grid" id="moment-grid"></div>
      </div>

      <!-- STEP 3: CON CHI -->
      <div class="step-panel" id="step-3" style="display: none;">
        <h2 class="step-title">Con chi vuoi andarci?</h2>
        <p class="step-desc">Scegli la tua compagnia ideale per questo appuntamento</p>
        <div class="options-grid" id="who-grid"></div>

        <div class="extra-input-wrap" id="custom-who-wrap" style="display: none;">
          <input
            type="text"
            id="custom-who-input"
            class="styled-input"
            placeholder="Scrivi con chi vorresti condividere questo momento..."
          />
        </div>

        <div class="date-box" style="margin-bottom: 20px;">
          <label class="field-label" for="note-input">💌 Richiesta speciale? (facoltativo)</label>
          <input
            type="text"
            id="note-input"
            class="styled-input"
            placeholder="Es. Dolce al cioccolato, musica romantica, sorpresa..."
          />
        </div>
      </div>

      <div class="wizard-actions">
        <button class="btn btn-secondary" id="btn-back">← Indietro</button>
        <button class="btn btn-primary" id="btn-next">Avanti →</button>
      </div>
    </section>

    <!-- SCHERMATA 3: BUONO REGALO FINALE -->
    <section class="screen" id="screen-result">
      <div class="ticket-wrap">
        <span class="pill-label">✨ Scelta confermata ✨</span>
        <h2 class="step-title" style="margin-top: 6px;">Ecco il tuo Buono Regalo!</h2>
        <p class="step-desc" style="margin-bottom: 10px;">
          Tutto pronto: mandami la tua scelta così posso organizzare ogni dettaglio per te.
        </p>

        <div class="ticket">
          <div class="ticket-top">
            <div class="ticket-brand">Buon Compleanno 🎀</div>
            <div class="ticket-code">PASS VIP • VALIDO SEMPRE</div>
          </div>
          <div class="ticket-rows" id="ticket-summary"></div>
        </div>

        <div class="final-actions">
          <button class="btn btn-primary" id="btn-whatsapp">Invia su WhatsApp 💌</button>
          <button class="btn btn-secondary" id="btn-copy">Copia scelta 📋</button>
          <button class="btn btn-secondary" id="btn-restart">Cambia scelta ↺</button>
        </div>
      </div>
    </section>
  </main>

  <div class="toast" id="toast"></div>

  <script>
    /* =========================================================================
       CONFIGURAZIONE — MODIFICA QUI LE SCELTE O IL TUO NUMERO WHATSAPP
       ========================================================================= */
    const CONFIG = {
      // Inserisci il tuo numero senza "+" o spazi (es. "393331234567") oppure lascia ""
      whatsappNumber: "",

      // Attesa prima della comparsa della scritta segreta (10000 ms = 10 secondi)
      secretPromptDelayMs: 10000,

      whereOptions: [
        {
          id: "lago",
          icon: "🌅",
          title: "Cena Vista Lago",
          desc: "Atmosfera romantica a bordo acqua, luci soffuse e chiacchiere senza fretta.",
          tag: "Romantico"
        },
        {
          id: "camino",
          icon: "🥂",
          title: "Fuga Rustico-Chic & Bollicine",
          desc: "Il calore del camino, piatti curati e un brindisi speciale immersi nella quiete.",
          tag: "Accogliente"
        },
        {
          id: "design",
          icon: "🍸",
          title: "Serata Design & Cocktail",
          desc: "Un locale ricercato e contemporaneo tra cucina d'autore e drink scenografici.",
          tag: "Glamour"
        },
        {
          id: "spa",
          icon: "🫧",
          title: "Giornata Spa & Relax",
          desc: "Acqua calda, massaggi, zero pensieri e tante coccole tutte per te.",
          tag: "Benessere"
        }
      ],

      momentOptions: [
        { id: "pranzo", icon: "☀️", label: "Pranzo rilassante" },
        { id: "aperitivo", icon: "🌇", label: "Aperitivo al tramonto" },
        { id: "cena", icon: "🕯️", label: "Cena a lume di candela" },
        { id: "giornata", icon: "✨", label: "Tutta la giornata" }
      ],

      whoOptions: [
        {
          id: "noi-due",
          icon: "💕",
          title: "Solo io e te",
          desc: "La formula perfetta: noi due, zero distrazioni e tutto il tempo che vogliamo.",
          tag: "Consigliatissimo"
        },
        {
          id: "con-me",
          icon: "👑",
          title: "Con me (ovviamente!)",
          desc: "Scelta VIP altamente approvata da chi ha preparato questa sorpresa.",
          tag: "Scelta top"
        },
        {
          id: "sorpresa",
          icon: "🎀",
          title: "Noi due + sorpresa extra",
          desc: "Stessa compagnia speciale, ma con un piccolo imprevisto dolce lungo la strada.",
          tag: "Misterioso"
        },
        {
          id: "altro",
          icon: "🌷",
          title: "Scelgo io con chi!",
          desc: "Vuoi invitare qualcuno di speciale o fare una dedica? Scrivilo qui sotto.",
          tag: "Personalizzato"
        }
      ]
    };

    const state = {
      step: 1,
      where: null,
      date: "",
      surpriseDate: false,
      moment: null,
      who: null,
      customWho: "",
      note: ""
    };

    let secretPromptTimer = null;
    let lastDodgeTime = 0;

    const shell = document.getElementById("app-shell");
    const screenHero = document.getElementById("screen-hero");
    const screenAccept = document.getElementById("screen-accept");
    const screenWizard = document.getElementById("screen-wizard");
    const screenResult = document.getElementById("screen-result");

    const acceptArena = document.getElementById("accept-arena");
    const btnNo = document.getElementById("btn-no");
    const btnSecretAccept = document.getElementById("btn-secret-accept");

    const progressFill = document.getElementById("progress-fill");
    const btnStart = document.getElementById("btn-start");
    const btnBack = document.getElementById("btn-back");
    const btnNext = document.getElementById("btn-next");
    const dateInput = document.getElementById("date-input");
    const btnSurpriseDate = document.getElementById("btn-surprise-date");
    const customWhoWrap = document.getElementById("custom-who-wrap");
    const customWhoInput = document.getElementById("custom-who-input");
    const noteInput = document.getElementById("note-input");
    const toastEl = document.getElementById("toast");

    const todayISO = new Date().toISOString().split("T")[0];
    dateInput.min = todayISO;

    /* ==================== TASTO NO FUGGITIVO ==================== */
    function centerNoButton() {
      const arenaW = acceptArena.clientWidth;
      const arenaH = acceptArena.clientHeight;
      const btnW = btnNo.offsetWidth;
      const btnH = btnNo.offsetHeight;
      btnNo.style.left = `${Math.max(12, (arenaW - btnW) / 2)}px`;
      btnNo.style.top = `${Math.max(12, (arenaH - btnH) / 2)}px`;
      btnNo.style.transform = "rotate(0deg)";
    }

    function openAcceptScreen() {
      switchScreen(screenAccept);
      btnSecretAccept.classList.remove("visible");
      clearTimeout(secretPromptTimer);
      secretPromptTimer = setTimeout(() => {
        btnSecretAccept.classList.add("visible");
      }, CONFIG.secretPromptDelayMs);

      requestAnimationFrame(() => centerNoButton());
    }

    function dodgeNoButton(event) {
      if (event) {
        event.preventDefault();
        event.stopPropagation();
      }

      const now = Date.now();
      if (now - lastDodgeTime < 110) return;
      lastDodgeTime = now;

      const pad = 12;
      const arenaRect = acceptArena.getBoundingClientRect();
      const arenaW = acceptArena.clientWidth;
      const arenaH = acceptArena.clientHeight;
      const btnW = btnNo.offsetWidth;
      const btnH = btnNo.offsetHeight;

      const maxX = Math.max(pad, arenaW - btnW - pad);
      const maxY = Math.max(pad, arenaH - btnH - pad);

      const currentX = parseFloat(btnNo.style.left) || (arenaW - btnW) / 2;
      const currentY = parseFloat(btnNo.style.top) || (arenaH - btnH) / 2;

      let pointerX = currentX + btnW / 2;
      let pointerY = currentY + btnH / 2;
      if (event) {
        const pt = event.touches ? event.touches[0] : event;
        if (pt && typeof pt.clientX === "number") {
          pointerX = pt.clientX - arenaRect.left;
          pointerY = pt.clientY - arenaRect.top;
        }
      }

      let bestX = pad;
      let bestY = pad;
      let bestScore = -1;

      for (let i = 0; i < 18; i++) {
        const candX = pad + Math.random() * (maxX - pad);
        const candY = pad + Math.random() * (maxY - pad);
        const distCurrent = Math.hypot(candX - currentX, candY - currentY);
        const distPointer = Math.hypot((candX + btnW / 2) - pointerX, (candY + btnH / 2) - pointerY);
        const score = Math.min(distCurrent, distPointer);
        if (score > bestScore) {
          bestScore = score;
          bestX = candX;
          bestY = candY;
        }
      }

      const tilt = ((Math.random() - 0.5) * 14).toFixed(1);
      btnNo.style.left = `${bestX}px`;
      btnNo.style.top = `${bestY}px`;
      btnNo.style.transform = `rotate(${tilt}deg)`;

      burstMiniSparkles(btnNo);
    }

    btnNo.addEventListener("mouseenter", dodgeNoButton);
    btnNo.addEventListener("pointerdown", dodgeNoButton);
    btnNo.addEventListener("touchstart", dodgeNoButton, { passive: false });
    btnNo.addEventListener("click", dodgeNoButton);

    acceptArena.addEventListener("touchmove", (e) => {
      if (!e.touches || !e.touches[0]) return;
      const touch = e.touches[0];
      const rect = btnNo.getBoundingClientRect();
      const dist = Math.hypot(
        touch.clientX - (rect.left + rect.width / 2),
        touch.clientY - (rect.top + rect.height / 2)
      );
      if (dist < 76) dodgeNoButton(e);
    }, { passive: false });

    btnSecretAccept.addEventListener("click", () => {
      clearTimeout(secretPromptTimer);
      launchConfetti(95);
      state.step = 1;
      switchScreen(screenWizard);
      updateWizardUI();
    });

    /* ==================== RENDER OPZIONI ==================== */
    function renderWhere() {
      const grid = document.getElementById("where-grid");
      grid.innerHTML = CONFIG.whereOptions.map(opt => `
        <button type="button" class="choice-card ${state.where?.id === opt.id ? "selected" : ""}" data-where="${opt.id}">
          <span class="choice-check">✓</span>
          <div class="choice-icon">${opt.icon}</div>
          <div class="choice-body">
            <div class="choice-title">${opt.title}</div>
            <div class="choice-text">${opt.desc}</div>
            <span class="choice-tag">${opt.tag}</span>
          </div>
        </button>
      `).join("");

      grid.querySelectorAll("[data-where]").forEach(btn => {
        btn.addEventListener("click", () => {
          state.where = CONFIG.whereOptions.find(o => o.id === btn.dataset.where);
          renderWhere();
          burstMiniSparkles(btn);
        });
      });
    }

    function renderMoments() {
      const grid = document.getElementById("moment-grid");
      grid.innerHTML = CONFIG.momentOptions.map(opt => `
        <button type="button" class="moment-card ${state.moment?.id === opt.id ? "selected" : ""}" data-moment="${opt.id}">
          <span class="m-ico">${opt.icon}</span>
          <span>${opt.label}</span>
        </button>
      `).join("");

      grid.querySelectorAll("[data-moment]").forEach(btn => {
        btn.addEventListener("click", () => {
          state.moment = CONFIG.momentOptions.find(o => o.id === btn.dataset.moment);
          renderMoments();
        });
      });
    }

    function renderWho() {
      const grid = document.getElementById("who-grid");
      grid.innerHTML = CONFIG.whoOptions.map(opt => `
        <button type="button" class="choice-card ${state.who?.id === opt.id ? "selected" : ""}" data-who="${opt.id}">
          <span class="choice-check">✓</span>
          <div class="choice-icon">${opt.icon}</div>
          <div class="choice-body">
            <div class="choice-title">${opt.title}</div>
            <div class="choice-text">${opt.desc}</div>
            <span class="choice-tag">${opt.tag}</span>
          </div>
        </button>
      `).join("");

      grid.querySelectorAll("[data-who]").forEach(btn => {
        btn.addEventListener("click", () => {
          state.who = CONFIG.whoOptions.find(o => o.id === btn.dataset.who);
          customWhoWrap.style.display = state.who.id === "altro" ? "block" : "none";
          if (state.who.id === "altro") setTimeout(() => customWhoInput.focus(), 120);
          renderWho();
          burstMiniSparkles(btn);
        });
      });
    }

    /* ==================== NAVIGAZIONE ==================== */
    function switchScreen(target) {
      if (target !== screenAccept) clearTimeout(secretPromptTimer);
      [screenHero, screenAccept, screenWizard, screenResult].forEach(s => s.classList.remove("active"));
      target.classList.add("active");
      window.scrollTo({ top: 0, behavior: "smooth" });
    }

    function updateWizardUI() {
      for (let i = 1; i <= 3; i++) {
        const panel = document.getElementById(`step-${i}`);
        panel.style.display = i === state.step ? "block" : "none";
        if (i === state.step) {
          panel.style.animation = "none";
          panel.offsetHeight;
          panel.style.animation = "screenIn 0.42s cubic-bezier(0.22, 1, 0.36, 1) forwards";
        }
      }

      document.querySelectorAll(".step-indicator").forEach(el => {
        const num = Number(el.dataset.stepInd);
        el.classList.remove("active", "done");
        if (num === state.step) el.classList.add("active");
        else if (num < state.step) el.classList.add("done");
      });

      progressFill.style.width = `${(state.step / 3) * 100}%`;
      btnNext.innerHTML = state.step === 3 ? "Conferma ✨" : "Avanti →";
      window.scrollTo({ top: 0, behavior: "smooth" });
    }

    function showToast(msg) {
      toastEl.textContent = msg;
      toastEl.classList.add("show");
      clearTimeout(showToast._t);
      showToast._t = setTimeout(() => toastEl.classList.remove("show"), 2600);
    }

    function shakeShell() {
      shell.classList.remove("shake");
      shell.offsetHeight;
      shell.classList.add("shake");
    }

    function formatItalianDate(iso) {
      if (!iso) return "Data da decidere insieme";
      const [y, m, d] = iso.split("-").map(Number);
      const dt = new Date(y, m - 1, d);
      return dt.toLocaleDateString("it-IT", {
        weekday: "long",
        day: "numeric",
        month: "long",
        year: "numeric"
      }).replace(/^./, c => c.toUpperCase());
    }

    function escapeHtml(str) {
      return str.replace(/[&<>"']/g, m => ({
        "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;"
      }[m]));
    }

    function getSummaryData() {
      const whereText = `${state.where.icon} ${state.where.title}`;
      const dateText = state.surpriseDate ? "Decidiamo insieme ✨" : formatItalianDate(state.date);
      const whenText = `${dateText} • ${state.moment.label}`;
      const whoText = state.who.id === "altro"
        ? (state.customWho.trim() || "Una compagnia speciale")
        : `${state.who.icon} ${state.who.title}`;
      const noteText = state.note.trim();
      return { whereText, whenText, whoText, noteText };
    }

    function renderTicket() {
      const { whereText, whenText, whoText, noteText } = getSummaryData();
      let html = `
        <div class="ticket-row">
          <div class="ticket-row-icon">📍</div>
          <div>
            <div class="ticket-row-label">Dove</div>
            <div class="ticket-row-value">${whereText}</div>
          </div>
        </div>
        <div class="ticket-row">
          <div class="ticket-row-icon">📅</div>
          <div>
            <div class="ticket-row-label">Quando</div>
            <div class="ticket-row-value">${whenText}</div>
          </div>
        </div>
        <div class="ticket-row">
          <div class="ticket-row-icon">💖</div>
          <div>
            <div class="ticket-row-label">Con chi</div>
            <div class="ticket-row-value">${whoText}</div>
          </div>
        </div>
      `;

      if (noteText) {
        html += `
          <div class="ticket-row">
            <div class="ticket-row-icon">💌</div>
            <div>
              <div class="ticket-row-label">Nota speciale</div>
              <div class="ticket-row-value">${escapeHtml(noteText)}</div>
            </div>
          </div>
        `;
      }
      document.getElementById("ticket-summary").innerHTML = html;
    }

    function buildShareMessage() {
      const { whereText, whenText, whoText, noteText } = getSummaryData();
      let msg = `🎀 Ho accettato e scelto il mio regalo di compleanno extra!\n\n`;
      msg += `📍 Dove: ${whereText}\n`;
      msg += `📅 Quando: ${whenText}\n`;
      msg += `💖 Con chi: ${whoText}`;
      if (noteText) msg += `\n💌 Nota speciale: ${noteText}`;
      msg += `\n\nNon vedo l'ora! ✨`;
      return msg;
    }

    async function copyTextSafe(text) {
      if (navigator.clipboard && navigator.clipboard.writeText) {
        try {
          await navigator.clipboard.writeText(text);
          return true;
        } catch {}
      }
      const ta = document.createElement("textarea");
      ta.value = text;
      ta.setAttribute("readonly", "");
      ta.style.position = "fixed";
      ta.style.opacity = "0";
      document.body.appendChild(ta);
      ta.select();
      ta.setSelectionRange(0, text.length);
      let ok = false;
      try { ok = document.execCommand("copy"); } catch {}
      document.body.removeChild(ta);
      return ok;
    }

    /* Eventi principali */
    btnStart.addEventListener("click", () => {
      launchConfetti(55);
      openAcceptScreen();
    });

    document.getElementById("hero-gift").addEventListener("click", () => {
      launchConfetti(75);
      showToast("🎉 Tanti auguri di cuore!");
    });

    dateInput.addEventListener("change", () => {
      state.date = dateInput.value;
      if (state.date) {
        state.surpriseDate = false;
        btnSurpriseDate.classList.remove("active");
      }
    });

    btnSurpriseDate.addEventListener("click", () => {
      state.surpriseDate = !state.surpriseDate;
      btnSurpriseDate.classList.toggle("active", state.surpriseDate);
      if (state.surpriseDate) {
        state.date = "";
        dateInput.value = "";
      }
    });

    customWhoInput.addEventListener("input", e => { state.customWho = e.target.value; });
    noteInput.addEventListener("input", e => { state.note = e.target.value; });

    btnBack.addEventListener("click", () => {
      if (state.step === 1) switchScreen(screenHero);
      else {
        state.step--;
        updateWizardUI();
      }
    });

    btnNext.addEventListener("click", () => {
      if (state.step === 1) {
        if (!state.where) {
          shakeShell();
          showToast("Scegli prima dove ti piacerebbe andare ✨");
          return;
        }
        state.step = 2;
        updateWizardUI();
      } else if (state.step === 2) {
        if (!state.date && !state.surpriseDate) {
          shakeShell();
          showToast("Scegli una data o tocca 'Decidiamo insieme' 📅");
          return;
        }
        if (!state.moment) {
          shakeShell();
          showToast("Scegli anche il momento della giornata 🕰️");
          return;
        }
        state.step = 3;
        updateWizardUI();
      } else if (state.step === 3) {
        if (!state.who) {
          shakeShell();
          showToast("Scegli con chi vuoi condividere l'appuntamento 💖");
          return;
        }
        if (state.who.id === "altro" && !state.customWho.trim()) {
          shakeShell();
          customWhoInput.focus();
          showToast("Scrivi con chi ti piacerebbe andare 🌷");
          return;
        }
        renderTicket();
        switchScreen(screenResult);
        launchConfetti(130);
      }
    });

    document.getElementById("btn-whatsapp").addEventListener("click", () => {
      const text = encodeURIComponent(buildShareMessage());
      const url = CONFIG.whatsappNumber
        ? `https://wa.me/${CONFIG.whatsappNumber}?text=${text}`
        : `https://wa.me/?text=${text}`;
      window.location.href = url;
    });

    document.getElementById("btn-copy").addEventListener("click", async () => {
      const ok = await copyTextSafe(buildShareMessage());
      showToast(ok ? "Scelta copiata! Incollala dove preferisci 💌" : "Copia non riuscita su questo browser");
    });

    document.getElementById("btn-restart").addEventListener("click", () => {
      state.step = 1;
      switchScreen(screenWizard);
      updateWizardUI();
    });

    /* ==================== CANVAS RETINA (CUORI + CORIANDOLI) ==================== */
    const ambientCanvas = document.getElementById("ambient-canvas");
    const aCtx = ambientCanvas.getContext("2d");
    const confettiCanvas = document.getElementById("confetti-canvas");
    const cCtx = confettiCanvas.getContext("2d");

    let viewW = window.innerWidth;
    let viewH = window.innerHeight;
    let ambientItems = [];
    let confettiParticles = [];

    function resizeCanvases() {
      const dpr = Math.min(window.devicePixelRatio || 1, 2);
      viewW = window.innerWidth;
      viewH = window.innerHeight;

      ambientCanvas.width = Math.floor(viewW * dpr);
      ambientCanvas.height = Math.floor(viewH * dpr);
      aCtx.setTransform(dpr, 0, 0, dpr, 0, 0);

      confettiCanvas.width = Math.floor(viewW * dpr);
      confettiCanvas.height = Math.floor(viewH * dpr);
      cCtx.setTransform(dpr, 0, 0, dpr, 0, 0);

      if (screenAccept.classList.contains("active")) centerNoButton();
    }

    function createAmbientItem(randomY = false) {
      const types = ["heart", "sparkle", "petal"];
      return {
        type: types[Math.floor(Math.random() * types.length)],
        x: Math.random() * viewW,
        y: randomY ? Math.random() * viewH : viewH + 25,
        size: 6 + Math.random() * 9,
        speedY: 0.35 + Math.random() * 0.65,
        swayAmp: 0.35 + Math.random() * 0.8,
        swayFreq: 0.008 + Math.random() * 0.014,
        phase: Math.random() * Math.PI * 2,
        rot: Math.random() * Math.PI * 2,
        rotSpeed: (Math.random() - 0.5) * 0.02,
        alpha: 0.25 + Math.random() * 0.42,
        color: ["#ff7eb3", "#ff4d94", "#ffb3d4", "#ffffff", "#ec2d79"][Math.floor(Math.random() * 5)]
      };
    }

    function drawHeart(ctx, size) {
      ctx.beginPath();
      const s = size * 0.6;
      ctx.moveTo(0, s * 0.35);
      ctx.bezierCurveTo(-s, -s * 0.5, -s * 1.4, s * 0.8, 0, s * 1.5);
      ctx.bezierCurveTo(s * 1.4, s * 0.8, s, -s * 0.5, 0, s * 0.35);
      ctx.fill();
    }

    function drawSparkle(ctx, size) {
      ctx.beginPath();
      for (let i = 0; i < 4; i++) {
        const angle = (i * Math.PI) / 2;
        ctx.lineTo(Math.cos(angle) * size, Math.sin(angle) * size);
        ctx.lineTo(Math.cos(angle + Math.PI / 4) * size * 0.28, Math.sin(angle + Math.PI / 4) * size * 0.28);
      }
      ctx.closePath();
      ctx.fill();
    }

    function animateAmbient() {
      aCtx.clearRect(0, 0, viewW, viewH);
      for (let i = 0; i < ambientItems.length; i++) {
        const p = ambientItems[i];
        p.y -= p.speedY;
        p.phase += p.swayFreq;
        p.x += Math.sin(p.phase) * p.swayAmp;
        p.rot += p.rotSpeed;

        if (p.y < -30) {
          ambientItems[i] = createAmbientItem(false);
          continue;
        }

        aCtx.save();
        aCtx.translate(p.x, p.y);
        aCtx.rotate(p.rot);
        aCtx.globalAlpha = p.alpha;
        aCtx.fillStyle = p.color;

        if (p.type === "heart") drawHeart(aCtx, p.size);
        else if (p.type === "sparkle") drawSparkle(aCtx, p.size * 0.7);
        else {
          aCtx.beginPath();
          aCtx.ellipse(0, 0, p.size * 0.65, p.size * 0.38, 0, 0, Math.PI * 2);
          aCtx.fill();
        }
        aCtx.restore();
      }
      requestAnimationFrame(animateAmbient);
    }

    function launchConfetti(count = 90) {
      const isMobile = viewW < 600;
      const total = isMobile ? Math.round(count * 0.7) : count;
      const colors = ["#ff4d94", "#ff85b8", "#ffc2dc", "#ec2d79", "#ffd166", "#ffffff", "#f7a1c4"];
      const cx = viewW / 2;
      const cy = viewH * 0.34;

      for (let i = 0; i < total; i++) {
        const angle = Math.random() * Math.PI * 2;
        const velocity = 3.5 + Math.random() * (isMobile ? 8.5 : 11);
        confettiParticles.push({
          x: cx + (Math.random() - 0.5) * 110,
          y: cy + (Math.random() - 0.5) * 50,
          vx: Math.cos(angle) * velocity,
          vy: Math.sin(angle) * velocity - 4.8,
          w: 6 + Math.random() * 6,
          h: 4 + Math.random() * 5,
          color: colors[Math.floor(Math.random() * colors.length)],
          rot: Math.random() * Math.PI * 2,
          rotSpeed: (Math.random() - 0.5) * 0.22,
          gravity: 0.22,
          drag: 0.985,
          life: 1,
          decay: 0.009 + Math.random() * 0.008,
          isHeart: Math.random() < 0.28
        });
      }
    }

    function burstMiniSparkles(element) {
      const rect = element.getBoundingClientRect();
      const cx = rect.left + rect.width / 2;
      const cy = rect.top + rect.height / 2;
      const colors = ["#ff4d94", "#ff85b8", "#ffd166", "#ec2d79"];

      for (let i = 0; i < 12; i++) {
        const angle = Math.random() * Math.PI * 2;
        const speed = 2 + Math.random() * 4.5;
        confettiParticles.push({
          x: cx,
          y: cy,
          vx: Math.cos(angle) * speed,
          vy: Math.sin(angle) * speed - 1.4,
          w: 5 + Math.random() * 3.5,
          h: 5 + Math.random() * 3.5,
          color: colors[Math.floor(Math.random() * colors.length)],
          rot: Math.random() * Math.PI * 2,
          rotSpeed: (Math.random() - 0.5) * 0.25,
          gravity: 0.14,
          drag: 0.96,
          life: 1,
          decay: 0.028 + Math.random() * 0.015,
          isHeart: true
        });
      }
    }

    function animateConfetti() {
      cCtx.clearRect(0, 0, viewW, viewH);
      for (let i = confettiParticles.length - 1; i >= 0; i--) {
        const p = confettiParticles[i];
        p.vx *= p.drag;
        p.vy = p.vy * p.drag + p.gravity;
        p.x += p.vx;
        p.y += p.vy;
        p.rot += p.rotSpeed;
        p.life -= p.decay;

        if (p.life <= 0) {
          confettiParticles.splice(i, 1);
          continue;
        }

        cCtx.save();
        cCtx.translate(p.x, p.y);
        cCtx.rotate(p.rot);
        cCtx.globalAlpha = Math.max(0, p.life);
        cCtx.fillStyle = p.color;

        if (p.isHeart) drawHeart(cCtx, p.w);
        else cCtx.fillRect(-p.w / 2, -p.h / 2, p.w, p.h);
        cCtx.restore();
      }
      requestAnimationFrame(animateConfetti);
    }

    window.addEventListener("resize", resizeCanvases);
    window.addEventListener("orientationchange", () => setTimeout(resizeCanvases, 150));
    resizeCanvases();

    const ambientCount = viewW < 600 ? 18 : 34;
    for (let i = 0; i < ambientCount; i++) {
      ambientItems.push(createAmbientItem(true));
    }

    renderWhere();
    renderMoments();
    renderWho();
    animateAmbient();
    animateConfetti();

    setTimeout(() => launchConfetti(65), 450);
  </script>
</body>
</html>
