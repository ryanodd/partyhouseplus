event_inherited();
depth = 200;
image_speed = 0.1;

if (room == rm10_SubHunt3)
{
    hpMax = 55;
    damage = 1000;
    sprite_index = s10_JellyRed;
}
else
{
    hpMax = 15;
}

hp = hpMax;
state = -1;
speed = 0;
miscCount = 0;
type = 1;
moveCountMax = 40;
moveCount = moveCountMax;
shotCountMax = 60;
shotCount = shotCountMax;
createBubbles = true;
