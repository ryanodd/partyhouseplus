t++;

if (spd > spdDest)
{
    spd *= 0.95;
    spd = max(spd, spdDest);
}

if ((t % 6) == 0)
{
    var xf = x + lengthdir_x(64, dir);
    var yf = y + lengthdir_y(64, dir);
    enemy = collision_rectangle(xf - 48, yf - 48, xf + 48, yf + 48, oEnemy, 0, 0);
    
    if (verify(enemy))
    {
        var adiff = angle_difference(dir, point_direction(x, y, enemy.x, enemy.y));
        dir -= (sign(adiff) * 25);
        dir = scrWrap(dir, 360);
    }
}

var xsp = lengthdir_x(spd, dir);
var ysp = lengthdir_y(spd, dir);
xx += xsp;
yy += ysp;

if (xsp > 0)
    x = floor(xx);
else
    x = ceil(xx);

if (ysp < 0)
    y = floor(yy);
else
    y = ceil(yy);

var enemy = instance_place(x, y, oEnemy);
var torch = instance_place(x, y, o24_Torch);

for (var i = 6; i > 0; i--)
{
    xt[i] = xt[i - 1];
    yt[i] = yt[i - 1];
}

xt[0] = x;
yt[0] = y;

if (verify(enemy))
{
    if (enemy.invincible != 2)
    {
        scr24_eDamage(6, enemy, dir);
        hit = true;
    }
}
else if (verify(torch))
{
    if (torch.state == 0)
    {
        with (torch)
            event_user(0);
        
        hit = true;
    }
}

if (hit)
{
    if (charged)
    {
        for (var i = -1; i < 2; i += 2)
        {
            var bdir = dir + 180 + (30 * i);
            var bul = instance_create(x + lengthdir_x(8, bdir), y + lengthdir_y(8, bdir), o24_Homeshot);
            bul.dir = bdir;
            bul.t = 60;
        }
    }
    
    scrFX(s24_FxHit, 0.5, x, y);
    instance_destroy();
    exit;
}

if (t >= 85)
    instance_destroy();

if (!scrOnScreenEx(0))
    instance_destroy();
