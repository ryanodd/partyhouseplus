if (closed)
{
    with (contains)
    {
        x = clamp(x, other.x + 14, other.x + 48);
        vspd = max(vspd, 0);
        
        if (y > (other.y + 32))
        {
            if (other.image_index != 1)
            {
                with (o45__Game)
                    scrSfx(soundDumpsterClose, 70);
                
                scr45_GainScore(0, 50, other.x + 48, other.y + 16);
                other.image_index = 1;
                hspd = 0;
                instance_destroy();
            }
        }
    }
    
    if (!instance_exists(contains) && image_index != 1)
    {
        scr45_GainScore(0, 50, x + 48, y + 16);
        image_index = 1;
    }
}
else
{
    with (instance_place(x, y, o45__EnemyMoveable))
    {
        if (stunned && hp <= 0 && y <= (other.y + 24) && vspd > 0)
        {
            depth = 305;
            other.contains = id;
            other.closed = true;
        }
    }
}
