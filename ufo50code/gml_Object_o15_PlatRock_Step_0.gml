event_inherited();

if (stepped)
{
    if (o15_Game.level == 2)
        sprite_index = s15_GreenRockBreak;
    else if (o15_Game.level == 3)
        sprite_index = s15_PurpRockBreak;
    else if (o15_Game.level == 4)
        sprite_index = s15_MetalRockBreak;
    else
        sprite_index = s15_PlatRockBreak;
}
