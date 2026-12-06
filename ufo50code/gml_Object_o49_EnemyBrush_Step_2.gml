event_inherited();

if (!verify(o49_Game))
    exit;

if (o49_Game.TILE_DIM == 16)
    sprite_index = s49_EnemyBrush_16;
else
    sprite_index = s49_EnemyBrush;

if (willFollow)
    sprite_index = s49_EnemyTruck;
