if (!stunned && !instance_exists(o15_HighJumpBlast))
{
    if (instance_exists(other.owner))
    {
        with (other.owner)
        {
            if (state == 0)
            {
                sprite_index = s15_ZapperVert;
                offTimer = OFF_TIME;
                state = 1;
            }
            else
            {
                sprite_index = s15_ZapperHorz;
                offTimer = OFF_TIME;
                state = 0;
            }
        }
    }
    
    event_user(3);
}
