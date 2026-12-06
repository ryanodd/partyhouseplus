if (global.textboxExists || invincibility < 0)
{
    alarm[1] = 1;
    exit;
}

if (scrOnScreenEx(0))
{
    scrSfx(sfx_shot11, 30, false, false);
    var obj = instance_create(x, y, o10__EnemyShot);
    obj.direction = shotAngle;
    obj.speed = 0.5;
}

shotAngle += 30;

if (shotAngle > 150)
    alarm[2] = 30;
else
    alarm[1] = 10;
