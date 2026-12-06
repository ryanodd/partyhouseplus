function scr41_DrawMaxWings(arg0, arg1)
{
    if (global.mmUpgrades[UP_WINGS])
    {
        if (!onGround)
            wingTimer++;
        else
            wingTimer = 0;
        
        draw_sprite_ext(s41_MaxWings, floor(wingTimer / 8) % 2, arg0, arg1, faceDirection, 1, 0, c_white, 1);
    }
}
