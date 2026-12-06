if (other.hp > 0 && other.z < 32)
{
    with (o09__Game)
        scrSfx(soundGibbed, 60, false, false);
    
    with (other)
    {
        hp -= 99;
        event_user(5);
        
        if (rand(1, 2) == 1)
        {
            obj = instance_create(x, y - 32, o09_iLeg);
            obj.y = y + 16;
            obj.z = 48;
            obj.zVel = 2;
            obj.zVel = rand(2, 3);
            obj.hspeed = rand(1, 3) * randSpace(1);
        }
        
        event_user(0);
        instance_destroy();
    }
}
