# DrapLuxe - Site E-Commerce de Vente de Draps

Site e-commerce moderne et complet pour la vente de draps 100% coton de qualité supérieure.

## 🌟 Produits Disponibles

### Draps 100% Coton Qualité Supérieure

**Prix : 5000 FCFA l'unité**

Ensemble complet comprenant :
- **Drap de lit** : 240x250cm
- **Taies d'oreiller** : 50x70cm

**Stock disponible** : 50 unités par couleur

### 10 Couleurs Disponibles

1. ⚪ **Blanc**
2. 🟤 **Beige**
3. 🔴 **Rouge**
4. 🔵 **Bleu**
5. 🌸 **Rose**
6. 🟠 **Orange**
7. 🟤 **Marron**
8. 🔵 **Bleu Foncé**
9. ⚫ **Noir**
10. ⚪ **Gris**

## 📞 Contact

**Téléphone** : 00 221 77 701 05 95  
**Email** : contact@drapluxe.fr

## 🌟 Fonctionnalités

### Frontend
- **Page d'accueil** : Hero section attrayante, produits vedettes
- **Boutique** : Catalogue complet avec tous les produits
- **Pages produits** : Détails complets avec images, descriptions, caractéristiques
- **Panier d'achat** : Gestion du panier avec localStorage
- **Processus de commande** : Formulaire de checkout intégré
- **Design responsive** : Optimisé pour mobile, tablette et desktop

### Backend
- **API REST** : Endpoints pour produits, catégories, et commandes
- **Base de données PostgreSQL** : Gestion des données avec Drizzle ORM
- **Gestion du stock** : Mise à jour automatique lors des commandes (50 unités par couleur)
- **Seed de données** : 10 produits dans 10 couleurs différentes

## 🚀 Démarrage

### 1. Installation
```bash
npm install
```

### 2. Configuration de la base de données
```bash
# Appliquer le schéma
npx drizzle-kit push

# Remplir avec les données initiales (10 produits)
curl -X POST http://localhost:3000/api/seed
```

### 3. Développement
```bash
npm run dev
```

Ouvrez [http://localhost:3000](http://localhost:3000)

### 4. Production
```bash
npm run build
npm start
```

## 📋 Caractéristiques des Produits

- **Matière** : 100% Coton Qualité Supérieure
- **Nombre de fils** : 300
- **Taille drap** : 240x250cm
- **Taille oreiller** : 50x70cm
- **Prix unitaire** : 5000 FCFA
- **Stock par couleur** : 50 unités

## 🎨 Design

- **Couleurs principales** : Indigo (#4F46E5) et nuances de gris
- **Police** : System fonts optimisées
- **Layout** : Mobile-first, responsive grid
- **Composants réutilisables** : Navbar, Footer, ProductCard

## 🛠️ API Endpoints

- `GET /api/products` - Liste tous les produits
- `GET /api/products/[slug]` - Détails d'un produit
- `GET /api/categories` - Liste toutes les catégories
- `POST /api/orders` - Créer une nouvelle commande
- `POST /api/seed` - Remplir la base de données

## 📱 Pages

- `/` - Page d'accueil
- `/boutique` - Catalogue de produits
- `/produit/[slug]` - Page de détail produit
- `/panier` - Panier et checkout

## 🔧 Technologies Utilisées

- **Framework** : Next.js 16.2
- **Language** : TypeScript
- **Styling** : Tailwind CSS
- **Database** : PostgreSQL
- **ORM** : Drizzle ORM
- **Icons** : Lucide React
- **ID Generation** : CUID2

## 💰 Informations Produits

Tous les draps sont vendus au prix de **5000 FCFA** par ensemble (drap + taies d'oreiller).

Stock disponible : **50 unités par couleur** (500 unités au total)

## 📦 Remplacement des Images

Pour remplacer les images des produits par vos propres photos :

1. Placez vos images dans le dossier `public/images/`
2. Nommez-les selon le format : `drap-[couleur].jpg`
   - Exemple : `drap-blanc.jpg`, `drap-rouge.jpg`, etc.
3. Les images seront automatiquement affichées sur le site

### Noms de fichiers attendus :
- `drap-blanc.jpg`
- `drap-beige.jpg`
- `drap-rouge.jpg`
- `drap-bleu.jpg`
- `drap-rose.jpg`
- `drap-orange.jpg`
- `drap-marron.jpg`
- `drap-bleu-fonce.jpg`
- `drap-noir.jpg`
- `drap-gris.jpg`

## 📄 License

Ce projet est un site e-commerce pour la vente de draps en ligne.
