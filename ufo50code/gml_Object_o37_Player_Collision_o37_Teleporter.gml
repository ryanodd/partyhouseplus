if (state != 200 && other.active && !other.paused && distance_to_point(other.x + 16, other.y + 16) < 4)
{
    if (verify(o37_Game))
        scrSfx(o37_Game.soundTeleporterUse, 70);
    
    x = other.x + 16;
    y = other.y + 16;
    state = 200;
    invincibility = 20;
    alarm[10] = 1;
    teleporterNum = other.n;
    o37_Game.state = 200;
    
    with (o37_Game)
        event_user(9);
}
