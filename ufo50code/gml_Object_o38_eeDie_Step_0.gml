x += (face * xsp);
ysp += ygrav;
y += ysp;

if (t++ >= tMax)
{
    var _soundOn;
    
    if (scrOnScreenEx(16))
        _soundOn = true;
    else
        _soundOn = false;
    
    scr38_deathAnim(dAnim, _soundOn);
    instance_destroy();
}
