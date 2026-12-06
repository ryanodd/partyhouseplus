repeat (5)
{
    if (spin != 0)
    {
        direction += spin;
        x += (hitDir * clamp(mySpeed * 0.1 * spin, 4, 8));
    }
    
    x += (lengthdir_x(mySpeed, direction) * 2);
    y += (lengthdir_y(mySpeed, direction) * 2);
    
    if (place_meeting(x, y, o22__Wall))
    {
        x = xprevious;
        y = yprevious;
        
        repeat (mySpeed)
        {
            x += lengthdir_x(1, direction);
            y += lengthdir_y(1, direction);
            
            if (place_meeting(x + lengthdir_x(1, direction), y + lengthdir_y(1, direction), o22__Wall))
            {
                var _w = instance_place(x + lengthdir_x(1, direction), y + lengthdir_y(1, direction), o22__Wall);
                x -= lengthdir_x(1, direction);
                y -= lengthdir_y(1, direction);
                
                if (place_meeting(x + lengthdir_x(3, direction), y, _w))
                    direction = point_direction(x, y, x - lengthdir_x(1, direction), y + lengthdir_y(1, direction));
                
                if (place_meeting(x, y + lengthdir_y(3, direction), _w))
                    direction = point_direction(x, y, x + lengthdir_x(1, direction), y - lengthdir_y(1, direction));
                
                break;
            }
        }
    }
}
