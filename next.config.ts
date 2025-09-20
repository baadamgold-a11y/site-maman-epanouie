import type { NextConfig } from 'next'

const nextConfig: NextConfig = {
  // Configuration pour Next.js 15 - appDir est maintenant par défaut
  images: {
    domains: ['images.unsplash.com', 'via.placeholder.com'],
  },
  env: {
    CUSTOM_KEY: 'my-value',
  },
  // Optimisations pour la production
  compress: true,
  poweredByHeader: false,
}

export default nextConfig
