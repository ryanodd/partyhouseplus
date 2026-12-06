if (o15_Game.state == 0)
{
    x = camera_get_view_x(view_get_camera(0)) + 32;
    y = (camera_get_view_y(view_get_camera(0)) + 216) - 32;
    sndTrig = false;
}

var coin = instance_place(x, y, o15__Coin);

if (coin)
{
    with (coin)
        instance_destroy();
}
