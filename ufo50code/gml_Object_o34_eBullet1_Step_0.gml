if (!place_meeting(x + (1.5 * face), y, oBlockPar))
{
    x += (1.5 * face);
}
else
{
    if (face == 1)
    {
        x = floor(x);
        
        while (!place_meeting(x + 1, y, oBlockPar))
            x++;
    }
    else
    {
        x = ceil(x);
        
        while (!place_meeting(x - 1, y, oBlockPar))
            x--;
    }
    
    face = -face;
    bFlash = 1;
    image_index += face;
}

ySpeed += 0.1;
var gTest = scrMovGrav(ySpeed);

if (gTest == 2)
{
    bFlash = 1;
    image_index += face;
    ySpeed = -1.5;
}

if (!scrOnScreenEx(16))
    instance_destroy();
