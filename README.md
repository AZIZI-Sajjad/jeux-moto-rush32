# RUSH 32

Jeu de moto arcade 3D jouable dans le navigateur ou en application Windows (`.exe`).
Tout le jeu tient dans un seul fichier, [`index.html`](index.html) (HTML, CSS et JavaScript), construit avec [Three.js](https://threejs.org) 0.160 sans aucun autre asset externe : modèles en primitives, textures générées au chargement, sons synthétisés avec Web Audio, plus une boucle moteur enregistrée embarquée dans le fichier.

## Modes de jeu

| Mode | Principe |
|---|---|
| **ENDLESS** | Rouler le plus loin possible dans le trafic. Le score augmente avec la distance, la vitesse et les combos (frôlements, contresens, wheelies, sauts, destructions). 3 vies. |
| **RACE** | Course de 6 km contre 7 motards IA au milieu du trafic : départ arrêté avec décompte, position en direct, meilleur temps sauvegardé. |
| LIVRAISON | Prévu |
| POURSUITE | Prévu |

## Fonctionnalités

- Physique arcade sans moteur externe : la direction commande l'angle d'inclinaison, et c'est l'angle qui fait tourner. Suspensions, wheelie, tremplins avec contrôle latéral en l'air, nitro et turbo.
- Moto sportive et pilote articulé : déhanché dans les virages, position couchée à haute vitesse, gestes (regard, poing levé, pieds au sol à l'arrêt).
- Route procédurale infinie générée par tronçons, à mémoire constante. Quatre biomes qui alternent tous les 3 km : centre-ville, autoroute, zone industrielle, tunnel.
- Trafic IA : berlines, citadines, SUV, sportives, camions, bus et motos, avec clignotants et changements de voie.
- Bonus sur la route (vie, turbo, armes). Roquettes à tête chercheuse et mines utilisables contre le trafic et les concurrents.
- Deux ambiances (jour réaliste, nuit néon) et deux qualités. En qualité HAUTE : ombres temps réel, matériaux PBR avec reflets du ciel, bloom, anticrénelage.
- Caméras : 3e personne réglable (distance, hauteur, champ de vision), vues prédéfinies et caméra casque.
- Clavier AZERTY et QWERTY, manette (Gamepad API), boutons tactiles à l'écran dont la transparence est réglable.

## Jouer

### Dans le navigateur

Le jeu charge Three.js depuis le CDN jsDelivr, une connexion internet est donc nécessaire.

```bash
python3 -m http.server 8000
# puis ouvrir http://localhost:8000
```

Un double-clic sur `index.html` fonctionne aussi dans la plupart des navigateurs.

### Application Windows (.exe)

Téléchargez `RUSH32.exe` depuis les **Releases**, ou construisez-le vous-même (voir plus bas). L'exe est autonome et fonctionne hors ligne. Il nécessite le runtime Microsoft WebView2, déjà présent sur Windows 10 et 11.

## Commandes

| Action | Clavier | Manette |
|---|---|---|
| Accélérer / freiner | Z (W) ou ↑ / S ou ↓ | RT / LT |
| Pencher à gauche / à droite | Q (A) ou ← / D ou → | Stick gauche |
| Nitro | Shift | A |
| Wheelie (maintenu) | Espace | X |
| Turbo | T | LB |
| Roquette / mine | F / G | RB / croix ↓ |
| Vues prédéfinies / caméra casque | V / C | croix ↑ / Y |
| Replacer sur la route | R | B |
| Son, plein écran, pause | M, F11, Échap | Start |

## Construire l'exe

Prérequis : Node.js 18 ou plus, `curl`, et Python 3 avec Pillow (uniquement pour régénérer l'icône).

```bash
bash desktop/build.sh
# → desktop/dist/RUSH32/RUSH32-win_x64.exe (et les versions Linux et macOS)
```

Le script copie `index.html`, remplace l'URL de Three.js sur le CDN par une copie locale, puis empaquette le tout avec [Neutralinojs](https://neutralino.js.org).

## Intégration continue

- **GitHub** : `.github/workflows/pages.yml` publie le jeu sur GitHub Pages à chaque push sur `main`. `.github/workflows/release.yml` construit l'exe et l'attache à une Release à chaque tag `v*`.
- **GitLab** : `.gitlab-ci.yml` publie le jeu sur GitLab Pages depuis la branche par défaut et construit l'exe en artefact sur les tags.

## Réglages

Toutes les valeurs d'équilibrage sont regroupées dans l'objet `CONFIG`, en haut du script de `index.html` : vitesses, accélération, direction, densité du trafic, score, caméra, turbo, armes, course.

## Crédits

- Rendu 3D : [Three.js](https://threejs.org) (licence MIT)
- Application de bureau : [Neutralinojs](https://neutralino.js.org) (licence MIT)
- Son moteur : boucle extraite d'un enregistrement de Kawasaki Z750 fourni par l'auteur
