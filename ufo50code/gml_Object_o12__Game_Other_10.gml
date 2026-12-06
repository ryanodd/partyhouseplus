if (keyboard_check_pressed(ord("0")))
{
    if (!instance_exists(o12__Debug))
        instance_create(0, 0, o12__Debug);
    else
        instance_destroy(o12__Debug);
}

if (keyboard_check_pressed(ord("1")))
{
    debugOn = !debugOn;
    
    if (debugOn)
    {
        with (o12_mapEnemy)
            instance_destroy();
        
        debugEnemiesOn = false;
    }
    else
    {
        debugEnemiesOn = true;
    }
}

if (keyboard_check_pressed(ord("2")))
    story = 22;

if (keyboard_check_pressed(ord("3")))
    scr12_TeethGet(1000, true);

if (keyboard_check_pressed(ord("4")))
{
    if (state == 1)
    {
        for (var _i = 0; _i < 8; _i++)
        {
            if (instance_exists(enemies[_i]))
                enemies[_i].hp = 1;
        }
    }
}

if (keyboard_check_pressed(ord("5")))
{
    for (i = 0; i < numPlayers; i++)
        party[i].xp = scr12_GetXpNext(party[i].level) - 1;
}

if (keyboard_check_pressed(ord("6")))
{
    for (i = 0; i < numPlayers; i++)
    {
        party[i].hp = party[i].hpMax;
        party[i].sp = party[i].spMax;
    }
}

if (keyboard_check_pressed(ord("7")))
{
}

if (keyboard_check_pressed(ord("8")))
{
}

if (keyboard_check_pressed(ord("9")))
{
    var _warpTo = AREA_CACTUS_INSIDE_ELIXIR;
    scr12_WarpSetDest(false, -1, area, _warpTo, 1328, 832, 384, 216, 1520, 944, false, false);
}
