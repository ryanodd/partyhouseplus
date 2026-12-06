event_inherited();

for (var i = 6; i > 0; i--)
{
    xt[i] = xt[i - 1];
    yt[i] = yt[i - 1];
}

xt[0] = floor(x);
yt[0] = floor(y);

if (x <= LEFT_BOUNDARY || x >= RIGHT_BOUNDARY || y <= TOP_BOUNDARY || y >= BOTTOM_BOUNDARY)
{
    var blast = instance_create(x, y, o30_ShotBlast);
    
    with (blast)
        depth = 150;
    
    instance_destroy();
}
