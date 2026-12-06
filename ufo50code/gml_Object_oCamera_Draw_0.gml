draw_circle(x, y, 2, 0);
draw_circle(lerp_to_x, lerp_to_y, 4, 1);

if (instance_exists(object_to_follow))
    draw_circle(object_to_follow.x, object_to_follow.y, 4, 1);
