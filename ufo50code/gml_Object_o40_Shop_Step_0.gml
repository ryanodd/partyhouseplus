if (!verify(o40_Mas))
    exit;

if (state == 1)
{
    if (t++ == 20)
    {
        t = 0;
        selCurr = 0;
        xx = camera_get_view_x(view_get_camera(0)) + 80;
        yy = camera_get_view_y(view_get_camera(0)) + 32;
        
        if (shopNum < 10)
        {
            if (shopNum == 0)
            {
                itemCount = 3;
                itemType[2] = 2;
                itemType[1] = 6;
                itemType[0] = 3;
                itemString[2] = scrStringLimit("pin", 10);
                itemString[1] = scrStringLimit("trash", 10);
                itemString[0] = scrStringLimit("umbrella", 10);
                itemPrice[2] = 200;
                itemPrice[1] = 50;
                itemPrice[0] = 100;
            }
            else if (shopNum == 1)
            {
                itemCount = 2;
                itemType[1] = 3;
                itemType[0] = 4;
                itemString[1] = scrStringLimit("umbrella", 10);
                itemString[0] = scrStringLimit("candy", 10);
                itemPrice[1] = 50;
                itemPrice[0] = 100;
            }
            else if (shopNum == 2)
            {
                itemCount = 1;
                itemType[0] = 9;
                itemString[0] = scrStringLimit("egg", 10);
                itemPrice[0] = 100;
            }
            
            if (shopNum < 2)
            {
                for (var i = 0; i < itemCount; i++)
                {
                    if (o40_Mas.itemBank[itemType[i]] == 0)
                    {
                        itemPString[i] = string_format(itemPrice[i], 3, 0);
                        itemPString[i] = string_replace_all(itemPString[i], " ", "0");
                    }
                    else
                    {
                        itemPString[i] = "---";
                    }
                }
            }
            else if (o40_Mas.life < 6)
            {
                itemPString[0] = string_format(itemPrice[0], 3, 0);
                itemPString[0] = string_replace_all(itemPString[0], " ", "0");
            }
            else
            {
                itemPString[0] = "---";
            }
            
            state = 2;
        }
        else
        {
            if (shopNum == 10)
            {
                hintString = false;
                hintString = scrStringSplit("hint_a", 14, 10);
            }
            else if (shopNum == 11)
            {
                hintString = false;
                hintString = scrStringSplit("hint_b", 14, 10);
            }
            else if (shopNum == 12)
            {
                hintString = false;
                hintString = scrStringSplit("hint_c", 14, 10);
            }
            else if (shopNum == 13)
            {
                hintString = false;
                hintString = scrStringSplit("hint_d", 14, 10);
            }
            else if (shopNum == 14)
            {
                hintString = false;
                hintString = scrStringSplit("hint_e", 14, 10);
            }
            
            state = 3;
        }
    }
}
else if (state == 2)
{
    scrGetInput(0);
    
    if (pressUp)
    {
        scrSfx(sfx_navi02, 70);
        
        if (selCurr > 0)
            selCurr--;
        else
            selCurr = itemCount;
    }
    else if (pressDown)
    {
        scrSfx(sfx_navi02, 70);
        
        if (selCurr < itemCount)
            selCurr++;
        else
            selCurr = 0;
    }
    
    if (fire2pressed)
    {
        if (selCurr < itemCount)
        {
            if (shopNum < 2)
            {
                if (o40_Mas.points >= itemPrice[selCurr] && o40_Mas.itemBank[itemType[selCurr]] == 0)
                {
                    scrSfx(sfx_select03, 71);
                    scr40_Item(itemType[selCurr]);
                    o40_Mas.points -= itemPrice[selCurr];
                    itemPString[selCurr] = "---";
                }
                else
                {
                    scrSfx(sfx_nope00, 71);
                }
            }
            else if (o40_Mas.points >= itemPrice[selCurr] && o40_Mas.life < 6)
            {
                scrSfx(sfx_select03, 71);
                o40_Mas.life++;
                o40_Mas.points -= itemPrice[selCurr];
                
                if (o40_Mas.life == 6)
                    itemPString[selCurr] = "---";
            }
            else
            {
                scrSfx(sfx_nope00, 71);
            }
        }
        else if (instance_exists(oPlayer))
        {
            oPlayer.state = 0;
            state = 10;
        }
    }
}
else if (state == 3)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        if (instance_exists(oPlayer))
        {
            oPlayer.state = 0;
            state = 10;
        }
    }
}
else if (state == 10)
{
    if (!place_meeting(x, y, oPlayer))
        state = 0;
}
