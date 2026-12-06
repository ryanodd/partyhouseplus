depth = 1500;
x_reference = 0;
y_reference = 0;
shadowmap[image_xscale - 1][image_yscale - 1] = -1;

for (var i = 0; i < image_xscale; i++)
{
    for (var j = 0; j < image_yscale; j++)
        shadowmap[i][j] = -1;
}
