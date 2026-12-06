if (instance_exists(o45__pEngle) && !instance_exists(oTextBox) && o45__pEngle.eng_intro >= 100 && o45__Game.state == 2)
{
    with (o45__pEngle)
    {
        if (sprite_index == s45_pEngleRoll || sprite_index == s45_pEngleDead || sprite_index == s45_pEngleDie || sprite_index == s45_pEngleStandUp)
            exit;
    }
    
    with (o45_eManiyak)
    {
        if (state == -1)
            exit;
    }
    
    if (o45__pEngle.crossCount > 0)
        draw_sprite(sprite_index, 0, x, y);
    else
        draw_self();
}
