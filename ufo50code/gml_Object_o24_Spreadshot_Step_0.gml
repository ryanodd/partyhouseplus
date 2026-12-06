if (speed > 2)
{
    speed *= 0.9;
    speed = max(speed, 2);
}

var enemy = instance_place(x, y, oEnemy);

if (enemy)
{
    if (enemy.invincible != 2)
    {
        if (!wall)
            scr24_eDamage(3, enemy, direction);
        else
            scr24_eDamage(4, enemy, direction);
        
        scrFX(s24_FxHit, 0.5, x, y);
        instance_destroy();
        exit;
    }
}

if (wall)
{
    var ebul = instance_place(x, y, o24__eBulletPar);
    
    if (verify(ebul))
    {
        if (ebul.deletable)
        {
            with (ebul)
            {
                instance_create(x, y, o24_FxFire);
                instance_destroy();
            }
            
            scrFX(s24_FxHit, 0.5, x, y);
            instance_destroy();
            exit;
        }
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

t++;

if (!wall)
{
    if ((t % 2) == 0)
    {
        if (img == 0)
            img = 1;
        else
            img = 0;
    }
}

if (t >= 12)
{
    if (!wall)
        instance_destroy();
    else
        speed = 0;
}

if (t >= 60)
    instance_destroy();

if (!scrOnScreenEx(0))
    instance_destroy();
