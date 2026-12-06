if (keyboard_check_pressed(ord("5")))
{
    var itemDebug = instance_create(oPlayer.x - 8, oPlayer.y - 8, o40_Item);
    itemDebug.conType = ITEM_CLIMB_CANDY;
}

if (keyboard_check_pressed(ord("6")))
    gameend = 1;

if (keyboard_check_pressed(ord("7")))
    points = 1000;

if (keyboard_check_pressed(ord("8")))
{
    for (var i = 0; i < 9; i++)
    {
        var itemDebug = instance_create(oPlayer.x - 8, oPlayer.y - 8, o40_Item);
        itemDebug.conType = i;
    }
}

if (keyboard_check_pressed(ord("9")))
{
    if (instance_exists(oPlayer))
    {
        if (oPlayer.state != 50)
        {
            oPlayer.state = 50;
        }
        else
        {
            oPlayer.state = 0;
            oPlayer.xx = oPlayer.x;
            oPlayer.yy = oPlayer.y;
        }
    }
}
