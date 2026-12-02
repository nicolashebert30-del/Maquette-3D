# Maquette 3D — maison lot 21, Uzès

Maquette 3D de la maison et du terrain (extérieur, rez-de-chaussée, étage), avec objets nommés pour Home Assistant (carte `floor3d-card`).

## Contenu
- `ha/maison_uzes_v3_ha.glb` : modèle pour Home Assistant (groupes `toit`, `enveloppe`, `interieur_rdc`, `etage`, `terrain_exterieur` + objets `volet_*`, `interrupteur_*`, `*_porte`, pièces).
- `ha/carte_floor3d.yaml` : configuration de la carte.
- `ha/bascules_configuration.yaml` : les 4 bascules `input_boolean` des vues.
- `ha/mise_a_jour_ha.sh` : récupère ce dépôt et copie le `.glb` dans `/config/www/maison/`.
- `web/` : page web (`maquette3d.html`), `.obj` / `.mtl` / `.glb` complets.
- `outils/` : scripts Node qui génèrent les `.obj` et `.glb` à partir de la page web.

## Mise à jour sur Home Assistant
    sh /config/maquette-3d/ha/mise_a_jour_ha.sh
(la première fois, le script clone le dépôt dans `/config/maquette-3d`)
