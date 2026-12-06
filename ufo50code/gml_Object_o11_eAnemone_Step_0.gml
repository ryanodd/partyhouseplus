if (!active)
    exit;

if (t++ == 240)
{
    t = 0;
    
    with (instance_create(x, y, o11_Bullet01))
    {
        direction = 90;
        speed = 0.25;
    }
}
