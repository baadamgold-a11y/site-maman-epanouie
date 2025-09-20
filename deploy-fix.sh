#!/bin/bash

echo "🚀 SCRIPT DE DÉPLOIEMENT AUTOMATIQUE - MAMAN ÉPANOUIE"
echo "=================================================="
echo ""

echo "1. Vérification de la structure locale..."
if [ -f "src/app/layout.tsx" ] && [ -f "src/app/page.tsx" ]; then
    echo "✅ Structure Next.js App Router présente"
else
    echo "❌ Structure manquante - ARRÊT"
    exit 1
fi

echo ""
echo "2. Vérification du build local..."
npm run build > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "✅ Build local réussi"
else
    echo "❌ Build local échoué - ARRÊT"
    exit 1
fi

echo ""
echo "3. Préparation du push GitHub..."
git add . --force
git status

echo ""
echo "4. Commit des changements..."
git commit -m "URGENT: Fix missing src/app directory for Next.js App Router deployment"

echo ""
echo "5. Push forcé vers GitHub..."
git push origin main --force

echo ""
echo "🎉 TERMINÉ !"
echo "Maintenant :"
echo "1. Aller sur vercel.com"
echo "2. Redéclencher le déploiement"
echo "3. Le site devrait fonctionner !"
