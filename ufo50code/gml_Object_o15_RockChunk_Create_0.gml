event_inherited();

if (o15_Game.level == 2)
    sprite_index = s15_GreenChunk;
else if (o15_Game.level == 3)
    sprite_index = s15_PurpChunk;
else if (o15_Game.level == 4)
    sprite_index = s15_MetalChunk;

hspeed = rand(0, 4) - rand(0, 4);
hspeed *= 0.5;
vspeed = rand(0, 4) * -1;
