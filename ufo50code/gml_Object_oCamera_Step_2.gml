if (global.currGameID == 6)
    direction_limit = global.g06_direction_limit;

if (is_lerping)
{
    if (instance_exists(object_to_follow))
    {
        lerp_to_x = object_to_follow.x;
        lerp_to_y = object_to_follow.y;
    }
    
    switch (lerp_type)
    {
        case 0:
            x = clamp(lerp(lerp_from_x, lerp_to_x, lerp_position), x - x_speed_max, x + x_speed_max);
            y = clamp(lerp(lerp_from_y, lerp_to_y, lerp_position), y - y_speed_max, y + y_speed_max);
            lerp_position = approach(lerp_position, 1, lerp_speed);
            
            if (lerp_position == 1)
            {
                lerp_from_x = lerp_to_x;
                lerp_from_y = lerp_to_y;
            }
            
            break;
        
        case 1:
            x = clamp(lerp(lerp_from_x, lerp_to_x, lerp_position), x - x_speed_max, x + x_speed_max);
            y = clamp(lerp(lerp_from_y, lerp_to_y, lerp_position), y - y_speed_max, y + y_speed_max);
            lerp_position = 1 - lengthdir_x(1, approach(lerp_position, 90, lerp_speed * 90));
            
            if (lerp_position == 1)
            {
                lerp_from_x = lerp_to_x;
                lerp_from_y = lerp_to_y;
            }
            
            break;
        
        case 2:
            x = clamp(lerp(lerp_from_x, lerp_to_x, lerp_position), x - x_speed_max, x + x_speed_max);
            y = clamp(lerp(lerp_from_y, lerp_to_y, lerp_position), y - y_speed_max, y + y_speed_max);
            lerp_position = 0.5 - lengthdir_x(0.5, approach(lerp_position, 180, lerp_speed * 180));
            
            if (lerp_position == 1)
            {
                lerp_from_x = lerp_to_x;
                lerp_from_y = lerp_to_y;
            }
            
            break;
        
        case 3:
            xprevious = x;
            yprevious = y;
            x = clamp(lerp(x, lerp_to_x, lerp_speed), x - x_speed_max, x + x_speed_max);
            y = clamp(lerp(y, lerp_to_y, lerp_speed), y - y_speed_max, y + y_speed_max);
            break;
    }
    
    if (direction_limit >= 1)
    {
        var _dir = point_direction(xprevious, yprevious, lerp_to_x, lerp_to_y);
        var _len = point_distance(xprevious, yprevious, lerp_to_x, lerp_to_y);
        x = xprevious + lengthdir_x(min(_len, x_speed_max), (_dir div direction_limit) * direction_limit);
        y = yprevious + lengthdir_y(min(_len, y_speed_max), (_dir div direction_limit) * direction_limit);
    }
    
    if (abs(x - lerp_to_x) <= x_speed_max)
        x = lerp_to_x;
    
    if (abs(y - lerp_to_y) <= y_speed_max)
        y = lerp_to_y;
}

if (is_scrolling)
{
    if (instance_exists(object_to_follow))
    {
        if (scroll_to_x == -1)
        {
            if (object_to_follow.x < (x - horizontal_buffer_a))
                x_speed = approach(x_speed, -x_speed_max, x_accel);
            else if (object_to_follow.x > (x + horizontal_buffer_a))
                x_speed = approach(x_speed, x_speed_max, x_accel);
            else
                x_speed = approach(x_speed, 0, x_fric);
        }
        
        if (scroll_to_y == -1)
        {
            if (object_to_follow.y < (y - vertical_buffer_a))
                y_speed = approach(y_speed, -y_speed_max, y_accel);
            else if (object_to_follow.y > (y + vertical_buffer_a))
                y_speed = approach(y_speed, y_speed_max, y_accel);
            else
                y_speed = approach(y_speed, 0, y_fric);
        }
    }
    
    if (scroll_to_x != -1)
    {
        if (scroll_to_x < (x - horizontal_buffer_a))
            x_speed = approach(x_speed, -x_speed_max, x_accel);
        else if (scroll_to_x > (x + horizontal_buffer_a))
            x_speed = approach(x_speed, x_speed_max, x_accel);
        else
            x_speed = approach(x_speed, 0, x_fric);
    }
    
    if (scroll_to_y != -1)
    {
        if (scroll_to_y < (y - vertical_buffer_a))
            y_speed = approach(y_speed, -y_speed_max, y_accel);
        else if (scroll_to_y > (y + vertical_buffer_a))
            y_speed = approach(y_speed, y_speed_max, y_accel);
        else
            y_speed = approach(y_speed, 0, y_fric);
    }
    
    x += x_speed;
    y += y_speed;
}

var _xview = (floor(x - 192) div grid_snap) * grid_snap;
var _yview = (floor(y - 108) div grid_snap) * grid_snap;
_xview = clamp(_xview, 0, room_width - 384);
_yview = clamp(_yview, 0, room_width - 216);
set_view(_xview, _yview);
