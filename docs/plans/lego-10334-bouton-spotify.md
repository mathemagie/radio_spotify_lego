# LEGO Retro Radio 10334 — changer de station Spotify avec le bouton

**Objectif** — Tourner le bouton droit de la radio pour changer de playlist Spotify, tout en conservant la façade, l’aiguille rouge et les engrenages LEGO.

**Premier prototype recommandé** — Remplacer la brique sonore par un support LEGO équipé d’un bouton-poussoir de 6 mm. Chaque pression fait avancer d’une station, quel que soit le sens de rotation. Si tourner à gauche doit revenir à la station précédente, choisir plutôt un encodeur rotatif.

## Comprendre le mécanisme avant de démonter

La [vue 3D de New Elementary](https://www.newelementary.com/2024/05/lego-icons-review-10334-retro-radio.html) montre les pièces Technic sans la carrosserie. La [vidéo du mécanisme](https://www.youtube.com/watch?v=zYEdmMuxUbI) permet de suivre le mouvement. Aucun fichier BrickLink Studio `.io` téléchargeable du montage complet n’a été identifié.

1. Le **bouton droit** entraîne une vis sans fin qui déplace l’aiguille rouge sur le cadran.
2. Le **bouton gauche** engage ou désengage la partie sonore de la transmission.
3. Quand elle est engagée, les engrenages actionnent un poussoir qui appuie périodiquement sur la brique sonore.

C’est à ce dernier point qu’on peut récupérer le mouvement. Le bouton gauche conserverait son rôle mécanique. Le mettre sur arrêt empêcherait les nouvelles impulsions, sans pour autant mettre Spotify en pause.

## Deux options de montage

| Critère | Bouton-poussoir de 6 mm | Encodeur rotatif KY-040 |
|---|---|---|
| Emplacement | À la place de la brique sonore | Sur un axe entraîné par le bouton droit |
| Modification LEGO | Construire un support à la bonne hauteur | Concevoir une fixation et un raccord d’axe |
| Rotation à droite | Station suivante | Station suivante |
| Rotation à gauche | Station suivante aussi | Station précédente |
| Aiguille rouge | Mécanisme d’origine conservé | Vérifier le dégagement et la liberté de rotation |

Les deux options permettent de parcourir une liste. Pour qu’une graduation du cadran corresponde toujours à la même station, il faudrait aussi déterminer la position de l’aiguille, par exemple avec un repère de départ et un étalonnage.

## Construire le premier prototype

[Sean McManus a réalisé ce montage sur le même set](https://www.sean.co.uk/raspberry_pi/lego_retro_radio.shtm) pour piloter sa musique avec un Raspberry Pi. Son montage sert de référence mécanique. L’intégration Spotify reste à développer sur notre Pi.

| Vue | Ce qu’il faut observer |
|---|---|
| [Support assemblé](https://www.sean.co.uk/raspberry_pi/gfx/lego_radio/IMG_0564.jpg) | Hauteur et centrage du bouton |
| [Vue éclatée](https://www.sean.co.uk/raspberry_pi/gfx/lego_radio/IMG_0570.jpg) | Plaque à tenon central, briques à tenons latéraux et pastille lisse |
| [Intérieur de la radio](https://www.sean.co.uk/raspberry_pi/gfx/lego_radio/IMG_1218.JPG) | Chemin des fils et espace disponible |
| [Notice officielle LEGO 10334](https://www.lego.com/en-us/service/building-instructions/10334) | Démontage et remontage du mécanisme d’origine |

**Matériel** — Un bouton-poussoir momentané normalement ouvert de 6 mm, deux fils pour le Raspberry Pi et quelques pièces LEGO pour le support. Prévoir une plaque 2 × 4 pour rigidifier l’ensemble, absente de la vue éclatée de référence.

1. Photographier le montage d’origine. Tourner doucement le bouton droit et repérer le point où le mécanisme appuie sur la brique sonore.
2. Retirer la brique sonore et la conserver. Monter le poussoir sur un support amovible, face à la pièce mobile.
3. Tester à la main avant de fixer le poussoir. Il doit s’enfoncer puis revenir librement. Si la molette force ou si le support se soulève, ajuster la hauteur sans forcer.
4. Éteindre et débrancher le Pi avant le câblage. Relier le contact à une entrée GPIO libre et à la masse (GND). Activer la résistance de rappel interne pour que l’entrée reste stable au repos. La broche reste à choisir selon le câblage réel.
5. Faire passer les fils à l’écart des engrenages. Tester d’abord avec le Pi à l’extérieur. L’espace nécessaire au Raspberry Pi 3 Model B et à ses câbles reste à vérifier.

## Du bouton à Spotify

Aujourd’hui, [`./radio.sh`](../../radio.sh) ouvre le [lecteur Python](../../src/lego_radio.py) sur le Pi avec l’iPhone comme sortie préférée. La touche `d` permet de choisir **LEGO Radio Soloist** pour faire jouer la musique par le Pi. Le changement de station par GPIO reste à implémenter.

Pour le premier essai, préparer trois playlists existantes, par exemple **Jazz → Rock → Disco → Jazz**. Le programme devra détecter une pression, filtrer les rebonds électriques et attendre le relâchement avant d’accepter la suivante. Chaque pression valide lancera la playlist suivante sur la sortie choisie.

### Vérifications avant de refermer la radio

- [ ] L’aiguille parcourt le cadran sans résistance supplémentaire.
- [ ] Dix pressions mécaniques produisent exactement dix événements dans le terminal.
- [ ] Une pression maintenue ne fait pas défiler les stations.
- [ ] Le bouton gauche désengagé empêche les changements de station.
- [ ] Après la dernière playlist, une pression relance la première.
- [ ] Si l’iPhone est indisponible, le lecteur signale le problème sans basculer automatiquement sur l’enceinte.
