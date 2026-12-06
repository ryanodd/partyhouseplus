if (image_index == 2)
{
    if (rotate == 0)
        x += (8 * face);
    else if (rotate == 1)
        y -= 8;
    else
        y += 8;
}
else if (rotate == 0)
{
    x += (5 * face);
}
else if (rotate == 1)
{
    y -= 5;
}
else
{
    y += 5;
}

var enemy = instance_place(x, y, oEnemy);
var crumble = instance_place(x, y, oUFOCrumble);
var chest = instance_place(x, y, o38_Chest);

if (enemy)
{
    if (enemy.life != -1)
    {
        with (enemy)
            active = true;
        
        if (x < enemy.x)
            enemy.killDir = 1;
        else
            enemy.killDir = -1;
        
        with (enemy)
            scrUFOeDamageB(other.damage, 0);
        
        if (instance_exists(enemy))
        {
            if (!(enemy.immobile == 2 || (enemy.immobile == 1 && (pushdir == 90 || pushdir == 270))))
            {
                with (enemy)
                {
                    repeat (3)
                    {
                        var xkb = lengthdir_x(2, other.pushdir);
                        var ykb = lengthdir_y(2, other.pushdir);
                        
                        if (!place_meeting(x + xkb, y + ykb, oBlockPar))
                        {
                            x += xkb;
                            y += ykb;
                        }
                    }
                    
                    xx = x;
                    yy = y;
                }
            }
        }
        
        var fx = scrFX(s38_Flash2, 0.5, x, y);
        fx.depth = -50;
        instance_destroy();
    }
}
else if (crumble)
{
    with (crumble)
        scrUFOeDamageB(other.damage, 0);
    
    instance_destroy();
}
else if (chest)
{
    if (chest.state == 0)
    {
        with (chest)
        {
            life -= other.damage;
            dflash = true;
            
            if (life <= 0)
            {
                with (o38_Mas)
                    scrSfx(soundChestOpen, 60);
                
                image_index = 1;
                state = 1;
            }
        }
        
        var fx = scrFX(s38_Flash2, 0.5, x, y);
        fx.depth = -50;
        instance_destroy();
    }
}

if (place_meeting(x, y, oBlockPar))
{
    if (bomb && x > camera_get_view_x(view_get_camera(0)) && x < (camera_get_view_x(view_get_camera(0)) + 384))
    {
        var cbomb = instance_create(round(x), round(y), o38_PBomb2);
        
        if (instance_exists(cbomb))
        {
            if (rotate == 0)
                cbomb.dir = 90 - (90 * face);
            else if (rotate == 1)
                cbomb.dir = 90;
            else
                cbomb.dir = 270;
            
            cbomb.mdir = bombdir;
            
            with (cbomb)
            {
                var xm = lengthdir_x(1, dir);
                var ym = lengthdir_y(1, dir);
                var safety = 0;
                
                while (place_meeting(x, y, oBlockPar))
                {
                    x -= xm;
                    y -= ym;
                    
                    if (safety++ >= 24)
                    {
                        destroy = true;
                        break;
                    }
                }
                
                safety = 0;
                
                while (!place_meeting(x + xm, y + ym, oBlockPar))
                {
                    x += xm;
                    y += ym;
                    
                    if (safety++ >= 24)
                    {
                        destroy = true;
                        break;
                    }
                }
                
                dir += mdir;
                face = sign(mdir);
                
                if (destroy)
                    instance_destroy();
            }
        }
        
        bomb = false;
    }
    
    if (!phantom)
    {
        var fx = scrFX(s38_Flash2, 0.5, x, y);
        fx.depth = -50;
        instance_destroy();
    }
}

if (t++ >= 22)
    instance_destroy();
