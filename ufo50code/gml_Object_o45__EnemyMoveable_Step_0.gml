if (invincibility > 0)
    invincibility -= 1;

if (blink > 0)
    blink -= 1;
else
    blinkToggle = true;

if (y > (o45__Game.areaY + o45__Game.areaHeight) && hp > 0)
{
    hp = 0;
    stunned = true;
    vspd = -4;
}

if (!stunned && !dead && x < (camera_get_view_x(view_get_camera(0)) - 64) && room == rm45_CyberOwls && instance_exists(o45__Game) && o45__Game.currLevel == 0)
    instance_destroy();
