event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (state == 0)
{
    if (!nodeSpawn)
    {
        nodeSpawn = true;
        
        for (var i = 0; i < 8; i++)
        {
            var xn = x + lengthdir_x(siz, 45 * i);
            var yn = y + lengthdir_y(siz, 45 * i);
            node[i] = instance_create(xn, yn, o46_ePatrolbotNode);
            node[i].attached = true;
            node[i].dad = id;
        }
    }
    
    if (scr46_eEnter(dSpeed, 0.9) == 1)
        state = 1;
}
else if (state == 1)
{
    if (t++ == 30)
    {
        t = 0;
        state = 2;
    }
}
else if (state == 2)
{
    speed -= 0.02;
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 400))
        instance_destroy();
    
    if (!scrOnScreenEx(32))
        exit;
    
    if (shotCount < 8)
    {
        if (t++ == 13)
        {
            t = 0;
            var pp = scr46_ClosestPlayer(x, y);
            
            if (verify(pp))
            {
                with (node[7 - shotCount])
                {
                    attached = false;
                    speed = 0.5;
                    direction = round(point_direction(x, y, pp.x, pp.y) / 10) * 10;
                    direction += (scrIRandomRange(-2, 2) * 10);
                    direction = max(110, min(250, direction));
                }
                
                shotCount++;
            }
        }
    }
}

rot += 3;

if (rot >= 360)
    rot -= 360;

sine += 3;

if (sine >= 360)
    sine -= 360;

siz += (dsin(sine) * 0.15);

for (var i = 0; i < 8; i++)
{
    if (instance_exists(node[i]))
    {
        if (node[i].attached)
        {
            node[i].x = x + lengthdir_x(siz, rot + (45 * i));
            node[i].y = y + lengthdir_y(siz, rot + (45 * i));
        }
    }
}
