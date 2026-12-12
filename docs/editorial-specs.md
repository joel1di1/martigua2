# Spécifications — Contenu éditorial, Boutique, Documents, Événements & Espace Com

Référence prototype : [martigua.netlify.app](https://martigua.netlify.app/) (export HTML de Julien).

---

## 1. Principes d'architecture

- **Mono-club en pratique** : Martigua2 ne gère qu'un seul club (Martigua SCL). La table `clubs` reste utilisée pour les équipes adverses, mais les nouveaux modèles éditoriaux/documentaires ne s'y couplent pas (pas de `club_id`, pas de lien vers `/clubs`).
- **Deux univers qui ne se marchent pas sur les pieds** :
  - **Univers Vitrine publique** (`/`, `/actualites`, `/boutique`, `/contact`) : layout dédié `app/views/layouts/public.html.slim` (charte noir `#0D0D0D` / jaune `#F5C800` / sections claires, sans CSS legacy).
  - **Univers App connectée** (sections, matchs, entraînements, documents, annonces, admin `/editorial/...`) : **cohabitation des deux designs existants** (`application.html.slim` classique et `app_shell.html.slim` via `NewDesign`). Les nouvelles pages connectées fonctionnent dans les deux layouts sans imposer de migrer le reste de l'app.
- **Approche hybride pour le contenu** :
  - **Contenu statique en Markdown (avec frontmatter YAML)** dans `content/` + médias dans `app/assets/images/editorial/`, splitté en petits fichiers par rubrique. Éditable par PR ou via un agent autonome sur issue GitHub.
  - **Contenu dynamique en BDD Rails** (PostgreSQL + ActiveStorage S3) : **Prochains matchs** (déjà dans Martigua2), **Événements du club**, **Actualités**, **Annonces aux membres**, **Documents du club**, puis **Messages de contact** en Lot 4.
- **Racine `/`** : affiche toujours la vitrine publique du Martigua SCL, même pour un membre connecté (bouton `Mon espace` → sa première section).
- **Design & UX** : on respecte l'intention, les fonctionnalités et la charte noir/jaune du prototype de Julien, mais on reste libre d'améliorer l'ergonomie et le design (notamment sur l'admin des documents).
- **Reprise du contenu v1** : textes, équipes, bureau, tarifs, produits boutique, partenaires et actualités de `martigua.netlify.app` sont repris pour peupler la v1.

---

## 2. Rôles & permissions (sécurité `club_admin_roles`)

### Point d'attention découvert dans le code existant
Dans `app/models/user.rb:108-112` :
```ruby
def admin_of?(club)
  return false if club.nil?

  club_admin_roles.exists?(club:) # ⚠️ ne filtre PAS sur name !
end
```
Et `Club#admins` (`app/models/club.rb:9`) ne filtre pas non plus sur `name`.  
Aujourd'hui, toute ligne dans `club_admin_roles` — quel que soit son `name` — donne automatiquement tous les droits d'admin club + coach sur toutes les sections (`SectionsController`, `CoachAuthorization`, `ApplicationController#verify_user_member_of_section`, etc.).

### Solution retenue (réutilisation sécurisée de `club_admin_roles`)
1. **Corriger `User#admin_of?(club)`** pour filtrer strictement sur `name: ClubAdminRole::ADMIN` (et scoper `Club#admins` sur `name: ClubAdminRole::ADMIN`), avec tests dédiés garantissant qu'un rôle `communication` retourne `false` à `admin_of?(club)`.
2. **Ajouter `ClubAdminRole::COMMUNICATION = 'communication'`**.
3. **Ajouter `User#editorial_manager?`** : vrai uniquement si `super_admin? || club_admin_roles.exists?(name: [ClubAdminRole::ADMIN, ClubAdminRole::COMMUNICATION])`.
4. **Résultat** :
   - Zéro migration supplémentaire, nettoyage RGPD déjà géré dans `User#anonymize!`.
   - Un utilisateur avec le rôle `communication` accède **uniquement** à `/editorial/...` et à l'administration des documents — **aucun** droit sur les sections, les membres, les matchs, les clubs ou `/jobs`.

---

## 3. Découpage en 4 lots indépendants

### Lot 1 — Vitrine publique, Boutique & Contact (Scaleway)

**Contenu statique en Markdown (`content/`)**
Chaque rubrique a son petit fichier `.md` (avec frontmatter YAML pour les champs structurés + corps Markdown pour les textes) :
- `content/site.md` : hero (badge, vidéo, texte d'accroche), 4 chiffres clés, coordonnées, réseaux sociaux, objets du formulaire de contact.
- `content/histoire.md` : chapô + frise chronologique (`1978` → `2026`).
- `content/equipes/*.md` (ou `content/equipes.md`) : les équipes vitrine (photo/emoji, nom, niveau, badge, lieu/horaires, lien FFHB).
- `content/bureau.md` : membres du bureau (rôle, nom, bio, photo/initiales, email/tél).
- `content/tarifs.md` : formules d'adhésion, avantages, lien externe d'inscription.
- `content/partenaires.md` : logos partenaires et URLs.
- `content/boutique/*.md` : 1 fichier par article (slug, nom, prix, couleurs, tailles, photos, lien de paiement externe, description Markdown).
- Médias versionnés dans `app/assets/images/editorial/`.

**Page d'accueil (`/`, `VisitorsController#index`)**
1. **Navbar fixe + menu mobile** (Stimulus) : logo, ancres (`Actualités`, `Équipes`, `Agenda`, `Bureau`, `Adhésion`, `Contact`), `Boutique`, `Connexion` ou `Mon espace` si connecté.
2. **Hero** : badge, titre `MARTIGUA HANDBALL`, sous-titre, texte d'accroche, 2 CTA (`Rejoindre le club` → `#adhesion`, `Voir l'agenda` → `#agenda`), bande jaune diagonale avec vidéo MP4 optionnelle en boucle.
3. **Bandeau chiffres clés** : 4 stats (`content/site.md`).
4. **Actualités** (`#actualites`) : 4 dernières actualités (sans likes).
5. **Nos équipes** (`#equipes`) : grille depuis `content/equipes/`.
6. **Agenda : Prochains matchs & événements** (`#agenda`) :
   - **Matchs depuis la BDD Martigua2** : `Match` impliquant une `Team` rattachée à au moins une `Section` (`team_sections`, ce qui exclut automatiquement les équipes adverses), date `>= aujourd'hui`.
   - **Événements du club** (`ClubEvent`, ajouté au Lot 2) : soirées, journées du club, forum des assos, tournois, AG… fusionnés dans le même fil chronologique avec badge distinctif (`Match` vs `Événement`).
   - Tri chronologique, limite ~8 items, fallback propre si vide.
7. **Notre histoire** (`#histoire`) : section jaune, frise (`content/histoire.md`) + logo.
8. **Le bureau** (`#bureau`) : grille dirigeants (`content/bureau.md`).
9. **Tarifs d'adhésion** (`#adhesion`) : cartes formules (`content/tarifs.md`), bouton `S'inscrire` → lien externe (AssoConnect / `futur.martigua.org`) si renseigné, sinon `#contact`.
10. **Contact** (`#contact`) :
    - Formulaire `POST /contact` : prénom, nom, email, objet, message.
    - Envoi d'email via `ContactMailer` (Scaleway Transactional Email déjà configuré en prod), `reply_to` sur l'email du visiteur.
    - Anti-spam : champ honeypot + rate-limiting `rack-attack`.
    - Coordonnées + réseaux sociaux (masqués si URL vide).
11. **Partenaires** (`#partenaires`) : grille de logos (`content/partenaires.md`) + bouton `Devenir partenaire` → scrolle vers `#contact` et présélectionne `Partenariat`.
12. **Footer** : marque, liens navigation, lien `/confidentialite`, copyright.

**Boutique (`/boutique` et `/boutique/:slug`)**
- Liste des produits disponibles (`content/boutique/*.md`).
- Fiche détail `/boutique/:slug` : galerie + lightbox Stimulus (`←` / `→` / `Échap`), couleurs, tailles, bouton `Acheter` → lien externe (`target="_blank" rel="noopener"`), ou `Bientôt disponible` si pas de lien.

---

### Lot 2 — Espace Com / Événements (Actualités, Événements & Annonces)

Accessible dans les **deux** designs connectés (`application.html.slim` et `app_shell.html.slim` via `offers_new_design`) avec entrée dans les deux menus de navigation.

**Actualités en BDD (`NewsArticle`)**
- Champs : `author_id`, `title`, `body` (Markdown ou texte simple), `category` (`Club`, `Match`, `Résultat`, `Boutique`, `Événement`…), `published_at`, `emoji` (fallback sans photo), `photo` (`has_one_attached`, variant via `ruby-vips`).
- Routes publiques :
  - `GET /actualites` : liste complète filtrable par catégorie + pagination (`kaminari`).
  - `GET /actualites/:id` : page détail partageable.
  - `#actualites` sur `/` affiche les 4 dernières publiées.
- CRUD dans `/editorial/actualites` (réservé à `editorial_manager?`).
- Seed initial avec les 8 actualités de `martigua.netlify.app`.

**Événements du club (`ClubEvent`)**
- Champs : `author_id`, `title`, `description`, `category` (`Soirée`, `Journée du club`, `Forum des assos`, `Tournoi`, `AG`, `Autre`), `starts_at`, `ends_at` (optionnel), `location`.
- Fusionnés automatiquement dans la section `#agenda` de `/` avec les prochains `Match` de Martigua2 (et affichables dans l'espace membre).
- CRUD dans `/editorial/events` (réservé à `editorial_manager?`).

**Annonces aux membres (`ClubAnnouncement`)**
- Champs : `author_id`, `title`, `body`, timestamps.
- Colonne `users.last_announcement_seen_at` (`datetime`).
- **Bannière jaune** dans l'espace connecté (`application` ET `app_shell`) si une annonce plus récente que `last_announcement_seen_at` existe, avec bouton `✓ J'ai vu` (`POST /announcements/dismiss`) qui marque comme lu et redirige vers `/announcements`.
- Page membre `GET /announcements` : historique des annonces.
- CRUD dans `/editorial/announcements` (réservé à `editorial_manager?`).

---

### Lot 3 — Documents du club (URLs partageables & UX soignée)

Cohabite dans les deux designs (`application` et `app_shell` via `offers_new_design`).

**Modèles**
- `DocumentFolder` : `name`, `private` (`boolean`, défaut `false`).
- `ClubDocument` : `document_folder_id` (nullable = racine), `uploaded_by_id`, `title`, `file` (`has_one_attached` sur S3, max 10 Mo).

**URLs partageables (`/documents/:id`)**
- URL stable et permanente `/documents/:id` (jamais l'URL S3 temporaire qui expire).
- Connecté + autorisé → ouverture/redirection immédiate vers le fichier (inline pour PDF/images, ou téléchargement).
- Non connecté → redirection vers `/users/sign_in` (Devise stocke la destination) puis retour automatique sur `/documents/:id` après connexion.
- Dossier privé + utilisateur non autorisé → `403` / message clair (vérifié côté serveur).

**UX améliorée**
- Fil d'Ariane (`Racine > Dossier`), recherche instantanée, badges `Public` / `Privé` lisibles.
- Bouton **"Copier le lien"** en un clic sur chaque document (copie `/documents/:id` avec confirmation visuelle).
- Admin (`editorial_manager?`) : drag & drop d'upload, formulaires propres (sans `prompt()`/`confirm()` navigateur) pour créer/renommer un dossier, basculer public/privé, déplacer ou supprimer un document.

---

### Lot 4 — Boîte de réception des messages de contact (BDD + notif Scaleway)

*À implémenter dans un second temps, en évolution directe du formulaire du Lot 1.*

- Modèle `ContactMessage` : `first_name`, `last_name`, `email`, `subject`, `body`, `handled_at`, `handled_by_id`.
- `POST /contact` persiste le `ContactMessage` en BDD **et** envoie la notification email via Scaleway (`ContactMailer`).
- Écran `/editorial/contact_messages` (réservé à `editorial_manager?`) :
  - Filtres par objet et statut (`À traiter` / `Traités`).
  - Action `✓ Marquer traité` (`handled_by` + `handled_at`), suppression, export CSV (`;`, UTF-8 BOM).
  - Badge compteur des messages non traités dans la navigation.

---

## 4. Workflow d'édition du contenu statique (Git + Agents autonomes)

1. Un membre du bureau ouvre une issue GitHub décrivant le changement (ex. *"Passer le tarif Seniors à 280€"*, *"Ajouter le T-shirt 2027 à la boutique"*).
2. Un agent autonome édite le fichier `.md` concerné dans `content/` (et ajoute l'image dans `app/assets/images/editorial/`), exécute `bin/rspec` et `bin/rubocop`, et ouvre une PR.
3. Validation en un clic et déploiement.

---

## 5. Hors périmètre

- Likes sur les actualités.
- Duplication de l'espace "Ma fiche" / "Membres" du proto Netlify.
- Backoffice web pour les rubriques statiques (gérées en Markdown dans `content/`).
- Import texte en masse des matchs (remplacé par la synchro FFHB de Martigua2).
