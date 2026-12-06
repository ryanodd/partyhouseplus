var _barrel = id;

if (other.damage < 0)
    exit;

if (!other.stunned && other.blink == 0)
{
    with (o45__Game)
        scrSfx(soundBarrelHit, 60, false, false);
    
    with (other.id)
    {
        hp = 0;
        image_index = 0;
        scr45_GainScore(0, worth * _barrel.combo, x, y);
        _barrel.combo += 1;
        stunned = true;
        vspd = -4;
        
        if (instance_exists(o45__PlayerBarrel))
        {
            if (o45__pAsimov.x < x)
                hspd = 2;
            else
                hspd = -2;
        }
    }
    
    instance_create(other.x, y, oFX_Pow);
    vspeed -= 4;
    hspeed = floor(hspeed / 2);
    sprite_index = s45_fBarrelThrow2;
}
