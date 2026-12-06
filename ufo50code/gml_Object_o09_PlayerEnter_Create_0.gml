player = 0;
type = 0;
image_speed = 0.1;
hspeed = 1;
origX = x;
endChangeX = 128;
setSprite = false;
itemType = -1;

if (!instance_exists(o09__Game))
    exit;

if (o09__Game.dogMode)
{
    var dog = instance_create(x + 128, y, o09__npcDog);
    dog.hp = 9999;
}
