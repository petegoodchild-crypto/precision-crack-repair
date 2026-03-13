@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;900&family=Playfair+Display:ital,wght@0,700;1,900&family=Space+Mono:wght@400;700&display=swap');

@tailwind base;
@tailwind components;
@tailwind utilities;

@layer base {
  :root {
    --charcoal: #1A1A1A;
    --cream: #F2F0E9;
    --clay: #CC5833;
    --moss: #4A5D4F;
  }

  body {
    @apply antialiased;
  }
}

@layer utilities {
  .font-heading {
    font-family: 'Inter', sans-serif;
  }

  .font-drama {
    font-family: 'Playfair Display', serif;
  }

  .font-sans {
    font-family: 'Inter', sans-serif;
  }

  .font-mono {
    font-family: 'Space Mono', monospace;
  }

  .text-charcoal {
    color: var(--charcoal);
  }

  .text-cream {
    color: var(--cream);
  }

  .text-clay {
    color: var(--clay);
  }

  .text-moss {
    color: var(--moss);
  }

  .bg-charcoal {
    background-color: var(--charcoal);
  }

  .bg-cream {
    background-color: var(--cream);
  }

  .bg-clay {
    background-color: var(--clay);
  }

  .bg-moss {
    background-color: var(--moss);
  }

  .border-charcoal {
    border-color: var(--charcoal);
  }

  .border-cream {
    border-color: var(--cream);
  }

  .border-clay {
    border-color: var(--clay);
  }

  .border-moss {
    border-color: var(--moss);
  }

  .fill-moss {
    fill: var(--moss);
  }

  .perspective-1000 {
    perspective: 1000px;
  }
}

.noise-overlay {
  position: fixed;
  inset: 0;
  pointer-events: none;
  z-index: 9999;
  opacity: 0.03;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 400 400' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='noiseFilter'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='2.5' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23noiseFilter)'/%3E%3C/svg%3E");
  animation: noise 8s steps(10) infinite;
}

@keyframes noise {
  0%, 100% { transform: translate(0, 0); }
  10% { transform: translate(-5%, -5%); }
  20% { transform: translate(-10%, 5%); }
  30% { transform: translate(5%, -10%); }
  40% { transform: translate(-5%, 15%); }
  50% { transform: translate(-10%, 5%); }
  60% { transform: translate(15%, 0); }
  70% { transform: translate(0, 10%); }
  80% { transform: translate(-15%, 0); }
  90% { transform: translate(10%, 5%); }
}

.magnetic-btn {
  position: relative;
  border-radius: 9999px;
  overflow: hidden;
  transition: all 0.3s cubic-bezier(0.34, 1.56, 0.64, 1);
  cursor: pointer;
  border: none;
}

.magnetic-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
}

.magnetic-btn:active {
  transform: translateY(0);
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
}

.magnetic-btn-bg {
  position: absolute;
  inset: 0;
  background: inherit;
  z-index: 0;
  transition: transform 0.4s cubic-bezier(0.34, 1.56, 0.64, 1);
}

.magnetic-btn:hover .magnetic-btn-bg {
  transform: scale(1.05);
}

@keyframes pulse-slow {
  0%, 100% {
    opacity: 1;
  }
  50% {
    opacity: 0.5;
  }
}

.animate-pulse-slow {
  animation: pulse-slow 3s cubic-bezier(0.4, 0, 0.6, 1) infinite;
}

@keyframes scan {
  0% {
    top: 0;
  }
  100% {
    top: 100%;
  }
}

.animate-scan {
  animation: scan 2s linear infinite;
}

.path-anim {
  stroke-dasharray: 200;
  stroke-dashoffset: 200;
  animation: dash 3s ease-in-out infinite;
}

@keyframes dash {
  0% {
    stroke-dashoffset: 200;
  }
  50% {
    stroke-dashoffset: 0;
  }
  100% {
    stroke-dashoffset: -200;
  }
}

@keyframes fillCrack {
  0% {
    stroke-dashoffset: 80;
  }
  60% {
    stroke-dashoffset: 0;
  }
  100% {
    stroke-dashoffset: 0;
  }
}

.text-balance {
  text-wrap: balance;
}

html {
  scroll-behavior: smooth;
}
