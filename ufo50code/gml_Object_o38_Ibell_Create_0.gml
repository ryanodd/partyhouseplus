scrInputClear();
depth = -10;
scr38_ItemConstants();
state = 0;
t = 0;
damaged = 0;
death = false;
image_speed = 0;
xx = x;
yy = y;
xsp = 0;
ysp = 0;
xspMax = 1.3;
yspMax = 3;
xdirPre = 1;
acc = 0.14;
dec = 0.09;
accAir = 0.05;
grav = 0.11;
face = 1;
run = false;
varijump = false;
autofire = 0;
jumpBuffer = 0;
fallBuffer = 0;
wet = false;
crouch = false;
aimUp = false;
aimDown = false;
fric = 1;

if (floor((global.g38_level * 0.5) == 2))
    fric = 0.3;

if (!global.g38_item[ITEM_LEGENDARY_ARMOR])
{
    ssIbell = s38_Ibell;
    ssUp = s38_IbellUp;
    ssDown = s38_IbellDown;
    ssCrouch = s38_IbellCrouch;
    ssHurt = s38_IbellHurt;
}
else
{
    ssIbell = s38_IbellB;
    ssUp = s38_IbellUpB;
    ssDown = s38_IbellDownB;
    ssCrouch = s38_IbellCrouchB;
    ssHurt = s38_IbellHurtB;
}

sprite_index = ssIbell;
firerate = 8;
bmax = 3;
bdamage = 1;
bimg = 0;
bcrawldir = 90;
