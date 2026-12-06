if (o07__Game.state != 0)
    exit;

if (invincibility != 0)
    exit;

if (o07__Game.hp <= 0)
    exit;

var _canBeHurt = true;

with (o07_eBossX_Phase1)
{
    if (hp <= 0)
        _canBeHurt = false;
}

with (o07_eBossX_Phase2)
{
    if (hp <= 0)
        _canBeHurt = false;
}

with (o07_eBossX_Phase3)
{
    if (hp <= 0)
        _canBeHurt = false;
}

with (o07_eBossFlip)
{
    if (hp <= 0)
        _canBeHurt = false;
}

with (o07_eBossBig)
{
    if (hp <= 0)
        _canBeHurt = false;
}

with (o07_eBossWiz)
{
    if (hp <= 0)
        _canBeHurt = false;
}

with (o07_eBossHang)
{
    if (hp <= 0)
        _canBeHurt = false;
}

if (!o07__Game.debugOn && _canBeHurt)
    o07__Game.hp -= damageReceived;

if (o07__Game.hp > 0)
{
    with (o07__Game)
        scrSfx(soundPlayerDamage, 40, false, false);
    
    invincibility = 30;
    blink = 30;
    alarm[11] = 1;
    
    if (!on_ground)
    {
        if (flip)
            vspd = 3;
        else
            vspd = -3;
    }
    
    if (other.x > x)
        hspd = -4;
    else
        hspd = 4;
}
else if (_canBeHurt)
{
    scr07_PlayerDie(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108, 1);
}
