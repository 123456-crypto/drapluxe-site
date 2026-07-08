# 📖 Guide d'Installation SIMPLIFIÉ - DrapLuxe

## 🎯 Choisissez votre méthode

---

## ✨ MÉTHODE 1 : EN LIGNE (Le plus simple - RECOMMANDÉ)

### **Aucune installation nécessaire !**

#### Option A : Vercel + Neon (100% Gratuit)

**Durée : 10 minutes**

1. **Créer une base de données gratuite**
   - Allez sur https://neon.tech
   - Cliquez sur "Sign up" (gratuit)
   - Créez un nouveau projet
   - Copiez l'URL de connexion (ressemble à : `postgresql://user:pass@xxx.neon.tech/neondb`)

2. **Créer un compte Vercel**
   - Allez sur https://vercel.com
   - Cliquez sur "Sign up" avec GitHub/Google/Email

3. **Uploader votre projet**
   - Sur Vercel, cliquez sur "Add New" → "Project"
   - Uploadez le dossier ZIP ou connectez GitHub
   - Cliquez sur "Deploy"

4. **Configurer la base de données**
   - Dans Vercel, allez dans "Settings" → "Environment Variables"
   - Ajoutez :
     - Name: `DATABASE_URL`
     - Value: (collez l'URL de Neon)
   - Cliquez sur "Save"
   - Redéployez le projet

5. **Créer les produits**
   - Visitez : `https://votre-site.vercel.app/api/seed`
   - ✅ C'est fait ! Vos 10 produits sont créés

6. **Accédez au site**
   - `https://votre-site.vercel.app`

---

#### Option B : Railway (Encore plus simple)

**Durée : 5 minutes**

1. Allez sur https://railway.app
2. Connectez-vous avec GitHub
3. Cliquez sur "New Project" → "Deploy from GitHub repo"
4. Uploadez votre code
5. Railway créera AUTOMATIQUEMENT la base de données PostgreSQL
6. Visitez `votre-site.railway.app/api/seed`
7. ✅ Terminé !

---

## 💻 MÉTHODE 2 : SUR VOTRE ORDINATEUR

### **Prérequis : Node.js**

**Vérifiez si Node.js est installé :**
- Ouvrez un terminal/invite de commandes
- Tapez : `node --version`
- Si ça affiche une version (ex: v18.x.x) → OK !
- Sinon, téléchargez : https://nodejs.org/ (version LTS)

---

### **Windows**

1. **Décompressez le ZIP**
2. **Double-cliquez sur : `INSTALLATION-WINDOWS.bat`**
3. Suivez les instructions à l'écran
4. **Choisissez l'option de base de données :**

   **Option A (Facile) : Base de données en ligne**
   - Allez sur https://neon.tech
   - Créez un compte gratuit
   - Créez une base de données
   - Copiez l'URL de connexion
   - Ouvrez le fichier `.env` avec Notepad
   - Remplacez la ligne `DATABASE_URL=...` par votre URL

   **Option B (Avancé) : PostgreSQL local**
   - Téléchargez : https://www.postgresql.org/download/windows/
   - Installez avec mot de passe : `postgres`
   - Le fichier `.env` est déjà configuré

5. **Double-cliquez sur : `START-DEV.bat`**
6. Attendez que ça démarre
7. **Ouvrez Chrome/Firefox et allez sur : `http://localhost:3000/api/seed`**
8. **Puis allez sur : `http://localhost:3000`**

✅ **C'est terminé !**

---

### **Mac / Linux**

1. **Décompressez le ZIP**
2. Ouvrez le Terminal
3. Allez dans le dossier :
   ```bash
   cd /chemin/vers/drapluxe
   ```

4. Rendez les scripts exécutables :
   ```bash
   chmod +x INSTALLATION-MAC-LINUX.sh START-DEV.sh
   ```

5. Exécutez l'installation :
   ```bash
   ./INSTALLATION-MAC-LINUX.sh
   ```

6. **Choisissez l'option de base de données :**

   **Option A (Facile) : Base de données en ligne**
   - Allez sur https://neon.tech
   - Créez un compte gratuit
   - Créez une base de données
   - Copiez l'URL
   - Modifiez le fichier `.env` :
     ```bash
     nano .env
     ```
   - Remplacez `DATABASE_URL=...` par votre URL
   - Sauvegardez (Ctrl+X, puis Y, puis Enter)

   **Option B (Avancé) : PostgreSQL local**
   - Mac: `brew install postgresql && brew services start postgresql`
   - Linux: `sudo apt install postgresql && sudo systemctl start postgresql`

7. Démarrez le serveur :
   ```bash
   ./START-DEV.sh
   ```

8. **Ouvrez le navigateur sur : `http://localhost:3000/api/seed`**
9. **Puis allez sur : `http://localhost:3000`**

✅ **C'est terminé !**

---

## 🆘 PROBLÈMES FRÉQUENTS

### ❌ "node n'est pas reconnu..."
➡️ Installez Node.js : https://nodejs.org/

### ❌ "Cannot connect to database"
➡️ **Solution la plus simple :** Utilisez Neon.tech (base de données en ligne gratuite)
1. Créez un compte sur https://neon.tech
2. Copiez l'URL de connexion
3. Mettez-la dans le fichier `.env`

### ❌ "Port 3000 already in use"
➡️ Un autre programme utilise le port 3000
- Windows : Tuez le processus ou redémarrez
- Ou changez le port : `PORT=3001 npm run dev`

### ❌ "Le site est vide, pas de produits"
➡️ Vous avez oublié d'aller sur `/api/seed`
- Visitez : `http://localhost:3000/api/seed`
- Rafraîchissez la page d'accueil

---

## 🎉 APRÈS L'INSTALLATION

### **Accéder au site**
- Local : `http://localhost:3000`
- En ligne : Votre URL Vercel/Railway

### **Tester le site**
1. ✅ Page d'accueil
2. ✅ Boutique (10 produits)
3. ✅ Cliquez sur un produit
4. ✅ Ajoutez au panier
5. ✅ Passez une commande test

### **Remplacer les images**
- Placez vos photos dans : `public/images/`
- Nommez-les : `drap-blanc.jpg`, `drap-rouge.jpg`, etc.

---

## 💡 QUELLE MÉTHODE CHOISIR ?

| Méthode | Difficulté | Avantages | Pour qui ? |
|---------|-----------|-----------|-----------|
| **Vercel + Neon** | ⭐ Facile | Gratuit, en ligne, rapide | Tout le monde |
| **Railway** | ⭐ Très facile | Tout automatique | Débutants |
| **Local (Windows)** | ⭐⭐ Moyen | Contrôle total | Développeurs |
| **Local (Mac/Linux)** | ⭐⭐ Moyen | Contrôle total | Développeurs |

---

## 📞 BESOIN D'AIDE ?

Si vous êtes bloqué, dites-moi :
1. Quel système d'exploitation ? (Windows/Mac/Linux)
2. Quelle méthode vous essayez ?
3. Quel message d'erreur vous voyez ?

Je vous guiderai pas à pas ! 😊
