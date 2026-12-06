if (!scrOnScreenEx(32))
{
    hspd = 0;
    vspd = 0;
    exit;
}

event_inherited();

if (stunned)
{
    hspd = 0;
    vspd = 0;
    
    if (hp <= 0)
    {
        instance_create(x, y, oFX_ExplosionBig);
        instance_destroy();
    }
    
    exit;
}

shooting_time--;

if (shooting_time < 0)
{
    if (shooting_time == -1)
    {
        if (abs(o45__pAsimov.x - x) < abs(o45__pAsimov.y - y))
            shooting_dir = 1;
        else
            shooting_dir = 0;
    }
    
    if (shooting_time > -50 && (abs(shooting_time) % 15) == 0)
    {
        scrCreateBullet(o45_eBullet, x + lengthdir_x(12, shooting_dir * 90), y + lengthdir_y(12, shooting_dir * 90), shooting_dir * 90, -1, -1, 3);
        scrCreateBullet(o45_eBullet, x - lengthdir_x(12, shooting_dir * 90), y - lengthdir_y(12, shooting_dir * 90), (shooting_dir * 90) + 180, -1, -1, 3);
    }
    
    hspd = 0;
    vspd = 0;
    
    if (shooting_time <= -100)
        shooting_time = 180;
}
else
{
    hspd = lengthdir_x(1, moveDir);
    vspd = lengthdir_y(1, moveDir);
    
    repeat (8)
    {
        if (!place_meeting(x + lengthdir_x(1, gravDir), y + lengthdir_y(1, gravDir), obj_floor))
        {
            x += lengthdir_x(1, gravDir);
            y += lengthdir_y(1, gravDir);
        }
        else
        {
            break;
        }
    }
    
    if (!place_meeting(x + lengthdir_x(1, gravDir), y + lengthdir_y(1, gravDir), obj_floor))
    {
        var _newMoveDir = gravDir;
        gravDir = scrWrap(gravDir - angle_difference(moveDir, gravDir), 360);
        moveDir = _newMoveDir;
    }
    else if (place_meeting(x + lengthdir_x(1, moveDir), y + lengthdir_y(1, moveDir), obj_floor))
    {
        var _newMoveDir = scrWrap(gravDir - 180, 360);
        gravDir = scrWrap(gravDir + angle_difference(moveDir, gravDir), 360);
        moveDir = _newMoveDir;
    }
}
