interface Props {
  size?: number;
}

export function LagZeroLogo({ size = 26 }: Props) {
  return (
    <svg width={size} height={size} viewBox="0 0 128 128" fill="none" style={{ flexShrink: 0, display: 'block' }}>
      <defs>
        <linearGradient id="lzUiBg" x1="0" y1="0" x2="128" y2="128" gradientUnits="userSpaceOnUse">
          <stop offset="0%" stopColor="#0B0D13" />
          <stop offset="100%" stopColor="#181D2B" />
        </linearGradient>
        <linearGradient id="lzUiSilver" x1="0" y1="0" x2="128" y2="128" gradientUnits="userSpaceOnUse">
          <stop offset="0%" stopColor="#F8FAFC" />
          <stop offset="50%" stopColor="#94A3B8" />
          <stop offset="100%" stopColor="#E2E8F0" />
        </linearGradient>
        <linearGradient id="lzUiCrimson" x1="20" y1="108" x2="108" y2="20" gradientUnits="userSpaceOnUse">
          <stop offset="0%" stopColor="#E11D48" />
          <stop offset="100%" stopColor="#FB7185" />
        </linearGradient>
      </defs>
      <rect x="4" y="4" width="120" height="120" rx="26" fill="url(#lzUiBg)" stroke="url(#lzUiSilver)" strokeWidth="4" />
      <path d="M64 14V26M64 102V114M14 64H26M102 64H114" stroke="#6366F1" strokeWidth="4.5" strokeLinecap="round" />
      <circle cx="64" cy="64" r="35" stroke="url(#lzUiSilver)" strokeWidth="10.5" />
      <line x1="30" y1="98" x2="98" y2="30" stroke="url(#lzUiCrimson)" strokeWidth="11" strokeLinecap="round" />
      <circle cx="64" cy="64" r="5" fill="#F8FAFC" />
    </svg>
  );
}
