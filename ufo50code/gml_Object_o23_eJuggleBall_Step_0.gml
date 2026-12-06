if (!active)
    exit;

if (!init)
{
    if (imMom)
    {
        var myChild = instance_create(xstart, ystart, object_index);
        myChild.time = time + ((2 * pi) / momNum);
        myChild.imMom = imMom - 1;
        myChild.active = true;
    }
    
    visible = true;
    init = true;
}

time += timeAdd;
xrad = 64;
yrad = 128;
x = floor(xstart + (xrad * sin(time)));
y = floor(ystart + (yrad * sin(time * 2)));
