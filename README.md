# baracca-charte

Charte graphique **commune et unique** à tous les sites baracca.fr
(configurateur, invest, blog, dev, cadastre, com, gestion).

## Contenu

```
├── charte.css     # variables (:root), base, header/nav, boutons, formulaires,
│                  # footer, pied de page fixe « révélé » — source : configurateur
├── charte.js      # comportements graphiques communs : menu mobile + pied de page fixe
├── images/        # favicon, logos (bandeau, seul, vert, texte), implantation, système constructif
├── sync.sh        # copie la charte vers tous les dépôts locaux des sites
└── README.md
```

## Règle d'or

**Toute modification graphique se fait ici**, puis on lance `./sync.sh`.
Les CSS/JS *spécifiques* de chaque site (`style.css`, `blog.css`, `cadastre.css`,
`admin.css`, `progression.css`, `script.js`…) ne sont jamais touchés par la synchro :
la charte est déposée **à côté** (`charte.css`, `charte.js`) et chaque site la charge
**avant** ses fichiers propres, donc le spécifique l'emporte en cas de conflit.

## Utilisation

```bash
# 1. Modifier charte.css / charte.js / une image ici
# 2. Synchroniser vers tous les sites (dossier DEVELOPPEMENT) :
./sync.sh            # les fichiers écrasés sont sauvegardés en *.bak (une fois)
./sync.sh --dry-run  # voir ce qui serait copié
# 3. Dans chaque site : commit + push, puis déployer (FTP) les fichiers modifiés
```

## Où la charte est déposée dans chaque site

| Sites | CSS | JS | Images |
|---|---|---|---|
| blog, cadastre, configurateur, dev, invest | `assets/css/charte.css` | `assets/js/charte.js` | `assets/images/*.png` |
| com, gestion | `public/charte.css` (remplace l'ancienne charte allégée) | `assets/js/charte.js` | `public/*.png` |

Dans le `<head>` de chaque page : `<link charte.css>` **avant** `style.css`/spécifique,
et `<script charte.js>` **avant** `script.js`.

## includes/head + footer

Les `includes/head.php` / `footer.php` de chaque site restent **propres à chaque site**
(menus différents à terme) : seule la partie graphique (liens charte.css/charte.js,
logo, favicon) est commune.
