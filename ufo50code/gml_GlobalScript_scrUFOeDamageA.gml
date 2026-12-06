function scrUFOeDamageA(arg0)
{
    _freeze = arg0;
    
    if (life == -1)
        exit;
    
    if (_freeze)
        scrFFrame(10);
    
    gotHit = true;
    dflash = 20;
    
    if (life == -2)
    {
        with (o03_Mas)
            scrSfx(soundNoDamage, 40);
        
        exit;
    }
    
    life--;
    
    if (life > 0)
    {
        with (o03_Mas)
            scrSfx(soundDamage, 40);
    }
    else
    {
        var xe = x - sprite_get_xoffset(sprite_index);
        var ye = y - sprite_get_yoffset(sprite_index);
        
        if (orbDrop && instance_exists(oPlayer))
        {
            var oDir = point_direction(oPlayer.x, oPlayer.y, xe + 8, ye + 8);
            var _x = xe + 8 + lengthdir_x(8, oDir);
            var _y = ye + 8 + lengthdir_y(8, oDir);
            var orb = instance_create_depth(_x, _y, 0, o03_FuelOrb);
            orb.direction = oDir;
            orb.speed = 6;
            orb.state = 1;
            orb.pointsWorth = pointsWorth;
            orb.image_speed = 0;
            
            if (pointsWorth == 0)
            {
                orb.image_index = 0;
            }
            else if (pointsWorth == 100)
            {
                orb.image_index = 1;
            }
            else if (pointsWorth == 200)
            {
                orb.image_index = 2;
            }
            else if (pointsWorth == 200)
            {
                orb.image_index = 0;
                orb.image_speed = 1;
            }
        }
        
        switch (explosionType)
        {
            case 0:
                with (o03_Mas)
                    scrSfx(soundDestroy, 50);
                
                scrFX(s03_Explode1, 0.5, xe, ye);
                break;
            
            case 1:
                with (o03_Mas)
                    scrSfx(soundJewel, 50);
                
                var _fx = scrFX(s03_FxGem, 0.5, x, y);
                _fx.flickerMode = true;
                break;
            
            case 2:
                with (o03_Mas)
                    scrSfx(soundBomb, 60);
                
                var _fx = scrFX(s03_Explode2, 0.1, x, y);
                _fx.flickerMode = true;
                break;
            
            case 3:
                with (o03_Mas)
                    scrSfx(soundDamage, 40);
                
                break;
            
            case 4:
                with (o03_Mas)
                    scrSfx(soundFurball, 65);
                
                break;
        }
        
        instance_destroy();
    }
}
