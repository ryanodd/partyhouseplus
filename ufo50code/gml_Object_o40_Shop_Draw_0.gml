if (state == 2)
{
    scrDrawMenuBorder(xx, yy, 128, 32);
    scrDrawMenuBorder(xx, yy + 32, 128, 64);
    
    if (shopNum < 2)
    {
        var str = scrStringSplit("shop_dialogue", 14, 2);
        draw_text(xx + 8, yy + 8, str[0]);
        draw_text(xx + 8, yy + 16, str[1]);
    }
    else
    {
        draw_text(xx + 8, yy + 8, "...");
    }
    
    for (var i = 0; i < itemCount; i++)
    {
        var yD = yy + 40 + (8 * i);
        draw_text(xx + 8, yD, itemString[i]);
        draw_text(xx + 96, yD, itemPString[i]);
    }
    
    draw_text(xx + 8, yy + 80, scrStringLimit("exit", 14));
    
    if (selCurr < itemCount)
        draw_sprite(s40_TextCursor, 0, xx, yy + 40 + (8 * selCurr));
    else
        draw_sprite(s40_TextCursor, 0, xx, yy + 80);
}
else if (state == 3)
{
    scrDrawMenuBorder(xx, yy, 128, 96);
    
    for (var i = 0; i < 10; i++)
    {
        var yD = yy + 8 + (8 * i);
        draw_text(xx + 8, yD, hintString[i]);
    }
}
