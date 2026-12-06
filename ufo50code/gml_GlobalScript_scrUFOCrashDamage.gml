function scrUFOCrashDamage()
{
    if (life == -1)
        exit;
    
    if (life == -2)
        exit;
    
    life--;
    
    if (life > 0)
    {
        dflash = 20;
    }
    else
    {
        if (global.currGameID == 3)
        {
            var xe = x - sprite_get_xoffset(sprite_index);
            var ye = y - sprite_get_yoffset(sprite_index);
            
            switch (explosionType)
            {
                case 0:
                    scrFX(s03_Explode1, 0.5, xe, ye);
                    break;
                
                case 1:
                    var _fx = scrFX(s03_FxGem, 0.5, x, y);
                    _fx.flickerMode = true;
                    break;
                
                case 2:
                    var _fx = scrFX(s03_Explode2, 0.1, x, y);
                    _fx.flickerMode = true;
                    break;
                
                case 3:
                    break;
                
                case 4:
                    break;
            }
        }
        
        instance_destroy();
    }
}
