event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

sine += 2;

if (sine > 360)
    sine -= 360;

speed += (sin(degtorad(sine)) * 0.008);

if (!shot)
{
    var pp = scr46_ClosestPlayer(x, y);
    
    if (verify(pp))
    {
        if (x < ((camera_get_view_x(view_get_camera(0)) + 384) - 16) && (x - pp.x) < 100)
        {
            shot = true;
            var bul = instance_create(x, y + 8, o46_eBullet9);
            bul.direction = 200;
            bul.speed = 1;
        }
    }
}
