# Diablo III Warcraft

**Diablo III Warcraft Beta v1.19b** by **CloudWolf Studios**: an action RPG
for up to 6 players, a Diablo 3 style dungeon. The authors published the map
unprotected; the original:
[Hive Workshop](https://www.hiveworkshop.com/threads/diablo-iii-warcraft-beta-v1-19b.112705/).

Here it is a [WarRaft](https://github.com/WarRaft) project: the map as files
(`root/`, every file of the archive), built by the VS Code extension
(`wc3.bni`: Warcraft III 1.26a, the build in `build/map.w3x`).

`triggers/` is the map's triggers as JASS, a file each (the extension's
Extract Triggers, from the `war3map.wtg` and `war3map.wct` the authors
left; `_triggers.j` World Editor's part, `_custom.j` the map's custom
script); the build makes `war3map.j` of them and the map's files (World
Editor's script, compared against ours with the same state of the map,
was taken out after); `war3map.shd` and `war3map.imp` aren't kept (the game reads neither: the imports list is World Editor's).
