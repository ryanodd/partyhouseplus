event_inherited();
deathType = 3;
invincible = 2;
soulDestroy = false;
y -= 128;
yy = y;
sFire = 0;
tFire = 0;
dir = 270;
spd = 0;
ysin = 90;
ys = 0;
plife = life;
nrot = 0;
nspd = -2;
nsiz = 40;
nsin = 270;

for (var i = 0; i < 6; i++)
{
    var xn = round(x + lengthdir_x(nsiz, i * 60));
    var yn = round(y + lengthdir_y(nsiz, i * 60));
    node[i] = instance_create(xn, yn, o24__eBulletPar);
    node[i].dest = false;
    node[i].deletable = false;
    node[i].attached = true;
    node[i].image_index = i % 3;
    node[i].image_speed = 0.1;
    node[i].sprite_index = s24_GorukNode;
    node[i].visible = false;
}
