if (broken == 1 && !place_meeting(x, y, o06_zPlayer))
{
    if (instance_exists(o06__Game))
        scrSfx(o06__Game.soundBreakGround[scrChoose(0, 1, 2, 3)], 30);
    
    broken = 2;
    image_index = 1;
}
