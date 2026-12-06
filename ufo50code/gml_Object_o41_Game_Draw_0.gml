var viewx = camera_get_view_x(view_get_camera(0));
var viewy = camera_get_view_y(view_get_camera(0));
scrSetFont(global.fontDefault);

if ((state == STATE_PLAY || state == STATE_INVENTORY) && room != rm41_RegularEnding && !timeReversed)
{
    yPos = 8;
    var hpHalf;
    
    if ((global.mmHP - floor(global.mmHP)) >= 0.5)
        hpHalf = true;
    else
        hpHalf = false;
    
    var hpMaxHalf;
    
    if ((global.mmHPmax - floor(global.mmHPmax)) >= 0.5)
        hpMaxHalf = true;
    else
        hpMaxHalf = false;
    
    if (eventTracker[EVENT_FIRST_DAMAGE])
    {
        var i;
        
        for (i = 0; i < floor(global.mmHPmax); i++)
        {
            if (i < 5)
                draw_sprite(s41_HUDElements, 3, ((viewx + 384) - 48) + (8 * i), viewy + 8);
            else
                draw_sprite(s41_HUDElements, 3, ((viewx + 384) - 48) + (8 * (i - 5)), viewy + 16);
        }
        
        if (hpMaxHalf)
        {
            if (i < 5)
                draw_sprite(s41_HUDElements, 8, ((viewx + 384) - 48) + (8 * i), viewy + 8);
            else
                draw_sprite(s41_HUDElements, 8, ((viewx + 384) - 48) + (8 * (i - 5)), viewy + 16);
        }
        
        for (i = 0; i < floor(global.mmHP); i++)
        {
            if (i < 5)
                draw_sprite(s41_HUDElements, 4, ((viewx + 384) - 48) + (8 * i), viewy + 8);
            else
                draw_sprite(s41_HUDElements, 4, ((viewx + 384) - 48) + (8 * (i - 5)), viewy + 16);
        }
        
        if (hpHalf)
        {
            if (i < 5)
                draw_sprite(s41_HUDElements, 9, ((viewx + 384) - 48) + (8 * i), viewy + 8);
            else
                draw_sprite(s41_HUDElements, 9, ((viewx + 384) - 48) + (8 * (i - 5)), viewy + 16);
        }
        
        if (global.mmHPmax > 5)
            yPos += 16;
        else
            yPos += 8;
    }
    
    if (global.mmThrowPower > 0)
    {
        draw_sprite(s41_HUDElements, 5, (viewx + 384) - 48, viewy + yPos);
        
        for (var i = 0; i <= 7; i++)
            draw_sprite(s41_HUDElements, 7, ((viewx + 384) - 40) + (4 * i), viewy + yPos);
        
        for (var i = 0; i <= (global.mmThrowPower - 1); i++)
            draw_sprite(s41_HUDElements, 6, ((viewx + 384) - 40) + (4 * i), viewy + yPos);
        
        yPos += 8;
    }
    
    if (global.mmStars > 0)
    {
        draw_sprite(s41_HUDElements, 1, (viewx + 384) - 48, viewy + yPos);
        draw_set_color(c_white);
        
        if (global.mmStars < 10)
            draw_text((viewx + 384) - 40, viewy + yPos, "000" + string(global.mmStars));
        else if (global.mmStars < 100)
            draw_text((viewx + 384) - 40, viewy + yPos, "00" + string(global.mmStars));
        else if (global.mmStars < 1000)
            draw_text((viewx + 384) - 40, viewy + yPos, "0" + string(global.mmStars));
        else
            draw_text((viewx + 384) - 40, viewy + yPos, string(global.mmStars));
    }
    
    with (o41_Mini)
    {
        if (global.mmStoreObj[0].on)
        {
            draw_set_color(c_black);
            draw_rectangle(viewx + 8, viewy + 8, viewx + 23, viewy + 23, false);
            
            if (global.mmStoreObj[0].sprite)
                draw_sprite_part(global.mmStoreObj[0].sprite, global.mmStoreObj[0].image, global.mmStoreObj[0].iconLeft, global.mmStoreObj[0].iconTop, 14, 14, viewx + 9, viewy + 9);
        }
        
        if (global.mmStoreObj[1].on)
        {
            draw_set_color(c_black);
            draw_rectangle(viewx + 32, viewy + 8, viewx + 47, viewy + 23, false);
            
            if (global.mmStoreObj[1].sprite)
                draw_sprite_part(global.mmStoreObj[1].sprite, global.mmStoreObj[1].image, global.mmStoreObj[1].iconLeft, global.mmStoreObj[1].iconTop, 14, 14, viewx + 33, viewy + 9);
        }
    }
    
    if (state == STATE_INVENTORY)
    {
        draw_set_alpha(0.5);
        scrFillScreen(0);
        draw_set_alpha(1);
    }
    
    if (showInventory)
    {
        draw_set_color(c_white);
        draw_rectangle(56, 12, 328, 36, true);
        draw_text_bg(64, 8, scrString("inventory_name"), 0, 8, 8, false);
        
        for (var i = 0; i < UP_NUM_VISIBLE_UPGRADES; i++)
        {
            if (global.mmUpgrades[i])
            {
                draw_sprite(s41_Upgrade, (UP_IMAGES[i] + global.mmUpgrades[i]) - 1, 64 + (i * 16), 16);
                
                if (state == STATE_INVENTORY && inventoryX == i)
                {
                    if ((floor(timer / 8) % 2) == 0)
                        draw_sprite(s41_InventorySelector, 0, 64 + (i * 16), 16);
                    
                    draw_sprite(s41_DialogueBox, 0, viewx + 80, viewy + 40);
                    draw_text_ext(viewx + 96, viewy + 48, scrStringVal(UP_STRING[i] + string(global.mmUpgrades[i]), UP_LEVELS[i]), 16, 192);
                    draw_set_color(global.palette[3]);
                    scrDrawTextInput(viewx + 96, viewy + 96, scrString(UP_STRING[i] + "input"), 0, 0, false);
                }
            }
        }
        
        if (state == STATE_INVENTORY)
        {
            draw_set_color(c_white);
            draw_text_bg(296, 8, string(global.mmUpgrades[inventoryX]) + "/" + string(UP_LEVELS[inventoryX]), 0, 8, 8, false);
        }
    }
}

if (state == STATE_CUTSCENE)
{
    scrSetFont(global.fontDefault);
    draw_set_color(messageColor);
    var msg = scrMessageWrite(3);
    
    if (msg != "")
    {
        if (cutGivingPermission)
        {
            draw_sprite(s41_DialogueBox, 3, viewx + 80, viewy + 8);
            draw_text_ext(viewx + 96, viewy + 24, msg, 16, 192);
            
            if (subState == 5)
            {
                scrStringDraw(viewx + 104, viewy + 56, "no");
                scrStringDraw(viewx + 200, viewy + 56, "yes");
                
                if ((floor(timer / 8) % 2) == 0)
                {
                    if (permX == 0)
                        draw_sprite(s41_Selector, 0, viewx + 96, viewy + 56);
                    else
                        draw_sprite(s41_Selector, 0, viewx + 192, viewy + 56);
                }
            }
            
            if (global.mmStars > 0)
            {
                yPos = 8;
                draw_sprite(s41_HUDElements, 1, (viewx + 384) - 48, viewy + yPos);
                draw_set_color(c_white);
                
                if (global.mmStars < 10)
                    draw_text((viewx + 384) - 40, viewy + yPos, "000" + string(global.mmStars));
                else if (global.mmStars < 100)
                    draw_text((viewx + 384) - 40, viewy + yPos, "00" + string(global.mmStars));
                else if (global.mmStars < 1000)
                    draw_text((viewx + 384) - 40, viewy + yPos, "0" + string(global.mmStars));
                else
                    draw_text((viewx + 384) - 40, viewy + yPos, string(global.mmStars));
            }
        }
        else if (cutBuyingStuff)
        {
            draw_sprite(s41_DialogueBox, 3, viewx + 80, viewy + 8);
            
            if (subState == 7)
            {
                if (buyX > 0)
                    draw_text_centered(viewx + 192, viewy + 16, global.mmNPC.buyName[buyX - 1], 8);
                
                if (global.language != global.LANG_JAPANESE)
                    scrStringDraw(viewx + 96, viewy + 48, "no");
                else
                    draw_text(viewx + 96, viewy + 48, scrStringManual("menu_item_quit", 0));
                
                for (var i = 0; i < 3; i++)
                {
                    if (verify(global.mmNPC))
                    {
                        if (global.mmNPC.buyObject[i] != -4)
                        {
                            var buyImage;
                            
                            if (global.mmNPC.buySubType[i] != -4)
                                buyImage = (UP_IMAGES[global.mmNPC.buySubType[i]] + global.mmNPC.buyLevel[i]) - 1;
                            else
                                buyImage = 0;
                            
                            if (global.mmNPC.buyObject[i] != o41_Axe)
                                draw_sprite(global.mmNPC.buySprite[i], buyImage, viewx + 152 + (56 * i), viewy + 32);
                            else
                                draw_sprite(global.mmNPC.buySprite[i], buyImage, viewx + 160 + (56 * i), viewy + 32);
                            
                            var priceString;
                            
                            if (global.mmNPC.buyPrice[i] < 10)
                                priceString = " *" + string(global.mmNPC.buyPrice[i]) + " ";
                            else if (global.mmNPC.buyPrice[i] < 100)
                                priceString = "*" + string(global.mmNPC.buyPrice[i]) + " ";
                            else
                                priceString = "*" + string(global.mmNPC.buyPrice[i]);
                            
                            draw_text_with_sprites(viewx + 144 + (56 * i), viewy + 48, priceString, s41_HUDElements, 1, -1, -1);
                        }
                    }
                }
                
                if ((floor(timer / 8) % 2) == 0)
                    draw_sprite(s41_Selector, 1, viewx + 96 + (56 * buyX), viewy + 56);
            }
            
            if (global.mmStars > 0)
            {
                yPos = 8;
                draw_sprite(s41_HUDElements, 1, (viewx + 384) - 48, viewy + yPos);
                draw_set_color(c_white);
                
                if (global.mmStars < 10)
                    draw_text((viewx + 384) - 40, viewy + yPos, "000" + string(global.mmStars));
                else if (global.mmStars < 100)
                    draw_text((viewx + 384) - 40, viewy + yPos, "00" + string(global.mmStars));
                else if (global.mmStars < 1000)
                    draw_text((viewx + 384) - 40, viewy + yPos, "0" + string(global.mmStars));
                else
                    draw_text((viewx + 384) - 40, viewy + yPos, string(global.mmStars));
            }
        }
        else if (blackScreen)
        {
            if (textMessagePos >= textMessageLength && (floor(timer / 8) % 2) == 0)
                draw_sprite(s41_DialogueBox, 2, viewx + 80, viewy + 64);
            
            draw_text_ext(viewx + 96, viewy + 80, msg, 16, 192);
        }
        else if (!cutGivingPermission)
        {
            if (textMessagePos < textMessageLength)
                draw_sprite(s41_DialogueBox, 0, viewx + 80, viewy + 8);
            else
                draw_sprite(s41_DialogueBox, floor(timer / 8) % 2, viewx + 80, viewy + 8);
            
            draw_text_ext(viewx + 96, viewy + 16, msg, 16, 192);
            
            if (verify(global.mmNPC))
            {
                if (textMessagePos >= textMessageLength && global.mmNPC.category == CAT_ITEM && global.mmNPC.subType != -4)
                {
                    draw_set_color(global.palette[2]);
                    scrDrawTextInput(viewx + 96, viewy + 64, scrString(UP_STRING[global.mmNPC.subType] + "input"), 0, 0, false);
                }
            }
        }
    }
}

if (state == STATE_ENDING)
{
    if (!timeReversed)
        draw_sprite(s41_Ending, endingImage, viewx + 96, viewy + 32);
    else
        draw_sprite(s41_EndingCherry, endingImage, viewx + 96, viewy + 32);
    
    draw_set_color(c_white);
    scrSetFont(global.fontTall);
    draw_text(viewx, viewy + 180, scrMessageWrite(8));
    
    if (endingImage == 2)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontDefault);
        draw_sprite(s41_HUDElements, 1, (viewx + 384) - 48, viewy + 8);
        draw_text((viewx + 384) - 40, viewy + 8, string(global.mmStars));
        var clockString;
        
        if (clockHour <= 12)
            clockString = string(clockHour) + ":";
        else
            clockString = string(12 - clockHour) + ":";
        
        if (clockMin < 10)
            clockString += ("0" + string(clockMin));
        else
            clockString += string(clockMin);
        
        if (COMPLEX_TIME)
        {
            if (clockSec >= 10)
                clockString += ("." + string(clockSec));
            else
                clockString += (".0" + string(clockSec));
        }
        
        if (global.language != global.LANG_JAPANESE)
        {
            if (clockHour < 12)
                clockString += " PM";
            else
                clockString += " AM";
        }
        else if (clockHour < 12)
        {
            clockString = "ごご" + clockString;
        }
        else
        {
            clockString = "ごぜん" + clockString;
        }
        
        if (!timeReversed)
        {
            draw_text(viewx + 8, viewy + 8, clockString);
        }
        else
        {
            scrStringDraw(viewx + 8, viewy + 8, "won_at");
            draw_text(viewx + 8, viewy + 16, clockString);
        }
    }
}

with (o41_Mini)
{
    if (debugSpy && room == rm41_Small)
        scrPrintValues(string(other.fullStarCount));
}
