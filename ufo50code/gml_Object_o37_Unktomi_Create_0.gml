str1 = scrString("its_just_a_thing");
str2 = "";
str3 = "";
activate = false;
yesNo = -1;
yesNoWaiting = false;

if (!instance_exists(o37_UnktomiShadow))
    instance_create(x, y + 8, o37_UnktomiShadow);

state = 0;
type = 0;
faceLeft = false;
direction = 270;
image_speed = 0.1;
hp = 60;
damage = 60;
hopper = true;
drippy = false;
walkSpeed = 2;
dir = 1;
walkAnimToggle = 0;
alarm[0] = 20;
moveCount = 0;
invincibility = 0;
blink = 0;
blinkToggle = false;
createTime = 7200;

if (instance_exists(o37_Game))
    createTime = ceil(createTime / (o37_Game.friends + 1));

createTime -= (o37_Game.prest1 * 100);
alarm[1] = createTime;
z = 0;
zVel = 0;
