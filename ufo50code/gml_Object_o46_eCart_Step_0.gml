event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (direction == 0 || direction == 180)
    image_index = 0;
else
    image_index = 1;

x += lengthdir_x(spd, direction);
y += lengthdir_y(spd, direction);
var corner = instance_place(x, y, o46_Railroad);

if (verify(corner))
{
    if (corner.ang > 0 && x == (corner.x + 8) && y == (corner.y + 8))
    {
        if (corner.ang == 1)
        {
            if (direction == 90)
                direction = 0;
            else
                direction = 270;
        }
        else if (corner.ang == 2)
        {
            if (direction == 0)
                direction = 270;
            else
                direction = 180;
        }
        else if (corner.ang == 3)
        {
            if (direction == 0)
                direction = 90;
            else
                direction = 180;
        }
        else if (direction == 270)
        {
            direction = 0;
        }
        else
        {
            direction = 90;
        }
    }
}

if (shotState == 0)
{
    rot -= 5;
    
    if (rot < 0)
        rot += 360;
    
    for (var i = 0; i < 2; i++)
    {
        xa[i] = x + lengthdir_x(12, rot + (180 * i));
        ya[i] = y + lengthdir_y(12, rot + (180 * i));
    }
    
    if (t++ == 70)
    {
        var pp = scr46_RandomPlayer();
        
        if (verify(pp) && y > (camera_get_view_y(view_get_camera(0)) + 16) && y < (camera_get_view_y(view_get_camera(0)) + 200) && x > (camera_get_view_x(view_get_camera(0)) + 16))
        {
            var dir = point_direction(x, y, pp.x, pp.y);
            dir += scrIRandomRange(-15, 15);
            dir = round(dir / 10) * 10;
            var bul = instance_create(xa[step], ya[step], o46_eBullet1);
            bul.speed = 1.5;
            bul.direction = dir;
            var fx = instance_create(xa[step], ya[step], oFx2);
            fx.sprite_index = sWCircle;
            fx.image_index = 3;
            fx.depth = -55;
        }
        
        if (step == 0)
        {
            step++;
            t = 60;
        }
        else
        {
            step = 0;
            t = 0;
            rot = 0;
            shotState++;
        }
    }
}
else if (shotState == 1)
{
    if (t++ == 50)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            rot = 0;
            
            for (var i = 0; i < 2; i++)
            {
                xa[i] = x + lengthdir_x(12, rot + (180 * i));
                ya[i] = y + lengthdir_y(12, rot + (180 * i));
            }
            
            shotState = 0;
        }
    }
}

var cart = instance_place(x, y, o46_eCart);

if (verify(cart))
{
    scr46_eDamage(99, cart.photoBy);
    
    with (cart)
        scr46_eDamage(99, photoBy);
}

if (y < (camera_get_view_y(view_get_camera(0)) - 32))
    instance_destroy();
