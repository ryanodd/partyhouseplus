if (smoke)
{
    if (!sfxTrig)
    {
        with (o45__Game)
            scrSfx(soundStunGrenade, 70, false, false);
        
        sfxTrig = true;
    }
    
    with (instance_create(x + randSpace(24), y + randSpace(24), oFX_CloudPuff))
    {
        direction = point_direction(other.x, other.y, x, y);
        speed = scrRandom(1);
    }
}
else
{
    if (!sfxTrig)
    {
        with (o45__Game)
            scrSfx(soundExplosionSmall, 70, false, false);
        
        sfxTrig = true;
    }
    
    var _dir = (45 * boomnum) + scrIRandomRange(0, 22.5);
    var _dist = scrIRandomRange(8, 24);
    
    with (instance_create(x + lengthdir_x(_dist, _dir), y + lengthdir_y(_dist, _dir), oFX_ExplosionBig))
    {
        direction = 90;
        speed = scrRandom(1);
    }
    
    boomnum++;
}

alarm[0] = 5;
