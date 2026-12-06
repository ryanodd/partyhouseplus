xTest = round(x) + lengthdir_x(speed, direction);
yTest = round(y) + lengthdir_y(speed, direction);

if (instance_place(xTest, yTest, oBlockPar))
{
    x = round(x);
    y = round(y);
    
    while (!instance_place(x + lengthdir_x(1, direction), y + lengthdir_y(1, direction), oBlockPar))
    {
        x += lengthdir_x(1, direction);
        y += lengthdir_y(1, direction);
    }
    
    instance_destroy();
}
else if (!scrOnScreenEx(32))
{
    instance_destroy();
}
