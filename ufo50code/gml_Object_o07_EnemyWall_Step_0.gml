if (!verify(o07__Game))
    exit;

if (o07__Game.state != 0)
    exit;

if (room == rm07_GravGuns)
    inArea = o07__Game.currArea == ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, y div o07__Game.screenHeight);
else
    inArea = o07__Game.currArea == ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, y div o07__Game.screenHeightEx);

if (!inArea)
{
    instance_deactivate_object(id);
    exit;
}

var _clearMe = false;

with (o07_ClearRoomBlocks)
{
    if (place_meeting(x, y, o07_Player))
    {
        other.active = false;
        _clearMe = true;
    }
}

if (_clearMe)
{
    doSmoke = false;
    event_perform(ev_alarm, 0);
    exit;
}
else
{
    visible = true;
}

if ((o07__Game.enemyWallCheckCount % 20) == 14)
    active = false;

if ((o07__Game.enemyWallCheckCount % 20) == 15 && alarm[0] == -1)
{
    if (place_meeting(x - 1, y, o07__Enemy) || place_meeting(x + 1, y, o07__Enemy) || place_meeting(x, y - 1, o07__Enemy) || place_meeting(x, y + 1, o07__Enemy) || place_meeting(x - 1, y, o07__EnemyMoveable) || place_meeting(x + 1, y, o07__EnemyMoveable) || place_meeting(x, y - 1, o07__EnemyMoveable) || place_meeting(x, y + 1, o07__EnemyMoveable))
    {
        active = true;
        event_user(0);
    }
}

if ((o07__Game.enemyWallCheckCount % 20) == 16 && alarm[0] == -1)
{
    if (active == false)
        alarm[0] = 10 + scrIRandom(10);
}
