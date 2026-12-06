if (o07__Game.modSlot[3] == 2)
    damage = 10;
else
    damage = 100;

if (instance_exists(o07_Player))
{
    if (flipCheck)
        flip = o07_Player.flip;
    else
        flip = !o07_Player.flip;
}
else
{
    flip = !flipCheck;
}

if (active)
{
    if (sprite_index == spr && flip)
    {
        sprite_index = s07_eSpikesExit;
        active = false;
    }
}
else if (sprite_index == s07_eSpikesSafe && !flip)
{
    sprite_index = s07_eSpikesEnter;
    active = true;
}
