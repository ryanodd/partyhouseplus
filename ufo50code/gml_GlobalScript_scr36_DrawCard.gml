function scr36_DrawCard(arg0, arg1, arg2, arg3, arg4)
{
    var dCard = arg0;
    var xCard = arg1;
    var yCard = arg2;
    var yOffset = arg3;
    
    if (!verify(dCard))
        exit;
    
    if (dCard.flickerTimer)
        draw_sprite(s36_Flicker, flicker8, arg1, arg2);
    
    draw_sprite(dCard.sprite_index, dCard.image_index, arg1, arg2 + yOffset);
    
    if (dCard.grayedOut)
    {
    }
    
    scrSetFont(global.fontDefault);
    
    if (dCard.popularity > 0)
    {
        draw_set_color(global.palette[3]);
        scr36_DrawTextBG(arg1 + 24, arg2 + 12, string(dCard.popularity), 0, false);
    }
    
    if (dCard.popularity < 0)
    {
        draw_sprite(s36_Icons, 6, arg1 + 23, arg2 + 11);
        draw_set_color(global.palette[3]);
        scr36_DrawTextBG(arg1 + 24, arg2 + 12, string(abs(dCard.popularity)), global.palette[17], false);
    }
    
    if (dCard.money > 0)
    {
        draw_set_color(global.palette[11]);
        scr36_DrawTextBG(arg1 + 24, arg2 + 24, string(dCard.money), 0, false);
    }
    
    if (dCard.money < 0)
    {
        draw_sprite(s36_Icons, 6, arg1 + 23, arg2 + 23);
        draw_set_color(global.palette[11]);
        scr36_DrawTextBG(arg1 + 24, arg2 + 24, string(abs(dCard.money)), global.palette[17], false);
    }
    
    if (dCard.peacekeeper == 1)
        draw_sprite(s36_Icons, 8, arg1, arg2);
    
    if (dCard.werewolf && !dCard.troublemaker)
        draw_sprite(s36_Icons, 30, arg1, arg2);
    
    if (dCard.bring > 0)
        draw_sprite(s36_Icons, 9, arg1, arg2);
    
    if (dCard.bounce)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 10, arg1, arg2);
    }
    
    if (dCard.reshuffle)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 17, arg1, arg2);
    }
    
    if (dCard.photo)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 2, arg1, arg2);
    }
    
    if (dCard.matchmaker)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 1, arg1, arg2);
    }
    
    if (dCard.peek)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 11, arg1, arg2);
    }
    
    if (dCard.reform)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 20, arg1, arg2);
    }
    
    if (dCard.refresh)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 31, arg1, arg2);
    }
    
    if (dCard.upgrade)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 23, arg1, arg2);
    }
    
    if (dCard.magicSwap)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 28, arg1, arg2);
    }
    
    if (dCard.entranceBonus)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 25, arg1, arg2);
    }
    
    if (dCard.troublePopBonus)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 26, arg1, arg2);
    }
    
    if (dCard.troubleMoneyBonus)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 27, arg1, arg2);
    }
    
    if (dCard.full)
        draw_sprite(s36_Icons, 12, arg1, arg2);
    
    if (dCard.dancer)
        draw_sprite(s36_Icons, 13, arg1, arg2);
    
    if (dCard.schoolpride)
        draw_sprite(s36_Icons, 18, arg1, arg2);
    
    if (dCard.introvert)
        draw_sprite(s36_Icons, 19, arg1, arg2);
    
    if (dCard.phone)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 15, arg1, arg2);
    }
    
    if (dCard.greet)
    {
        if (!dCard.flickerActionTimer || flicker8)
            draw_sprite(s36_Icons, 29, arg1, arg2);
    }
    
    if (dCard.troublemaker == 1)
        draw_sprite(s36_Icons, 7, arg1, arg2);
    
    if (dCard.prestige)
    {
        if (!dCard.prestigeLow)
            draw_sprite(s36_Icons, 16, arg1, arg2);
        else
            draw_sprite(s36_Icons, 24, arg1, arg2);
    }
    
    if (dCard.type == CHAR_EXPAND)
    {
        draw_set_color(c_white);
        
        if (capacity[cp] < 10)
            scr36_DrawTextBG(arg1 + 8, arg2 + 24, "0" + string(capacity[cp]), 0, false);
        else
            scr36_DrawTextBG(arg1 + 8, arg2 + 24, string(capacity[cp]), 0, false);
    }
}
