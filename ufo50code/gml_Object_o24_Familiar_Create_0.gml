state = 0;
t = 0;
secret = -4;
face = 1;

if (instance_exists(oPlayer))
{
    if (x > oPlayer.x)
        face = -1;
    
    oPlayer.familiar = id;
}

xx = x;
yy = y;
xaim = x;
yaim = y;
ysp = -1;
xsp = 0;
acc = 0.05;
sine = 90;
ysin = 0;
image_speed = 0.2;
depth = 1;
