# Checklist de déploiement — Site éditorial Martigua

## 1. Avant déploiement (CI / PR)
- [ ] Merger / rebaser `feat/editorial-site` sur `origin/main` (déjà fait).
- [ ] `bin/rspec` vert (0 failures).
- [ ] `bin/rubocop` vert (0 offenses).
- [ ] `bundle exec i18n-tasks missing && bundle exec i18n-tasks unused && bundle exec i18n-tasks check-normalized` vert.

## 2. Variables d'environnement à configurer en prod (phase preview)
Avant de déployer (ou juste après), configurer sur l'hébergeur :
- **`EDITORIAL_SITE_PUBLIC=false`** *(valeur par défaut en prod si non définie — laisse le site public intact pour tous les autres utilisateurs)*.
- **`EDITORIAL_PREVIEW_TOKEN=<un-token-aléatoire>`** *(ex. `openssl rand -hex 16`)* : permet de partager un lien de preview **en mode déconnecté** (`https://www.martigua.org/?editorial_preview=<TOKEN>`). Pour revenir à l'ancien site dans son navigateur : `https://www.martigua.org/?editorial_preview=off`.
- **`MAIN_CLUB_ID=1`** *(optionnel, défaut `1` = Martigua SLC — filtre `#agenda` uniquement sur Martigua)*.
- **`CLUB_CONTACT_EMAIL=martiguascl@gmail.com`** *(optionnel, défaut lu dans `content/site.md` ; envoyé via Scaleway Transactional Email déjà configuré)*.

## 3. Déploiement & initialisation BDD
1. Déployer la branche (les 4 migrations sont toutes additives et safe avec `strong_migrations` : `news_articles`, `club_events`, `club_announcements` + `users.last_announcement_seen_at`, `document_folders` + `club_documents`, `contact_messages`).
2. Exécuter les migrations :
   ```bash
   bin/rails db:migrate
   ```
3. *(Optionnel)* Peupler les 8 actualités initiales de Netlify :
   ```bash
   bin/rails editorial:seed_news
   ```

## 4. Ouvrir le test à Julien & l'équipe Com
- Te connecter en super admin (`joel1di1@gmail.com`) → menu **Éditorial** → onglet **Droits Com** (`/editorial/roles`) → sélectionner Julien et cliquer **Accorder les droits**.
  - Julien verra automatiquement la nouvelle vitrine, la Boutique, Documents, Annonces et l'espace Éditorial (sans aucun droit sur les sections/matchs/membres).
- Pour tester/montrer la vitrine **sans être connecté** : envoyer le lien `https://www.martigua.org/?editorial_preview=<TOKEN>`.

## 5. Avant d'ouvrir au grand public (`EDITORIAL_SITE_PUBLIC=true`)
À valider avec Julien dans `content/` (via PR ou agent sur issue GitHub) :
- [ ] `content/site.md` : vrai numéro de téléphone + valider la vidéo Hero (ou vider `hero_video` pour garder la bande jaune seule).
- [ ] `content/partenaires.md` : remplacer les 6 logos fictifs par les vrais partenaires (ou vider la liste).
- [ ] `content/tarifs.md` : renseigner `signup_url` (AssoConnect) si souhaité.
- [ ] `content/equipes.md` : ajouter les vraies photos d'équipes si disponibles.
- [ ] Tester l'envoi d'un message depuis `#contact` en prod (réception dans `/editorial/messages` + email Scaleway sur `martiguascl@gmail.com`).

## 6. Bascule en production (Jour J)
- Passer **`EDITORIAL_SITE_PUBLIC=true`** dans les variables d'environnement (aucun redéploiement de code nécessaire).
- Rollback immédiat si besoin : repasser `EDITORIAL_SITE_PUBLIC=false`.
- Rollback du Lot 4 uniquement (boîte de réception BDD des messages de contact) si besoin : `git revert 3bb0ecd2`.
