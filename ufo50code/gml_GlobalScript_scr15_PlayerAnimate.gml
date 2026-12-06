function scr15_PlayerAnimate()
{
    image_speed = 0.5;
    
    if (on_ground)
    {
        if (hspd != 0)
        {
            image_speed = 0.2;
            sprite_index = s15_Player1Walk;
        }
        else
        {
            sprite_index = s15_Player1Stand;
        }
    }
    else if (vspd != 0)
    {
        if (vspd < 0)
            sprite_index = s15_Player1Jump;
        else
            sprite_index = s15_Player1Fall;
    }
}
