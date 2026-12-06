event_inherited();
image_speed = 0;

if (instance_exists(o33_Game))
{
    if (o33_Game.inCastle == 1 && o33_Game.lvlMapCamp[1] == false)
        image_index = 1;
    else if (o33_Game.inCastle == 2 && o33_Game.lvlMapCamp[2] == false)
        image_index = 1;
    else
        image_index = 0;
}
