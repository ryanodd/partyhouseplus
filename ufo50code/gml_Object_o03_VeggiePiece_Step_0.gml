speed = min(speed, maxspeed);

if (place_meeting(x, y, oBlockPar))
{
    with (o03_Mas)
        scrSfx(soundVeggieShot, 60);
    
    var bulsp;
    
    if (sprite_index == s03_VegOnion)
        bulsp = 1;
    else
        bulsp = 2;
    
    var bDir = 90;
    var _x = x + lengthdir_x(4, bDir);
    var _y = y + lengthdir_y(4, bDir);
    var bullet = instance_create(_x, _y, o03_eBullet6);
    bullet.direction = bDir;
    bullet.speed = bulsp;
    bullet.gravity = 0.02;
    instance_destroy();
}
