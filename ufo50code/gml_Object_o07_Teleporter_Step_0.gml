var player = instance_place(x, y + yCheck, o07_Player);

if (instance_exists(player))
{
    if (player.on_ground)
        active = true;
    else
        active = false;
}
else
{
    active = false;
}
