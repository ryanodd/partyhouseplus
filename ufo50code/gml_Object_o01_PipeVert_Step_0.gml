if (state == 0)
{
    if (t++ >= 6)
    {
        t = 0;
        mute(mySfx[0]);
        mute(mySfx[1]);
        mute(mySfx[2]);
        mute(mySfx[3]);
        scrSfx(mySfx[scrIRandomRange(0, 3)], 71);
        image_index++;
        
        if (step++ >= 2)
        {
            sprite_index = s01_PipeVert;
            state = 1;
        }
    }
}
