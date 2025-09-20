# Maman Épanouie - Site Web Complet

Site web professionnel pour "Maman Épanouie" développé avec Next.js 15, incluant la méthode GHTK (Gratitude, Harmonie, Transformation, Kinésie) pour l'accompagnement des mamans en post-partum.

## 🌟 Fonctionnalités

### Frontend
- **Design moderne et responsive** avec Tailwind CSS
- **Interface utilisateur intuitive** avec composants réutilisables
- **Pages principales** : Accueil, Méthode, Programmes, Témoignages, Contact
- **Pages légales** complètes : Mentions légales, Confidentialité, CGU, Remboursement
- **Optimisation SEO** avec métadonnées dynamiques et sitemap
- **Accessibilité** respectant les standards WCAG

### Backend & API
- **API Routes Next.js** pour toutes les fonctionnalités
- **Authentification JWT** sécurisée pour les utilisateurs et admins
- **Intégration Stripe** pour les paiements et abonnements
- **Base de données Supabase** avec schéma complet
- **Système d'emails** avec SendGrid/SMTP
- **Gestion des webhooks** Stripe pour les paiements

### Interface d'Administration
- **Dashboard complet** avec statistiques en temps réel
- **Gestion des utilisateurs** et abonnements
- **Modération des témoignages** et contenus
- **Gestion des messages** de contact
- **Paramètres système** configurables
- **Logs d'activité** pour le suivi

### Intégrations
- **Stripe** : Paiements sécurisés et gestion des abonnements
- **Supabase** : Base de données PostgreSQL avec authentification
- **SendGrid/SMTP** : Envoi d'emails transactionnels et marketing
- **Vercel** : Déploiement et hébergement optimisé

## 🚀 Installation

### Prérequis
- Node.js 20.x ou supérieur
- npm ou yarn
- Compte Supabase
- Compte Stripe
- Compte SendGrid (optionnel)

### 1. Cloner le projet
```bash
git clone <url-du-repo>
cd maman-epanouie-final-nextjs
```

### 2. Installer les dépendances
```bash
npm install --legacy-peer-deps
```

### 3. Configuration des variables d'environnement
Copiez le fichier `.env.example` vers `.env.local` et configurez les variables :

```bash
cp .env.example .env.local
```

Remplissez les variables dans `.env.local` :

```env
# Configuration générale
NEXT_PUBLIC_BASE_URL=http://localhost:3000
NODE_ENV=development

# JWT Configuration
JWT_SECRET=your-super-secret-jwt-key-here
JWT_EXPIRES_IN=7d

# Supabase Configuration
NEXT_PUBLIC_SUPABASE_URL=your-supabase-url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-supabase-anon-key
SUPABASE_SERVICE_ROLE_KEY=your-supabase-service-role-key

# Stripe Configuration
STRIPE_PUBLISHABLE_KEY=pk_test_your-stripe-publishable-key
STRIPE_SECRET_KEY=sk_test_your-stripe-secret-key
STRIPE_WEBHOOK_SECRET=whsec_your-stripe-webhook-secret

# Email Configuration
SENDGRID_API_KEY=SG.your-sendgrid-api-key
FROM_EMAIL=contact@maman-epanouie.com

# Admin Configuration
ADMIN_EMAIL=admin@maman-epanouie.com
ADMIN_SECRET_KEY=your-admin-secret-key-for-creation
```

### 4. Configuration de la base de données
1. Créez un projet Supabase
2. Exécutez le schéma de base de données :
```bash
# Dans l'interface Supabase SQL Editor
# Copiez et exécutez le contenu de supabase/schema.sql
```
3. Optionnel : Insérez les données d'exemple :
```bash
# Copiez et exécutez le contenu de supabase/seed.sql
```

### 5. Configuration Stripe
1. Créez des produits dans Stripe Dashboard
2. Configurez les webhooks Stripe vers `/api/stripe/webhook`
3. Ajoutez les clés dans les variables d'environnement

### 6. Lancer le serveur de développement
```bash
npm run dev
```

Le site sera accessible sur `http://localhost:3000`

## 📁 Structure du projet

```
maman-epanouie-final-nextjs/
├── src/
│   ├── app/                    # App Router Next.js 15
│   │   ├── admin/             # Interface d'administration
│   │   ├── api/               # API Routes
│   │   ├── mentions-legales/  # Pages légales
│   │   ├── confidentialite/
│   │   ├── conditions/
│   │   └── ...
│   ├── components/            # Composants React réutilisables
│   └── lib/                   # Utilitaires et configurations
│       ├── supabase.ts        # Client Supabase
│       ├── stripe.ts          # Client Stripe
│       ├── email.ts           # Système d'emails
│       ├── auth.ts            # Authentification JWT
│       └── utils.ts           # Utilitaires généraux
├── supabase/
│   ├── schema.sql             # Schéma de base de données
│   └── seed.sql               # Données d'exemple
├── public/                    # Fichiers statiques
├── package.json
├── next.config.ts
├── tailwind.config.ts
└── vercel.json               # Configuration Vercel
```

## 🔧 Configuration des services

### Supabase
1. Créez un nouveau projet sur [supabase.com](https://supabase.com)
2. Récupérez l'URL et les clés API
3. Exécutez le schéma SQL fourni
4. Configurez les politiques RLS si nécessaire

### Stripe
1. Créez un compte sur [stripe.com](https://stripe.com)
2. Configurez les produits et prix
3. Ajoutez les webhooks :
   - URL : `https://votre-domaine.com/api/stripe/webhook`
   - Événements : `checkout.session.completed`, `customer.subscription.updated`, etc.

### SendGrid (optionnel)
1. Créez un compte sur [sendgrid.com](https://sendgrid.com)
2. Générez une clé API
3. Configurez les templates d'emails si souhaité

## 🚀 Déploiement sur Vercel

### 1. Préparation
```bash
# Build local pour vérifier
npm run build
```

### 2. Déploiement
```bash
# Via Vercel CLI
npm i -g vercel
vercel

# Ou connectez votre repo GitHub à Vercel
```

### 3. Configuration des variables d'environnement
Dans le dashboard Vercel, ajoutez toutes les variables d'environnement de production.

### 4. Configuration des domaines
1. Ajoutez votre domaine personnalisé
2. Configurez les DNS
3. Activez HTTPS automatique

## 👤 Création d'un compte administrateur

Pour créer le premier compte administrateur :

```bash
curl -X POST https://votre-domaine.com/api/auth/admin \
  -H "Content-Type: application/json" \
  -d '{
    "action": "create",
    "email": "admin@maman-epanouie.com",
    "password": "VotreMotDePasseSecurise123!",
    "firstName": "Admin",
    "lastName": "Principal",
    "secretKey": "your-admin-secret-key-for-creation"
  }'
```

## 📊 Fonctionnalités principales

### Pour les utilisateurs
- **Inscription et connexion** sécurisées
- **Programmes d'abonnement** avec paiement Stripe
- **Accès aux contenus** selon l'abonnement
- **Témoignages** et avis clients
- **Contact** avec l'équipe

### Pour les administrateurs
- **Dashboard** avec métriques
- **Gestion des utilisateurs** et abonnements
- **Modération** des témoignages
- **Gestion du contenu** (articles, recettes, guides)
- **Messages de contact** avec statuts
- **Paramètres système** configurables

## 🔒 Sécurité

- **Authentification JWT** avec tokens sécurisés
- **Chiffrement des mots de passe** avec bcrypt
- **Validation des données** côté client et serveur
- **Protection CSRF** et XSS
- **Headers de sécurité** configurés
- **HTTPS** obligatoire en production
- **Row Level Security** sur Supabase

## 📈 Performance

- **Next.js 15** avec App Router pour des performances optimales
- **Images optimisées** avec next/image
- **Lazy loading** des composants
- **Cache** intelligent des API
- **CDN** Vercel pour la distribution
- **Compression** automatique des assets

## 🎨 Design et UX

- **Design responsive** mobile-first
- **Palette de couleurs** cohérente
- **Typographie** lisible et accessible
- **Animations** fluides avec Tailwind
- **Loading states** pour une meilleure UX
- **Messages d'erreur** informatifs

## 📞 Support

Pour toute question ou problème :
- **Email** : support@maman-epanouie.com
- **Documentation** : Consultez ce README
- **Issues** : Créez une issue sur le repository

## 📄 Licence

Ce projet est propriétaire et confidentiel. Tous droits réservés à Maman Épanouie SARL.

## 🔄 Mises à jour

Pour mettre à jour le projet :

```bash
# Récupérer les dernières modifications
git pull origin main

# Mettre à jour les dépendances
npm install --legacy-peer-deps

# Relancer le build
npm run build
```

---

**Développé avec ❤️ pour les mamans épanouies**
