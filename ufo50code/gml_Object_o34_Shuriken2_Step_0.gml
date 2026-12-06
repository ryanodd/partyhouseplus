var enemy = instance_place(x, y, oEnemy);

if (enemy)
    scr34_eDamage(enemy, num);

var balloon = instance_place(x, y, o34_Balloon);

if (balloon)
{
    if (instance_number(o34_Balloon) <= 1)
        mute(sfx_special_loop00);
    
    scrSfx(sfx_special01, 80);
    balloon.pop = true;
    balloon.snum = num;
    instance_destroy();
    exit;
}

if (t++ >= 30)
{
    instance_destroy();
    exit;
}

if (x < (camera_get_view_x(view_get_camera(0)) + 4) || x > ((camera_get_view_x(view_get_camera(0)) + 384) - 4))
    instance_destroy();
