if (head != -1)
{
    if (instance_exists(head))
    {
        var xa = x + 108;
        var ya = y - 56;
        var xb = head.x;
        var yb = head.y;
        
        if (dead)
            xa -= 12;
        
        var hdir = point_direction(xa, ya, xb, yb);
        var hdist = point_distance(xa, ya, xb, yb);
        
        for (var i = 0; i < 5; i++)
        {
            var xh = lerp(xa, xb, i / 5);
            var yh = lerp(ya, yb, i / 5);
            var amod = 0;
            
            if (i == 1 || i == 5)
                amod = 0.5;
            else if (i == 2 || i == 4)
                amod = 0.8;
            else if (i == 3)
                amod = 1;
            
            xh += lengthdir_x(amod * clamp(hdist * 0.2, 0, 48), hdir - 108);
            yh += lengthdir_y(amod * clamp(hdist * 0.2, 0, 48), hdir - 108);
            var yhsin = dsin(nSine + (i * 60)) * amod * 3;
            draw_sprite(s38_eeKlordNeck, 0, round(xh), round(yh + yhsin));
        }
    }
}

draw_sprite(s38_eeKlordBody, iBody, x + 64, y - 64);
draw_self();
draw_sprite(s38_eeKlordSpike, iSpikes, x - 14, y);
draw_sprite(s38_eeKlordSpike, iSpikes + 2, x - 14, y + 16);
