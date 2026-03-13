import React, { useEffect, useRef, useState } from 'react';
import { gsap } from 'gsap';
import { ScrollTrigger } from 'gsap/ScrollTrigger';
import { useGSAP } from '@gsap/react';
import {
  MousePointer2,
  ArrowRight,
  ShieldCheck,
  CheckCircle2,
  Camera,
  MapPin,
  Shield,
  Check,
} from 'lucide-react';
import { createClient } from '@supabase/supabase-js';
import { AdminPanel } from './AdminPanel';

gsap.registerPlugin(ScrollTrigger);

// Initialize Supabase client
const supabase = createClient(
  import.meta.env.VITE_SUPABASE_URL,
  import.meta.env.VITE_SUPABASE_ANON_KEY
);

// --- UTILITY COMPONENTS ---

const NoiseOverlay = () => <div className="noise-overlay" />;

const MagneticButton = ({ children, className = '', onClick }) => {
  return (
    <button onClick={onClick} className={`magnetic-btn group ${className}`}>
      <span className="magnetic-btn-bg" />
      <span className="relative z-10 flex items-center gap-2 font-sans font-semibold tracking-tight">
        {children}
      </span>
    </button>
  );
};

// --- INTERACTIVE FUNCTIONAL ARTIFACTS (FEATURES) ---

const DiagnosticShuffler = () => {
  const [cards, setCards] = useState([
    { id: 1, label: 'Evaluating Soil Stress', detail: 'Mapping clay shifts' },
    { id: 2, label: 'Isolating Fissures', detail: 'Pinpointing water entry' },
    { id: 3, label: 'Precision Mapping', detail: 'Northern Virginia' },
  ]);

  useEffect(() => {
    const interval = setInterval(() => {
      setCards((prev) => {
        const next = [...prev];
        next.unshift(next.pop());
        return next;
      });
    }, 3000);
    return () => clearInterval(interval);
  }, []);

  return (
    <div className="bg-cream border border-charcoal/10 rounded-[2rem] p-8 shadow-[0_8px_30px_rgb(0,0,0,0.04)] h-full flex flex-col hover:-translate-y-1 transition-transform duration-500">
      <div className="mb-8">
        <h3 className="font-heading font-bold text-2xl text-charcoal mb-2">
          Diagnostic{' '}
          <span className="text-orange-600 drop-shadow-[0_0_10px_rgba(249,115,22,0.2)]">
            Precision
          </span>
        </h3>
        <p className="font-sans text-charcoal/70 text-sm">
          We map Virginia's heavy clay soil stress points. Only repairing what
          is strictly necessary.
        </p>
      </div>
      <div className="relative h-40 mt-auto flex items-end justify-center perspective-1000">
        {cards.map((card, index) => {
          return (
            <div
              key={card.id}
              className="absolute w-full max-w-[240px] bg-white border border-charcoal/5 rounded-2xl p-4 shadow-sm transition-all duration-700 ease-[cubic-bezier(0.34,1.56,0.64,1)] flex flex-col gap-1"
              style={{
                transform: `translateY(-${index * 12}px) scale(${
                  1 - index * 0.05
                })`,
                zIndex: 10 - index,
                opacity: 1 - index * 0.3,
              }}
            >
              <span className="font-mono text-xs text-clay">
                SCAN_{card.id}
              </span>
              <span className="font-heading font-semibold text-charcoal text-sm">
                {card.label}
              </span>
              <span className="font-sans text-xs text-charcoal/50">
                {card.detail}
              </span>
            </div>
          );
        })}
      </div>
    </div>
  );
};

const CrackAnimation = () => {
  const crackRef = useRef(null);
  const containerRef = useRef(null);

  useGSAP(() => {
    const tl = gsap.timeline({ repeat: -1, repeatDelay: 2 });
    tl.fromTo(
      crackRef.current,
      { strokeDashoffset: 280 },
      { strokeDashoffset: 0, duration: 3, ease: 'power2.inOut' }
    ).to(crackRef.current, { strokeDashoffset: 280, duration: 0.5, delay: 1.5 });

    // Animate injection points with glow
    const injectionPoints = containerRef.current?.querySelectorAll('.injection-point');
    const injectionGlows = containerRef.current?.querySelectorAll('.injection-glow');

    if (injectionPoints && injectionGlows) {
      injectionPoints.forEach((point, i) => {
        gsap.to(point, {
          scale: 1.3,
          duration: 1.2,
          repeat: -1,
          yoyo: true,
          ease: 'sine.inOut',
          delay: i * 0.25,
        });
      });

      injectionGlows.forEach((glow, i) => {
        gsap.to(glow, {
          scale: 2,
          opacity: 0,
          duration: 1.5,
          repeat: -1,
          ease: 'power2.out',
          delay: i * 0.25,
        });
      });
    }
  }, []);

  const injectionPositions = [
    { x: 100, y: 50 },
    { x: 105, y: 95 },
    { x: 98, y: 140 },
    { x: 100, y: 185 },
    { x: 103, y: 220 },
  ];

  return (
    <div className="bg-charcoal rounded-[2rem] p-8 shadow-2xl h-full flex flex-col hover:-translate-y-1 transition-transform duration-500">
      <div className="mb-8">
        <h3 className="font-heading font-bold text-2xl text-cream mb-2">
          Surgical Sealing
        </h3>
        <p className="font-sans text-cream/70 text-sm">
          Epoxy and polyurethane injection protocols. Zero disruptive
          excavation.
        </p>
      </div>
      <div
        ref={containerRef}
        className="mt-auto rounded-xl p-6 h-64 flex items-center justify-center border border-cream/10 relative overflow-hidden"
        style={{
          backgroundColor: '#3a3a3a',
          backgroundImage: `
            repeating-linear-gradient(
              0deg,
              #4a4a4a,
              #4a4a4a 2px,
              #3a3a3a 2px,
              #3a3a3a 32px
            ),
            repeating-linear-gradient(
              90deg,
              #4a4a4a,
              #4a4a4a 2px,
              #3a3a3a 2px,
              #3a3a3a 120px
            )
          `,
          backgroundSize: '100% 100%, 100% 100%',
        }}
      >
        <svg
          width="200"
          height="240"
          viewBox="0 0 200 240"
          className="w-full h-full relative z-10"
        >
          <defs>
            <filter id="glow">
              <feGaussianBlur stdDeviation="4" result="coloredBlur"/>
              <feMerge>
                <feMergeNode in="coloredBlur"/>
                <feMergeNode in="SourceGraphic"/>
              </feMerge>
            </filter>
            <filter id="strong-glow">
              <feGaussianBlur stdDeviation="6" result="coloredBlur"/>
              <feMerge>
                <feMergeNode in="coloredBlur"/>
                <feMergeNode in="SourceGraphic"/>
              </feMerge>
            </filter>
          </defs>

          {/* Background crack - dark fissure */}
          <path
            d="M 100 20 Q 95 50, 105 80 Q 110 110, 95 140 Q 85 170, 100 200 Q 105 210, 100 220"
            stroke="#1a1a1a"
            strokeWidth="3"
            fill="none"
            strokeLinecap="round"
          />

          {/* Animated sealing line */}
          <path
            ref={crackRef}
            d="M 100 20 Q 95 50, 105 80 Q 110 110, 95 140 Q 85 170, 100 200 Q 105 210, 100 220"
            stroke="#D4846A"
            strokeWidth="3"
            fill="none"
            strokeLinecap="round"
            strokeDasharray="280"
            strokeDashoffset="280"
            filter="url(#glow)"
          />

          {/* Injection points with pulsing glow */}
          {injectionPositions.map((pos, i) => (
            <g key={i}>
              {/* Outer pulsing glow ring */}
              <circle
                className="injection-glow"
                cx={pos.x}
                cy={pos.y}
                r="10"
                fill="#D4846A"
                opacity="0.6"
                filter="url(#strong-glow)"
              />
              {/* Main injection point */}
              <circle
                className="injection-point"
                cx={pos.x}
                cy={pos.y}
                r="5"
                fill="#D4846A"
                opacity="0.9"
                filter="url(#glow)"
              />
              {/* Inner highlight */}
              <circle
                cx={pos.x}
                cy={pos.y}
                r="2"
                fill="#F2F0E9"
                opacity="0.8"
              />
            </g>
          ))}
        </svg>
      </div>
    </div>
  );
};

const BondedDeployment = () => {
  const containerRef = useRef(null);
  const pulseRef1 = useRef(null);
  const pulseRef2 = useRef(null);
  const pulseRef3 = useRef(null);

  useGSAP(() => {
    const pulses = [pulseRef1.current, pulseRef2.current, pulseRef3.current];

    pulses.forEach((pulse, i) => {
      gsap.fromTo(
        pulse,
        {
          scale: 0.9,
          opacity: 0.4,
        },
        {
          scale: 2,
          opacity: 0,
          duration: 3,
          repeat: -1,
          ease: 'power2.out',
          delay: i * 1,
        }
      );
    });
  }, { scope: containerRef });

  return (
    <div className="bg-cream border border-charcoal/10 rounded-[2rem] p-8 shadow-[0_8px_30px_rgb(0,0,0,0.04)] h-full flex flex-col hover:-translate-y-1 transition-transform duration-500">
      <div className="mb-8">
        <h3 className="font-heading font-bold text-2xl text-charcoal mb-2">
          Bonded Deployment
        </h3>
        <p className="font-sans text-charcoal/70 text-sm leading-relaxed">
          Fully Licensed, Bonded, and Insured specialists providing permanent
          foundation solutions expertly serving the Northern Virginia region.
        </p>
      </div>
      <div
        ref={containerRef}
        className="mt-auto relative bg-gradient-to-br from-moss/5 to-clay/5 border border-charcoal/5 rounded-xl p-8 flex flex-col items-center justify-center overflow-hidden"
      >
        <div className="relative w-32 h-32 flex items-center justify-center">
          {/* Pulse rings */}
          <div
            ref={pulseRef1}
            className="absolute inset-0 rounded-full border-2 border-white/30"
            style={{ transformOrigin: 'center' }}
          />
          <div
            ref={pulseRef2}
            className="absolute inset-0 rounded-full border-2 border-clay/20"
            style={{ transformOrigin: 'center' }}
          />
          <div
            ref={pulseRef3}
            className="absolute inset-0 rounded-full border-2 border-white/30"
            style={{ transformOrigin: 'center' }}
          />

          {/* Shield and content */}
          <Shield className="w-32 h-32 text-moss absolute z-10" strokeWidth={1.5} />
          <div className="absolute inset-0 flex flex-col items-center justify-center z-20">
            <Check className="w-12 h-12 text-clay mb-1" strokeWidth={3} />
            <div className="text-center">
              <div className="font-heading font-bold text-[10px] text-charcoal tracking-wider leading-tight">
                VERIFIED
              </div>
              <div className="font-heading font-extrabold text-sm text-charcoal tracking-tight">
                L.B.I.
              </div>
            </div>
          </div>
        </div>
        <div className="mt-4 text-center">
          <p className="font-mono text-[10px] text-charcoal/60 tracking-wider">
            LICENSED • BONDED • INSURED
          </p>
        </div>
      </div>
    </div>
  );
};

// --- MAIN SECTIONS ---

const Navbar = () => {
  const [scrolled, setScrolled] = useState(false);

  useEffect(() => {
    const handleScroll = () => setScrolled(window.scrollY > 50);
    window.addEventListener('scroll', handleScroll);
    return () => window.removeEventListener('scroll', handleScroll);
  }, []);

  return (
    <nav className={`fixed left-1/2 -translate-x-1/2 z-50 w-[95%] max-w-6xl transition-all duration-500 ${
      scrolled ? 'top-3' : 'top-6'
    }`}>
      <div
        className={`flex items-center justify-between rounded-full transition-all duration-500 ${
          scrolled
            ? 'bg-cream/90 backdrop-blur-xl border border-charcoal/10 shadow-lg text-charcoal px-5 py-3'
            : 'bg-transparent text-cream px-6 py-4'
        }`}
      >
        <a
          href="#"
          className={`flex flex-col items-center gap-1 relative z-10 transition-all duration-500 hover:scale-105 ${
            scrolled ? 'scale-90' : 'scale-100'
          }`}
        >
          <img
            src="/Precision_Logo.png.png"
            alt="Precision Foundation Crack Repair"
            className="h-[70px] object-contain"
          />
          <span className={`font-sans uppercase tracking-wider transition-all duration-500 ${
            scrolled ? 'text-[10px]' : 'text-[12px]'
          } text-orange-600`}>
            NORTHERN VIRGINIA FOUNDATION AUTHORITY
          </span>
        </a>

        <div className={`hidden lg:flex gap-10 font-mono uppercase tracking-widest absolute left-1/2 -translate-x-1/2 transition-all duration-500 ${
          scrolled ? 'text-xs' : 'text-sm'
        }`}>
          <a
            href="#diagnostics"
            className="hover:-translate-y-[1px] transition-transform"
          >
            Diagnostics
          </a>
          <a
            href="#protocol"
            className="hover:-translate-y-[1px] transition-transform"
          >
            Protocol
          </a>
          <a
            href="#service-area"
            className="hover:-translate-y-[1px] transition-transform"
          >
            Service Area
          </a>
        </div>

        <div className="flex items-center gap-12">
          <a
            href="tel:7039948748"
            className={`hidden md:block text-orange-400 hover:text-orange-300 transition-all duration-500 font-semibold ${
              scrolled ? 'text-base' : 'text-lg'
            }`}
          >
            (703) 994-8748
          </a>
          <a href="#contact">
            <MagneticButton
              className={`hidden sm:flex px-6 py-2 text-sm ${
                scrolled ? 'bg-clay text-cream' : 'bg-cream text-charcoal'
              }`}
            >
              Free Evaluation
            </MagneticButton>
          </a>
        </div>
      </div>
    </nav>
  );
};

const Hero = () => {
  const containerRef = useRef(null);

  useGSAP(() => {
    const ctx = gsap.context(() => {
      gsap.from('.hero-elem', {
        y: 40,
        opacity: 0,
        duration: 1.2,
        stagger: 0.08,
        ease: 'power3.out',
        delay: 0.2,
      });
    }, containerRef);
    return () => ctx.revert();
  }, []);

  return (
    <section
      ref={containerRef}
      className="relative min-h-[100dvh] w-full flex items-center pt-32 pb-24 px-6 md:px-16 overflow-hidden bg-charcoal"
    >
      <div
        className="absolute inset-0 bg-cover bg-center opacity-60 mix-blend-luminosity scale-105"
        style={{
          backgroundImage:
            'url("https://images.unsplash.com/photo-1617260029737-0ea8ffdf6b7f?q=80&w=2574&auto=format&fit=crop")',
        }}
      />
      <div className="absolute inset-0 bg-gradient-to-t from-charcoal via-charcoal/80 to-transparent" />

      <div className="relative z-10 max-w-4xl mt-12 md:mt-0">
        <h1 className="flex flex-col gap-2 mb-6">
          <span className="hero-elem font-heading font-bold text-5xl md:text-7xl lg:text-8xl text-orange-500 drop-shadow-[0_0_25px_rgba(249,115,22,0.4)] tracking-tight leading-none">
            Precision Injection.
          </span>
          <span className="hero-elem font-drama italic text-6xl md:text-8xl lg:text-9xl text-cream leading-none mt-2">
            Permanent Seals.
          </span>
        </h1>

        <p className="hero-elem font-sans text-cream/80 text-lg md:text-xl max-w-xl mb-8 leading-relaxed text-balance">
          Advanced non-structural crack repair for Northern Virginia basements.
          We stop water intrusion at the source without excavation or heavy
          machinery.
        </p>

        <div className="hero-elem flex flex-wrap items-center gap-6 mb-6">
          <a href="#contact">
            <MagneticButton className="bg-clay text-cream px-8 py-4 text-lg shadow-[0_0_30px_rgba(204,88,51,0.3)]">
              Schedule Free Evaluation <ArrowRight size={20} />
            </MagneticButton>
          </a>
          <span className="font-mono text-sm text-cream/50 flex items-center gap-2">
            <div className="w-2 h-2 rounded-full bg-green-500 animate-pulse-slow" />
            NoVA Crews Active
          </span>
        </div>

        {/* Credentials Badges */}
        <div className="hero-elem flex flex-wrap gap-3 mb-6">
          <div className="flex items-center gap-2 border border-cream/10 bg-black/40 backdrop-blur-sm px-3 py-1.5 rounded-full font-mono text-[10px] md:text-xs text-clay uppercase tracking-wide">
            <ShieldCheck size={14} className="text-clay" /> Licensed, Insured &
            Bonded | VA LIC# 2026-10062
          </div>
          <div className="flex items-center gap-2 border border-cream/10 bg-black/40 backdrop-blur-sm px-3 py-1.5 rounded-full font-mono text-[10px] md:text-xs text-clay uppercase tracking-wide">
            <CheckCircle2 size={14} className="text-clay" /> Family Owned &
            Operated
          </div>
          <div className="flex items-center gap-2 border border-cream/10 bg-black/40 backdrop-blur-sm px-3 py-1.5 rounded-full font-mono text-[10px] md:text-xs text-clay uppercase tracking-wide">
            Zero Excavation (No Digging)
          </div>
        </div>

        {/* Warranty Box */}
        <div className="hero-elem p-5 border border-clay/30 bg-moss/60 backdrop-blur-md rounded-2xl max-w-xl relative overflow-hidden">
          <div className="absolute top-0 right-0 w-32 h-32 bg-clay/10 rounded-full blur-[40px] -translate-y-1/2 translate-x-1/2" />
          <div className="relative z-10">
            <div className="flex items-center gap-2 text-cream font-heading font-bold text-lg mb-2">
              <ShieldCheck size={20} className="text-clay" /> 5 Year Warranty on
              all crack repairs
            </div>
            <p className="font-mono text-[10px] text-cream/60 leading-relaxed">
              * Warranty covers the specific injection repair against leaks or
              failure; does not include secondary structures, drywall, or
              electrical.
            </p>
          </div>
        </div>
      </div>
    </section>
  );
};

const Features = () => {
  return (
    <section id="diagnostics" className="bg-cream py-32 px-6 md:px-16">
      <div className="max-w-7xl mx-auto grid grid-cols-1 md:grid-cols-3 gap-6">
        <DiagnosticShuffler />
        <CrackAnimation />
        <BondedDeployment />
      </div>
    </section>
  );
};

const ExpertPhilosophy = () => {
  const containerRef = useRef(null);

  useGSAP(
    () => {
      gsap.from('.phil-text', {
        scrollTrigger: {
          trigger: containerRef.current,
          start: 'top 70%',
        },
        y: 30,
        opacity: 0,
        duration: 1,
        stagger: 0.15,
        ease: 'power3.out',
      });
    },
    { scope: containerRef }
  );

  return (
    <section
      ref={containerRef}
      className="relative py-40 px-6 md:px-16 bg-charcoal overflow-hidden flex items-center justify-center min-h-[70vh]"
    >
      <div
        className="absolute inset-0 bg-cover bg-center opacity-10 mix-blend-overlay"
        style={{
          backgroundImage:
            'url("https://images.unsplash.com/photo-1500315331616-db4f707c24d1?q=80&w=2574&auto=format&fit=crop")',
        }}
      />
      <div className="relative z-10 max-w-5xl flex flex-col items-center text-center">
        <h2 className="phil-text font-drama italic text-5xl md:text-7xl lg:text-8xl text-cream mb-12 leading-tight">
          Precision Over Pressure.
        </h2>

        <div className="phil-text relative bg-black/40 backdrop-blur-lg border border-cream/20 p-10 md:p-14 rounded-[2rem] max-w-4xl text-left shadow-2xl">
          <div className="absolute top-10 left-0 w-1 h-16 bg-clay rounded-r-md" />
          <p className="font-mono text-cream text-base md:text-lg leading-[2] tracking-wide">
            We don't sell full-system installations when a <span className="text-clay font-semibold">surgical</span> repair is the right answer. Our focus is on accurate diagnostics and non-invasive injections that stop water at the source—preserving both your home's structure and your budget.
          </p>
        </div>
      </div>
    </section>
  );
};

const Protocol = () => {
  const containerRef = useRef(null);

  useGSAP(
    () => {
      const tl = gsap.timeline({
        scrollTrigger: {
          trigger: containerRef.current,
          start: 'top top',
          end: '+=300%',
          scrub: true,
          pin: true,
        },
      });

      gsap.set('.protocol-card-1', { yPercent: 120 });
      gsap.set('.protocol-card-2', { yPercent: 120 });

      tl.to(
        '.protocol-card-0',
        { scale: 0.9, opacity: 0.5, filter: 'blur(20px)', ease: 'none' },
        0
      )
        .to('.protocol-card-1', { yPercent: 0, ease: 'none' }, 0)
        .to(
          '.protocol-card-1',
          { scale: 0.9, opacity: 0.5, filter: 'blur(20px)', ease: 'none' },
          1
        )
        .to('.protocol-card-2', { yPercent: 0, ease: 'none' }, 1);
    },
    { scope: containerRef }
  );

  const cards = [
    {
      step: '01',
      title: 'Structural Diagnostics',
      desc: 'A thorough professional inspection of the crack and surrounding wall. We identify the root cause and provide a clear plan for a guaranteed repair.',
      Visual: () => (
        <svg
          className="w-24 h-24 text-clay animate-[spin_15s_linear_infinite]"
          viewBox="0 0 100 100"
          fill="none"
          stroke="currentColor"
          strokeWidth="1.5"
        >
          <circle cx="50" cy="50" r="45" strokeDasharray="10 5" />
          <circle
            cx="50"
            cy="50"
            r="30"
            strokeDasharray="5 5"
            className="animate-[spin_10s_linear_infinite_reverse]"
            style={{ transformOrigin: 'center' }}
          />
          <circle cx="50" cy="50" r="15" />
        </svg>
      ),
    },
    {
      step: '02',
      title: 'Surgical Sealing',
      desc: 'These targeted repairs stop water intrusion and restore the integrity of the concrete without the need for excavation or unnecessary, costly structural systems.',
      Visual: () => (
        <svg
          className="w-24 h-24"
          viewBox="0 0 100 100"
          fill="none"
        >
          <line
            x1="50"
            y1="10"
            x2="50"
            y2="90"
            stroke="#3D5A4C"
            strokeWidth="3"
            strokeLinecap="round"
          />
          <line
            x1="50"
            y1="10"
            x2="50"
            y2="90"
            stroke="#D4846A"
            strokeWidth="3"
            strokeLinecap="round"
            className="animate-[fillCrack_3s_ease-in-out_infinite]"
            strokeDasharray="80"
            strokeDashoffset="80"
          />
        </svg>
      ),
    },
    {
      step: '03',
      title: 'Bonded Deployment',
      desc: 'Fully Licensed, Bonded, and Insured specialists providing permanent solutions across Northern Virginia.',
      Visual: () => (
        <svg
          className="w-24 h-24 text-clay"
          viewBox="0 0 100 100"
          fill="none"
          stroke="currentColor"
          strokeWidth="2"
          strokeLinecap="round"
          strokeLinejoin="round"
        >
          <path
            d="M50 10 L30 20 L30 45 Q30 70 50 90 Q70 70 70 45 L70 20 Z"
            fill="none"
            stroke="currentColor"
          />
          <polyline
            points="35,50 45,60 65,35"
            strokeWidth="3"
          />
        </svg>
      ),
    },
  ];

  return (
    <section
      id="protocol"
      ref={containerRef}
      className="h-screen w-full relative overflow-hidden bg-cream flex items-center justify-center"
    >
      <div className="absolute top-12 left-6 md:left-16 z-20">
        <h2 className="font-heading font-bold text-3xl md:text-5xl text-charcoal tracking-tight">
          Injection Protocol
        </h2>
      </div>

      <div className="w-full max-w-5xl h-[70vh] relative px-6 md:px-0">
        {cards.map((card, i) => (
          <div
            key={i}
            className={`protocol-card protocol-card-${i} absolute top-0 left-0 w-full h-full rounded-[3rem] bg-moss p-10 md:p-16 flex flex-col justify-between shadow-2xl overflow-hidden transition-all duration-300 hover:shadow-[0_25px_50px_-12px_rgba(212,132,106,0.25)]`}
            style={{ zIndex: i }}
          >
            <div className="absolute -top-40 -right-40 w-96 h-96 bg-clay/10 rounded-full blur-[100px]" />

            <div className="relative z-10 flex justify-between items-start">
              <span className="font-mono text-4xl md:text-6xl text-clay/50 transition-colors duration-300 group-hover:text-clay">
                {card.step}
              </span>
              <div className="bg-charcoal/30 p-6 rounded-2xl backdrop-blur-md border border-cream/10 transition-all duration-300 hover:border-clay/30 hover:bg-charcoal/40">
                <card.Visual />
              </div>
            </div>

            <div className="relative z-10 max-w-2xl mt-auto">
              <h3 className="font-heading font-bold text-4xl md:text-6xl text-cream mb-6 tracking-tight">
                {card.title}
              </h3>
              <p className="font-sans text-cream/80 text-lg md:text-2xl leading-relaxed text-balance">
                {card.desc}
              </p>
            </div>
          </div>
        ))}
      </div>
    </section>
  );
};

const ServiceArea = () => {
  const containerRef = useRef(null);
  const monitorBoxRef = useRef(null);
  const scanBarRef = useRef(null);

  useGSAP(
    () => {
      gsap.from('.sa-elem', {
        scrollTrigger: {
          trigger: containerRef.current,
          start: 'top 75%',
        },
        y: 30,
        opacity: 0,
        duration: 1,
        stagger: 0.15,
        ease: 'power3.out',
      });
    },
    { scope: containerRef }
  );

  useGSAP(() => {
    // Animate crack pulsing
    const cracks = monitorBoxRef.current?.querySelectorAll('.pressure-crack');
    if (cracks) {
      cracks.forEach((crack, i) => {
        gsap.to(crack, {
          opacity: 0.6,
          duration: 2,
          repeat: -1,
          yoyo: true,
          ease: 'sine.inOut',
          delay: i * 0.4,
        });
      });
    }

    // Animate injection points
    const injectionPoints = monitorBoxRef.current?.querySelectorAll('.monitor-injection-point');
    const injectionGlows = monitorBoxRef.current?.querySelectorAll('.monitor-injection-glow');

    if (injectionPoints && injectionGlows) {
      injectionPoints.forEach((point, i) => {
        gsap.to(point, {
          scale: 1.2,
          duration: 1.2,
          repeat: -1,
          yoyo: true,
          ease: 'sine.inOut',
          delay: i * 0.2,
        });
      });

      injectionGlows.forEach((glow, i) => {
        gsap.to(glow, {
          scale: 2.5,
          opacity: 0,
          duration: 1.8,
          repeat: -1,
          ease: 'power2.out',
          delay: i * 0.2,
        });
      });
    }

    // Scanning bar animation
    if (scanBarRef.current) {
      gsap.fromTo(
        scanBarRef.current,
        { y: -100 },
        {
          y: 400,
          duration: 3,
          repeat: -1,
          repeatDelay: 2,
          ease: 'power1.inOut',
        }
      );
    }
  }, { scope: monitorBoxRef });

  return (
    <section
      id="service-area"
      ref={containerRef}
      className="py-32 px-6 md:px-16 bg-cream border-t border-charcoal/5 relative overflow-hidden"
    >
      <div className="max-w-7xl mx-auto grid grid-cols-1 lg:grid-cols-2 gap-16 items-center relative z-10">
        <div>
          <h2 className="sa-elem font-heading font-bold text-4xl md:text-5xl text-charcoal mb-8 tracking-tight">
            Mastering Northern Virginia's Clay
          </h2>
          <div className="sa-elem font-sans text-charcoal/70 text-lg leading-relaxed space-y-6 mb-10">
            <p>
              We intimately understand the severe{' '}
              <strong>"shrink-swell"</strong> behavior of local heavy clay
              soils. During wet seasons, the soil expands, putting immense
              hydrostatic pressure on your basement walls. In dry seasons, it
              rapidly shrinks away, causing settlement and shifting.
            </p>
            <p>
              This is exactly why our flexible polyurethane and epoxy injection
              seals are fundamentally superior to rigid hydraulic cement or
              invasive exterior digging.{' '}
              <strong>
                Our seals flex with the natural movement of the Virginia earth
              </strong>
              , maintaining a permanent watertight barrier.
            </p>
          </div>

          <div className="sa-elem">
            <p className="font-mono text-sm text-charcoal/50 uppercase tracking-widest mb-4">
              Primary Deployment Zones
            </p>
            <div className="flex flex-wrap gap-3 font-mono text-xs font-semibold text-cream">
              <span className="bg-moss px-5 py-2.5 rounded-full flex items-center gap-2 shadow-md">
                <MapPin size={14} className="text-clay" /> Fairfax County
              </span>
              <span className="bg-moss px-5 py-2.5 rounded-full flex items-center gap-2 shadow-md">
                <MapPin size={14} className="text-clay" /> Prince William County
              </span>
              <span className="bg-moss px-5 py-2.5 rounded-full flex items-center gap-2 shadow-md">
                <MapPin size={14} className="text-clay" /> Loudoun County
              </span>
              <span className="bg-moss px-5 py-2.5 rounded-full flex items-center gap-2 shadow-md">
                <MapPin size={14} className="text-clay" /> Arlington/Alexandria
              </span>
            </div>
          </div>
        </div>

        <div
          ref={monitorBoxRef}
          className="sa-elem relative h-full min-h-[400px] w-full bg-charcoal rounded-[3rem] p-10 flex flex-col justify-between overflow-hidden shadow-2xl"
          style={{
            backgroundImage: `
              repeating-linear-gradient(
                0deg,
                rgba(255, 255, 255, 0.02) 0px,
                transparent 1px,
                transparent 20px,
                rgba(255, 255, 255, 0.02) 21px
              ),
              repeating-linear-gradient(
                90deg,
                rgba(255, 255, 255, 0.02) 0px,
                transparent 1px,
                transparent 20px,
                rgba(255, 255, 255, 0.02) 21px
              )
            `,
            backgroundColor: '#1a1a1a',
          }}
        >
          <div className="absolute inset-0 bg-gradient-to-t from-charcoal/90 to-transparent" />

          {/* Scanning Bar */}
          <div
            ref={scanBarRef}
            className="absolute left-0 w-full h-[2px] bg-gradient-to-r from-transparent via-clay/60 to-transparent z-20 blur-[1px]"
          />

          {/* Crack Network SVG */}
          <svg
            className="absolute inset-0 w-full h-full z-10"
            viewBox="0 0 400 400"
            preserveAspectRatio="xMidYMid meet"
          >
            <defs>
              <filter id="crack-glow">
                <feGaussianBlur stdDeviation="2" result="coloredBlur"/>
                <feMerge>
                  <feMergeNode in="coloredBlur"/>
                  <feMergeNode in="SourceGraphic"/>
                </feMerge>
              </filter>
              <filter id="monitor-glow">
                <feGaussianBlur stdDeviation="4" result="coloredBlur"/>
                <feMerge>
                  <feMergeNode in="coloredBlur"/>
                  <feMergeNode in="SourceGraphic"/>
                </feMerge>
              </filter>
            </defs>

            {/* Main vertical crack */}
            <path
              className="pressure-crack"
              d="M 200 50 Q 195 100, 205 150 Q 210 200, 195 250 Q 190 300, 200 350"
              stroke="#ff6b4a"
              strokeWidth="2"
              fill="none"
              strokeLinecap="round"
              opacity="0.3"
              filter="url(#crack-glow)"
            />

            {/* Horizontal spider crack 1 */}
            <path
              className="pressure-crack"
              d="M 100 150 Q 130 145, 195 150"
              stroke="#ff6b4a"
              strokeWidth="1.5"
              fill="none"
              strokeLinecap="round"
              opacity="0.3"
              filter="url(#crack-glow)"
            />

            {/* Horizontal spider crack 2 */}
            <path
              className="pressure-crack"
              d="M 205 250 Q 240 255, 300 250"
              stroke="#ff6b4a"
              strokeWidth="1.5"
              fill="none"
              strokeLinecap="round"
              opacity="0.3"
              filter="url(#crack-glow)"
            />

            {/* Injection Points */}
            {[
              { x: 200, y: 80 },
              { x: 150, y: 150 },
              { x: 205, y: 150 },
              { x: 195, y: 200 },
              { x: 225, y: 250 },
              { x: 195, y: 280 },
              { x: 200, y: 320 },
            ].map((pos, i) => (
              <g key={i}>
                <circle
                  className="monitor-injection-glow"
                  cx={pos.x}
                  cy={pos.y}
                  r="8"
                  fill="#D4846A"
                  opacity="0.5"
                  filter="url(#monitor-glow)"
                />
                <circle
                  className="monitor-injection-point"
                  cx={pos.x}
                  cy={pos.y}
                  r="4"
                  fill="#D4846A"
                  opacity="0.9"
                />
                <circle
                  cx={pos.x}
                  cy={pos.y}
                  r="1.5"
                  fill="#F2F0E9"
                />
              </g>
            ))}
          </svg>

          <div className="relative z-30 font-mono text-clay text-sm flex items-center gap-3">
            <div className="w-2 h-2 rounded-full bg-clay animate-pulse" />
            PRECISION POLYURETHANE INJECTION: ACTIVE SEALING PROTOCOL
          </div>

          <div className="relative z-30 mt-auto">
            <h3 className="font-heading font-bold text-3xl text-cream mb-2">
              Regional Hydrostatic Pressure: HIGH
            </h3>
            <p className="font-sans text-cream/70">
              Significant soil movement detected across the Northern Virginia clay belt. Foundation inspections recommended for all regional residential structures.
            </p>
          </div>
        </div>
      </div>
    </section>
  );
};

const ContactSection = () => {
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [submitSuccess, setSubmitSuccess] = useState(false);
  const [selectedFile, setSelectedFile] = useState<string | null>(null);

  const handleFileChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (file) {
      setSelectedFile(file.name);
    } else {
      setSelectedFile(null);
    }
  };

  const handleSubmit = async (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    setIsSubmitting(true);

    const form = e.currentTarget;
    const formData = new FormData(form);

    try {
      let photoUrl = '';

      // If there's a file, upload it to Supabase Storage first
      const fileInput = form.querySelector('input[type="file"]') as HTMLInputElement;
      if (fileInput?.files?.[0]) {
        const file = fileInput.files[0];
        const fileExt = file.name.split('.').pop();
        const fileName = `${Date.now()}-${Math.random().toString(36).substring(7)}.${fileExt}`;

        const { data: uploadData, error: uploadError } = await supabase.storage
          .from('crack-photos')
          .upload(fileName, file, {
            cacheControl: '3600',
            upsert: false
          });

        if (uploadError) {
          console.error('Upload error:', uploadError);
          alert('Failed to upload image. Please try again.');
          setIsSubmitting(false);
          return;
        }

        // Get the public URL
        const { data: { publicUrl } } = supabase.storage
          .from('crack-photos')
          .getPublicUrl(fileName);

        photoUrl = publicUrl;
      }

      // Get form values
      const firstName = formData.get('First Name') as string;
      const lastName = formData.get('Last Name') as string;
      const email = formData.get('Email') as string;
      const phone = formData.get('Phone') as string;
      const services = formData.getAll('Service') as string[];

      // Save to Supabase database
      const { error: dbError } = await supabase
        .from('contact_submissions')
        .insert([{
          first_name: firstName,
          last_name: lastName,
          email: email,
          phone: phone,
          services: services,
          photo_url: photoUrl || null
        }]);

      if (dbError) {
        console.error('Database error:', dbError);
      }

      // Remove the file from formData and add the URL instead
      formData.delete('photo');
      if (photoUrl) {
        formData.append('Photo URL', photoUrl);
      }

      // Send to Formspree
      const response = await fetch('https://formspree.io/f/xwvrbbjn', {
        method: 'POST',
        body: formData,
        headers: {
          'Accept': 'application/json'
        }
      });

      const result = await response.json();

      if (response.ok) {
        setSubmitSuccess(true);
        form.reset();
        setSelectedFile(null);
        setTimeout(() => setSubmitSuccess(false), 10000);
      } else {
        console.error('Formspree error:', result);
        alert(`Submission failed: ${result.error || 'Unknown error'}`);
      }
    } catch (error) {
      console.error('Form submission error:', error);
      alert('Network error - please try again');
    } finally {
      setIsSubmitting(false);
    }
  };

  return (
    <section
      id="contact"
      className="py-32 px-6 md:px-16 bg-cream flex justify-center border-t border-charcoal/5"
    >
      <div className="max-w-6xl w-full bg-charcoal rounded-[3rem] p-8 md:p-16 flex flex-col lg:flex-row gap-12 lg:gap-20 relative overflow-hidden shadow-2xl items-center">
        <div className="absolute top-0 left-0 w-full h-full bg-gradient-to-br from-moss/20 to-transparent pointer-events-none" />

        <div className="flex-1 relative z-10 text-cream w-full">
          <h2 className="font-drama italic text-5xl md:text-7xl mb-6 leading-tight">
            Secure Your <br className="hidden md:block" />
            Foundation.
          </h2>
          <p className="font-sans text-cream/70 text-lg md:text-xl mb-8 leading-relaxed">
            Schedule your free, zero-pressure evaluation across the Northern Virginia region.
          </p>
          <div className="flex flex-col gap-7 text-base">
            <a
              href="tel:7039948748"
              className="flex items-center gap-3 text-cream/80 hover:text-clay transition-colors font-mono"
            >
              <span className="w-8 h-[1px] bg-clay"></span> (703) 994-8748
            </a>
            <a
              href="mailto:info@precisioncrackrepair.com"
              className="flex items-center gap-3 text-cream hover:text-clay transition-colors pb-4 font-sans font-bold"
            >
              <span className="w-8 h-[1px] bg-clay"></span>
              <span className="break-all">info@precisioncrackrepair.com</span>
            </a>
          </div>
        </div>

        {submitSuccess ? (
          <div className="flex-1 relative z-10 w-full flex items-center justify-center bg-black/20 p-8 rounded-[2rem] border border-cream/5 backdrop-blur-md shadow-lg min-h-[400px]">
            <div className="text-center text-cream">
              <p className="font-drama italic text-4xl md:text-5xl mb-6 text-clay">
                Form Submitted Successfully!
              </p>
              <p className="font-sans text-lg md:text-xl leading-relaxed max-w-lg mx-auto font-bold">
                We have received your request and photo. Please do not resubmit; a specialist will contact you directly.
              </p>
            </div>
          </div>
        ) : (
          <form
            onSubmit={handleSubmit}
            encType="multipart/form-data"
            className="flex-1 relative z-10 w-full flex flex-col gap-5 bg-black/20 p-8 rounded-[2rem] border border-cream/5 backdrop-blur-md shadow-lg"
          >
          <div className="grid grid-cols-1 md:grid-cols-2 gap-5">
            <input
              type="text"
              name="First Name"
              placeholder="First Name *"
              required
              className="w-full bg-black/30 border border-cream/10 rounded-xl px-5 py-4 text-cream placeholder:text-cream/40 focus:outline-none focus:border-clay focus:bg-black/50 transition-all font-sans"
            />
            <input
              type="text"
              name="Last Name"
              placeholder="Last Name *"
              required
              className="w-full bg-black/30 border border-cream/10 rounded-xl px-5 py-4 text-cream placeholder:text-cream/40 focus:outline-none focus:border-clay focus:bg-black/50 transition-all font-sans"
            />
          </div>

          <input
            type="email"
            name="Email"
            placeholder="Email Address *"
            required
            className="w-full bg-black/30 border border-cream/10 rounded-xl px-5 py-4 text-cream placeholder:text-cream/70 focus:outline-none focus:border-clay focus:bg-black/50 transition-all font-sans"
          />

          <input
            type="tel"
            name="Phone"
            placeholder="Phone Number *"
            required
            className="w-full bg-black/30 border border-cream/10 rounded-xl px-5 py-4 text-cream placeholder:text-cream/70 focus:outline-none focus:border-clay focus:bg-black/50 transition-all font-sans"
          />

          <div className="flex flex-col gap-3 mt-2 font-mono text-sm">
            <label className="flex items-center gap-3 cursor-pointer group">
              <input
                type="checkbox"
                name="Service"
                value="Crack Repair Estimate"
                className="w-5 h-5 accent-clay bg-black/30 border-cream/10 rounded cursor-pointer"
              />
              <span className="text-cream group-hover:text-clay transition-colors">
                Crack Repair Estimate
              </span>
            </label>
            <label className="flex items-center gap-3 cursor-pointer group">
              <input
                type="checkbox"
                name="Service"
                value="Second Opinion"
                className="w-5 h-5 accent-clay bg-black/30 border-cream/10 rounded cursor-pointer"
              />
              <span className="text-cream group-hover:text-clay transition-colors">
                Second Opinion
              </span>
            </label>
          </div>

          {/* Diagnostic Photo Upload Dropzone */}
          <div className="mt-2 border border-dashed border-cream/20 rounded-xl p-5 bg-black/20 hover:bg-black/30 hover:border-clay/50 transition-colors group relative overflow-hidden">
            <label className="flex flex-col items-center justify-center gap-3 cursor-pointer relative z-10 w-full h-full">
              <div className="flex items-center gap-2 text-clay">
                <Camera
                  size={22}
                  className="group-hover:scale-110 transition-transform"
                />
                <span className="font-sans font-semibold text-cream">
                  Upload a photo of the crack{' '}
                  <span className="text-cream/50 font-normal">(Optional)</span>
                </span>
              </div>
              <p className="font-mono text-[10px] text-cream/50 text-center max-w-xs leading-relaxed">
                Helps us provide a more accurate initial assessment.
              </p>
              <input
                type="file"
                name="photo"
                accept="image/*"
                onChange={handleFileChange}
                className="absolute inset-0 w-full h-full opacity-0 cursor-pointer"
              />
            </label>
            {selectedFile && (
              <div className="mt-3 flex items-center justify-center gap-2 text-green-400 font-sans text-sm">
                <CheckCircle2 size={16} />
                <span>File Selected: {selectedFile}</span>
              </div>
            )}
          </div>

          <p className="mt-6 text-cream/60 text-sm italic font-sans">
            Note: Upon clicking submit, you will see a confirmation message on this screen. No email confirmation will be sent.
          </p>

          <button
            type="submit"
            disabled={isSubmitting}
            className="mt-2 border border-clay text-clay px-8 py-4 rounded-full font-sans font-semibold tracking-wide hover:bg-clay hover:text-cream hover:shadow-[0_0_20px_rgba(204,88,51,0.4)] transition-all duration-300 w-full md:w-auto self-start flex items-center justify-center gap-2 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            {isSubmitting ? 'Uploading & Sending...' : 'Submit Request'}{' '}
            {!isSubmitting && <ArrowRight size={18} />}
          </button>
        </form>
        )}
      </div>
    </section>
  );
};

const Footer = () => {
  return (
    <footer className="bg-charcoal pt-24 pb-12 px-6 md:px-16 rounded-t-[4rem] text-cream mt-[-4rem] relative z-20 border-t border-charcoal/50">
      <div className="max-w-7xl mx-auto grid grid-cols-1 md:grid-cols-4 gap-12 mb-24">
        <div className="md:col-span-2 flex flex-col items-start">
          <a href="#" className="mb-8 block">
            <div className="flex flex-col items-center gap-2">
              <img
                src="/Precision_Logo.png.png"
                alt="Precision Foundation Crack Repair"
                className="h-[80px] object-contain"
              />
              <span className="font-sans text-[12px] uppercase tracking-wider text-orange-600">
                NORTHERN VIRGINIA FOUNDATION AUTHORITY
              </span>
            </div>
          </a>
          <p className="font-sans text-cream/60 max-w-sm mb-8 leading-relaxed">
            Specialized non-structural foundation crack repair in Northern
            Virginia. Engineering resilience against heavy clay soils.
          </p>
          <div className="inline-flex items-center gap-3 bg-moss/40 border border-moss px-4 py-2 rounded-full">
            <div className="w-2 h-2 rounded-full bg-green-500 animate-pulse" />
            <span className="font-mono text-xs uppercase tracking-widest text-cream/90">
              System Operational: NoVA
            </span>
          </div>
        </div>

        <div className="flex flex-col gap-4 items-center">
          <h4 className="font-mono text-sm text-clay uppercase tracking-widest mb-1">
            Serving the NOVA Region
          </h4>
          <div className="flex items-center justify-center my-4">
            <MapPin size={64} className="text-clay" strokeWidth={1.5} />
          </div>
          <p className="font-sans text-xs text-cream/70 leading-relaxed text-center">
            Expertly serving the Northern Virginia region.
          </p>
        </div>

        <div className="flex flex-col gap-4">
          <h4 className="font-mono text-sm text-clay uppercase tracking-widest mb-2">
            Contact & Legal
          </h4>
          <a
            href="tel:7039948748"
            className="font-sans text-cream/70 hover:text-cream transition-colors"
          >
            (703) 994-8748
          </a>
          <a
            href="mailto:info@precisioncrackrepair.com"
            className="font-sans text-cream/70 hover:text-cream transition-colors"
          >
            info@precisioncrackrepair.com
          </a>
          <span className="font-sans text-cream/70 mt-4">
            Licensed, Bonded, and Insured
          </span>
        </div>
      </div>

      <div className="max-w-7xl mx-auto border-t border-cream/10 pt-8 flex flex-col md:flex-row justify-between items-center gap-4">
        <p className="font-mono text-xs text-cream/40 text-center md:text-left">
          © {new Date().getFullYear()} Precision Foundation Crack Repair
          Services LLC. All rights reserved.
        </p>
        <p className="font-mono text-xs text-cream/40">
          Northern Virginia's Foundation Authority
        </p>
      </div>
    </footer>
  );
};

function App() {
  const [showAdmin, setShowAdmin] = useState(false);

  useEffect(() => {
    const checkAdminRoute = () => {
      if (window.location.hash === '#admin') {
        setShowAdmin(true);
      }
    };

    checkAdminRoute();
    window.addEventListener('hashchange', checkAdminRoute);

    return () => window.removeEventListener('hashchange', checkAdminRoute);
  }, []);

  if (showAdmin) {
    return <AdminPanel onBack={() => {
      window.location.hash = '';
      setShowAdmin(false);
    }} />;
  }

  return (
    <div className="relative w-full bg-cream text-charcoal">
      <NoiseOverlay />
      <Navbar />
      <main>
        <Hero />
        <Features />
        <ExpertPhilosophy />
        <Protocol />
        <ServiceArea />
        <ContactSection />
      </main>
      <Footer />
    </div>
  );
}

export default App;
