if (!gotHit)
    exit;

if (instance_exists(oPlayer))
    aDir = point_direction(x + 8, y + 8, oPlayer.x, oPlayer.y);
else
    aDir = scrIRandomRange(0, 359);

var aDir = round(aDir / 15) * 15;
var bul = instance_create(x + 8, y + 8, o03_eBullet8);
bul.direction = aDir;
bul.image_index = image_index;
