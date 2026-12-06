function scr31_eDamage()
{
    var _damage = argument[0];
    var _seed = -4;
    
    if (argument_count > 1)
        _seed = argument[1];
    
    if (life == -1)
        exit;
    
    life -= _damage;
    dFlash = 6;
    rngSeed = _seed;
    
    if (object_index == o31_eWorm)
    {
        for (var i = 0; i < siz; i++)
        {
            if (instance_exists(tail[i]) && !burrow)
                tail[i].dFlash = dFlash;
        }
    }
    else if (object_index == o31_eWormTrail)
    {
        with (dad)
            scr31_eDamage(1, _seed);
    }
    
    if (life <= 0)
    {
        scr31_CardDrop(x + xCenter, y + yCenter, dropRate);
        event_user(EVENT_DEATH);
    }
}
