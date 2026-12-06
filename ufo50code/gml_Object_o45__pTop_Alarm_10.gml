if (sprite_index == s45_pTopR && !faceLeft)
{
    sprite_index = s45_pTopU;
}
else if (sprite_index == s45_pTopU)
{
    sprite_index = s45_pTopR;
    faceLeft = true;
}
else if (sprite_index == s45_pTopR && faceLeft)
{
    sprite_index = s45_pTopD;
}
else
{
    sprite_index = s45_pTopR;
    faceLeft = false;
}

if (o45__Game.hp <= 0)
    alarm[10] = 10;
