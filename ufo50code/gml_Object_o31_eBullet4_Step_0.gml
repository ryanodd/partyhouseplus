var xTest = round(x) + lengthdir_x(speed, direction);
var yTest = round(y) + lengthdir_y(speed, direction);
var wall = instance_place(xTest, yTest, oBlockPar);

if (wall)
{
    if (wall.object_index != o31_SoftWall)
        instance_destroy();
}

if (t++ >= 60)
    instance_destroy();
