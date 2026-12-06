if (speed > 0)
{
    speed *= 0.95;
    
    if (!sineMode)
    {
        if (speed <= 4)
            speed = 0;
    }
}

for (var i = 3; i > 0; i--)
{
    xt[i] = xt[i - 1];
    yt[i] = yt[i - 1];
}

xt[0] = round(x);
yt[0] = round(y);

if (sineMode)
{
    sine += 20;
    sine = scrWrap(sine, 360);
    x += lengthdir_x(dsin(sine) * 5, direction + 90);
    y += lengthdir_y(dsin(sine) * 5, direction + 90);
}

var enemy = instance_place(x, y, oEnemy);

if (verify(enemy))
{
    if (enemy.invincible != 2)
    {
        scr24_eDamage(attPow, enemy, direction);
        scrFX(s24_FxHit, 0.5, x, y);
        instance_destroy();
        exit;
    }
}

var torch = instance_place(x, y, o24_Torch);

if (verify(torch))
{
    if (torch.state == 0)
    {
        with (torch)
            event_user(0);
        
        scrFX(s24_FxHit, 0.5, x, y);
        instance_destroy();
        exit;
    }
}

if (t++ >= 18)
    instance_destroy();

if (!scrOnScreenEx(0))
    instance_destroy();
