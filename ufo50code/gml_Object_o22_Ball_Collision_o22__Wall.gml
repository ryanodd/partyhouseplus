if (state == STATE_ACTIVE)
{
    move_contact_solid(direction, 8);
    move_bounce_solid(false);
    
    if (speed >= 1)
        speed = max(1, speed * 0.8);
    
    scr22_AIReact();
}
