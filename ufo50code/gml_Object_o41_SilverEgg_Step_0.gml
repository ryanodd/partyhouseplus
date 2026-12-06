event_inherited();

if (scrOnScreenEx(64))
{
    timer++;
    
    if (timer >= 360)
        isFlickering = true;
    
    if (timer >= 440)
        hp = 0;
}
