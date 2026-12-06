event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

x -= 0.5;
sine += 2;

if (sine > 360)
    sine -= 360;

ySpeed = dsin(sine) * 0.3;
y += ySpeed;

if (tImg > 0)
    tImg--;
else
    image_index = 0;

if (t++ == 90 && x > (camera_get_view_x(view_get_camera(0)) + 8))
{
    t = 0;
    var pp = scr46_RandomPlayer();
    
    if (verify(pp))
    {
        var dir = round(point_direction(x, y, pp.x, pp.y) / 15) * 15;
        var bul = instance_create(x + lengthdir_x(8, dir), y + lengthdir_y(8, dir), o46_eBullet1);
        bul.direction = dir;
        bul.speed = 1;
        bul.image_index = 1;
        tImg = 3;
        image_index = 1;
    }
}
