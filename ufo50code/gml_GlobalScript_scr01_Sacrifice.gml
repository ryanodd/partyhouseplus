function scr01_Sacrifice()
{
    var rx = round(x / 8) * 8;
    var ry = round(y / 8) * 8;
    
    if (type == TYPE_WARRIOR)
    {
        scrSfx(sfx_elec02, 71);
        instance_create(rx - 8, ry - 8, o01_PlayerBlock);
    }
    else if (type == TYPE_ARCHER)
    {
        scrSfx(sfx_glass00, 71);
        instance_create(rx, ry, o01__AmmoCrate);
    }
    else if (type == TYPE_SCOUT)
    {
        scrSfx(sfx_transition01, 71);
        var t1 = instance_create(56, 984, o01_Teleporter);
        var t2 = instance_create(rx, ry, o01_Teleporter);
        t1.xDest = t2.x;
        t1.yDest = t2.y;
        t2.xDest = t1.x;
        t2.yDest = t1.y;
    }
    else if (type == TYPE_ENGINEER)
    {
        scrSfx(sfx_grind00, 71);
        instance_create(round((x - 8) / 16) * 16, floor((y + 8) / 16) * 16, o01_PipeVert);
    }
    else if (type == TYPE_KAMIKAZE)
    {
        scrSfx(sfx_explosion02, 75);
        instance_create(x, y, oFX_ExplosionBig);
        instance_create(x, y, o01_zKamikazeBlast);
    }
}
