depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;

if (state != -99 && hp <= 0)
{
    var obj = instance_create(x, y, o45_ExplosionGen);
    obj.owner = id;
    obj.sfxTrig = true;
    alarm[10] = 120;
    invincible = 9999;
    blinkCount = 9999;
    state = -99;
    exit;
}
