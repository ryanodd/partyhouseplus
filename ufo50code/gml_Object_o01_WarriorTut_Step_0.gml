if (state == 0)
{
    if (x >= (camera_get_view_x(view_get_camera(0)) + 96))
    {
        sprite_index = s01_WarriorStand;
        speed = 0;
        state++;
        miscCount = 60;
    }
}
else if (state == 1)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        scrSfx(sfx_slash03, 10);
        sprite_index = s01_WarriorAttack;
        instance_create(x + 15, y, o01_PlayerHit);
        sprite_index = s01_WarriorAttack;
        state++;
        miscCount = 60;
        o01_Game.substate = 1;
    }
}
else if (state == 2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        hspeed = 1;
        state++;
    }
}
else if (state == 3)
{
    if (x >= (camera_get_view_x(view_get_camera(0)) + 96 + 96))
    {
        scrSfx(sfx_warn01, 11);
        alarm[11] = 1;
        state++;
        o01_Game.substate = 2;
    }
}
else if (state == 4)
{
    if (x >= (camera_get_view_x(view_get_camera(0)) + 288))
    {
        scrSfx(sfx_elec02, 12);
        o01_Game.substate = 3;
        instance_create(floor((x - 8) / 8) * 8, floor((y - 8) / 16) * 16, o01_PlayerBlock);
        instance_destroy();
    }
}

if (speed > 0)
    sprite_index = s01_WarriorWalk;
