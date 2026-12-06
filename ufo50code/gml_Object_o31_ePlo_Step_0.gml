if (!instance_exists(o31_Mas))
    exit;

if (state == 0)
{
    if (camera_get_view_x(view_get_camera(0)) == 1920)
    {
        if (t++ == 1)
        {
            t = 0;
            y++;
            
            if ((y % 4) == 0)
                iTread = ++iTread % 2;
            
            if (y == 896)
                state = 1;
        }
    }
}
else if (state == 1)
{
    if (t++ == 60)
    {
        t = 0;
        invincible = 0;
        state = 10;
    }
}

if (state == 10)
{
    if (t++ >= spd)
    {
        t = 0;
        y++;
        
        with (o31_Mas)
        {
            if (yCam++ >= 1344)
            {
                yCam = 1344;
                cameraMode = UnknownEnum.Value_0;
                
                with (other)
                    state = 20;
            }
        }
        
        if ((y % 4) == 0)
        {
            if (iTread == 0)
                iTread = 1;
            else
                iTread = 0;
        }
        
        if (life < 25)
            life = 25;
    }
}

var crate = collision_rectangle(x - 32, y, x + 96, y + 64, o31_Crate, 0, 0);
var barrel = collision_rectangle(x - 32, y, x + 96, y + 64, o31_Barrel, 0, 0);
var card = collision_rectangle(x - 32, y, x + 96, y + 64, o31_Card, 0, 0);

with (crate)
    instance_destroy();

with (barrel)
    instance_destroy();

with (card)
    instance_destroy();

if (state >= 10)
{
    if (t1++ == 300)
    {
        t1 = scrChoose(0, 20, 40, 60);
        var p = scr31_pFind(x, y, 1);
        
        if (p != -1)
        {
            with (o31_Mas)
                scrSfx(soundRocketLaunch, 40, false, false);
            
            var rocket = instance_create(x + 24, y + 8, o31_eRocket);
            rocket.xx = scrQuantize(p.x - 8, 16);
            rocket.yy = scrQuantize(p.y - 8, 16);
            rocket.state = 1;
        }
    }
    
    if (shotState == 0)
    {
        if (t2++ == 240)
        {
            t2 = 0;
            shotState = 1;
        }
    }
    else if (shotState == 1)
    {
        if (t2++ >= 30)
        {
            t2 = scrChoose(0, 60, 210);
            var p = scr31_pFind(x, y, 1);
            
            if (p != -1)
            {
                with (o31_Mas)
                    scrSfx(soundPloShoot, 50, false, false);
                
                for (var i = 0; i < 2; i++)
                {
                    var _x = x + 12 + (40 * i);
                    var _y = y + 48;
                    var _dir = point_direction(_x, _y, p.x, p.y - 8);
                    _dir = scrQuantize(_dir, 15);
                    var bul = instance_create(_x, _y, o31_eBullet2);
                    bul.direction = _dir;
                    bul.speed = 2;
                }
            }
            
            shotState = 0;
        }
    }
}

if (spd == 4)
{
    if (life <= 80)
        spd = 2;
}

if (instance_exists(wall))
    wall.y = y;

if (instance_exists(damager))
    damager.y = y + 48;

for (var i = 0; i < instance_number(oPlayer); i++)
{
    var p = collision_rectangle(x - 32, y, x + 128, y + 46, instance_find(oPlayer, i), 0, 0);
    
    with (p)
    {
        y++;
        yy++;
    }
}

enum UnknownEnum
{
    Value_0
}
