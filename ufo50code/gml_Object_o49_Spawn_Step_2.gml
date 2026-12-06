if (!verify(o49_Game))
    exit;

if (o49_Game.TILE_DIM == 16)
    sprite_index = s49_Spawn_16;
else
    sprite_index = s49_Spawn;

if (global.cheatID == 3)
    sprite_index = s49_WallOld;
