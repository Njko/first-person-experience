# UZDoom Overpowered Pistol Mod

Un mod pour UZDoom/GZDoom qui transforme le pistolet de base en une arme complètement overpowered !

## Caractéristiques

Le pistolet modifié possède les capacités suivantes :

- **Munitions infinies** : Aucune consommation de munitions
- **Dégâts massifs** : 500+ dégâts par tir (au lieu de 5-15)
- **Tir multiple** : Tire 5 balles simultanément
- **Explosions** : Chaque tir génère une explosion au point d'impact
- **Pénétration** : Les projectiles traversent les ennemis
- **Tir automatique** : Maintenez le bouton pour tirer en rafale
- **Grande précision** : Dispersion minimale

## Installation

### Méthode 1 : Drag & Drop
1. Compressez le dossier `overpowered-pistol` en fichier ZIP
2. Renommez l'extension de `.zip` à `.pk3`
3. Glissez-déposez le fichier `.pk3` sur votre exécutable GZDoom/UZDoom

### Méthode 2 : Ligne de commande
```bash
gzdoom -file overpowered-pistol.pk3
```

### Méthode 3 : Dossier de développement
Placez le dossier `overpowered-pistol` dans votre installation GZDoom et chargez-le via le menu.

## Création du fichier PK3

Pour créer le fichier PK3 prêt à l'emploi :

```bash
cd overpowered-pistol
zip -r ../overpowered-pistol.pk3 *
```

## Compatibilité

- **GZDoom** 4.5.0 ou supérieur
- **UZDoom** (versions récentes)
- Compatible avec Doom, Doom II, Final Doom, et la plupart des WADs personnalisés

## Structure du mod

```
overpowered-pistol/
├── zscript.zs                    # Point d'entrée principal
├── MAPINFO                       # Configuration du mod
└── zscript/
    ├── eventhandler.zs          # Gestionnaire d'événements
    └── weapons/
        └── pistol.zs            # Définition du pistolet overpowered
```

## Développement

Le mod utilise ZScript, le langage de scripting natif de GZDoom. Les principales modifications sont :

- `OPPistol` : Classe qui remplace le pistolet standard
- `OPPistolExplosion` : Projectile explosif invisible pour les dégâts de zone
- `OPPistolHandler` : Gestionnaire d'événements pour bonus de munitions au démarrage

## Avertissement

⚠️ Ce mod rend le jeu EXTRÊMEMENT facile ! Recommandé uniquement pour :
- S'amuser et tout détruire
- Tester des maps difficiles
- Se défouler après une journée difficile

## License

Libre d'utilisation et de modification. Créé pour le fun !

## Crédits

Mod créé avec ZScript pour GZDoom/UZDoom.
