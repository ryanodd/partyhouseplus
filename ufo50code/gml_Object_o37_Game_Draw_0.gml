if (!verify(oGame))
    exit;

var vx = camera_get_view_x(view_get_camera(0));
var vy = camera_get_view_y(view_get_camera(0));
ty = 16;
n = 0;

if (state >= 1000)
    exit;

if (state == -1)
{
    if (substate == 0)
    {
        scrSetFont(global.fontTall);
        scrDrawTextCenteredPoint(scrString("one_day"), vx + 192, vy + 160 + 32, 8);
        scrSetFont(global.fontDefault);
    }
    
    if (skipCount > 60)
        draw_sprite(sDCutSkip, 3, (vx + 384) - 32, (vy + 216) - 8);
    else if (skipCount > 40)
        draw_sprite(sDCutSkip, 2, (vx + 384) - 32, (vy + 216) - 8);
    else if (skipCount > 20)
        draw_sprite(sDCutSkip, 1, (vx + 384) - 32, (vy + 216) - 8);
    else if (skipCount > 10)
        draw_sprite(sDCutSkip, 0, (vx + 384) - 32, (vy + 216) - 8);
}
else if (state == 2)
{
    viewx = camera_get_view_x(view_get_camera(0));
    viewy = camera_get_view_y(view_get_camera(0));
    scrDrawMenuBorder(viewx + 8, viewy + 64, 80, 144);
    scrDrawMenuBorder(viewx + 32 + 64, viewy + 64, 280, 144);
    tx = 112;
    ty = 104;
    draw_sprite(s37_MoonIngot, 0, viewx + tx + 104 + 24, (viewy + ty) - 16);
    draw_sprite(s37_Science, 0, viewx + tx + 104 + 24 + 48, (viewy + ty) - 16);
    draw_sprite(s37_Silk, 0, viewx + tx + 104 + 24 + 96, (viewy + ty) - 16);
    
    for (i = 0; i < shopItemsMax; i++)
    {
        if (shopBought[i] == 0)
        {
            draw_text(viewx + tx, viewy + ty + (16 * i), string(shopItems[i]));
        }
        else
        {
            draw_set_colour(#707070);
            draw_text(viewx + tx, viewy + ty + (16 * i), scrString("bought"));
            draw_set_colour(c_white);
        }
        
        if (shopItems[i] != "" && shopBought[i] == 0)
        {
            n1 = 0;
            n2 = 0;
            n3 = 0;
            
            if (i == 0)
            {
                n1 = 150;
            }
            else if (i == 1)
            {
                n2 = 100;
            }
            else if (i == 2)
            {
                n1 = 200;
                n3 = 150;
            }
            else if (i == 3)
            {
                n1 = 100;
                n2 = 300;
                n3 = 100;
            }
            else if (i == 4)
            {
                n2 = 500;
                n3 = 200;
            }
            else if (i == 5)
            {
                n1 = 1000;
                n2 = 1000;
            }
            
            if (n1 > 0)
                draw_text(viewx + tx + 120, viewy + ty + (16 * i), string(n1));
            
            if (n2 > 0)
                draw_text(viewx + tx + 120 + 48, viewy + ty + (16 * i), string(n2));
            
            if (n3 > 0)
                draw_text(viewx + tx + 120 + 96, viewy + ty + (16 * i), string(n3));
        }
    }
    
    scrDrawMenuBorder(viewx + 8, viewy + 8, 368, 48);
    
    if (msg == 0)
    {
        scrStringDrawWrap(viewx + 24, viewy + 20, "already_bought_this", 16, 336);
    }
    else if (msg == 1)
    {
        if (lastBought == 0)
            scrStringDrawWrap(viewx + 24, viewy + 20, "lumin_bought_metal_yoyo", 16, 336);
        else if (lastBought == 1)
            scrStringDrawWrap(viewx + 24, viewy + 20, "lumin_bought_fertilizer", 16, 336);
        else if (lastBought == 2)
            scrStringDrawWrap(viewx + 24, viewy + 20, "lumin_bought_big_silos", 16, 336);
        else if (lastBought == 3)
            scrStringDrawWrap(viewx + 24, viewy + 20, "lumin_bought_stamin_pill", 16, 336);
        else if (lastBought == 4)
            scrStringDrawWrap(viewx + 24, viewy + 20, "lumin_bought_wizard_yoyo", 16, 336);
        else if (lastBought == 5)
            scrStringDrawWrap(viewx + 24, viewy + 20, "lumin_bought_ship_fuel", 16, 336);
        else
            scrStringDrawWrap(viewx + 24, viewy + 20, "thank_you_for_supporting_science", 16, 336);
    }
    else if (msg == 2)
    {
        scrStringDrawWrap(viewx + 24, viewy + 20, "not_enough_resources", 16, 336);
    }
    else
    {
        scrStringDrawWrap(viewx + 24, viewy + 20, "look_at_all_this_science", 16, 336);
    }
    
    tx = 84;
    ty = 101;
    
    if (!shopInputTimer)
        draw_sprite(s37_Hand, 0, viewx + tx, viewy + ty + (16 * sel));
}

if (instance_exists(oPlayer) && oPlayer.hp > 0 && !oGame.fadeOut && !oGame.fadeIn && drawResourceCount == 0)
{
    if (room == rm37_Incremental2)
    {
        tx = 30;
        
        if (instance_exists(oTextBox) || instance_exists(oTextBoxAfter))
            ty += 64;
        
        if (tDrops > 0)
        {
            draw_sprite(s37_MoonShard, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            draw_text(camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), string(tDrops));
            n += 1;
        }
        
        if (tIngots > 0)
        {
            draw_sprite(s37_MoonIngot, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            draw_text(camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), string(tIngots));
            n += 1;
        }
        
        if (tMeat > 0)
        {
            draw_sprite(s37_Meat, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            draw_text(camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), string(tMeat));
            n += 1;
        }
        
        if (tScience > 0)
        {
            draw_sprite(s37_Science, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            draw_text(camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), string(tScience));
            n += 1;
        }
        
        if (tSilk > 0)
        {
            draw_sprite(s37_Silk, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            draw_text(camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), string(tSilk));
            n += 1;
        }
        
        if (tTokens > 0)
        {
            draw_sprite(s37_Token, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            draw_text(camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), string(tTokens));
            n += 1;
        }
        
        if (tGear > 0)
        {
            draw_sprite(s37_GearSmall, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            n += 1;
        }
        
        if (tShipPart1 > 0)
        {
            draw_sprite(s37_ShipPartsSmall, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            n += 1;
        }
        
        if (tShipPart2 > 0)
        {
            draw_sprite(s37_ShipPartsSmall, 1, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            n += 1;
        }
        
        if (tShipPart3 > 0)
        {
            draw_sprite(s37_ShipPartsSmall, 2, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            n += 1;
        }
        
        if (tLetter > 0)
        {
            draw_sprite(s37_iLetter, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            n += 1;
        }
        
        if (tGun > 0 || gun > 0)
        {
            draw_sprite(s37_iGunIcon, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            scrFontDefault();
            scrDrawTextInput(camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), "[2]", 0, 0, 0);
            n += 1;
        }
        
        if (tGold > 0)
        {
            draw_sprite(s37_iGoldIcon, 0, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            n += 1;
        }
    }
    else
    {
        tx = 16;
        
        if (state == 2)
        {
            tx = 24;
            ty = 80;
        }
        else if (instance_exists(oTextBox) || instance_exists(oTextBoxAfter))
        {
            ty += 64;
        }
        
        if (drops > 0)
        {
            draw_sprite(s37_MoonShard, 0, camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            
            if (drops >= dropsMax)
                draw_set_colour(#FE626E);
            
            draw_text(camera_get_view_x(view_get_camera(0)) + tx + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), string(drops));
            
            if (drops >= dropsMax)
                draw_set_colour(c_white);
            
            n += 1;
        }
        
        if (ingots > 0)
        {
            draw_sprite(s37_MoonIngot, 0, camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            
            if (ingots >= ingotsMax)
                draw_set_colour(#FE626E);
            
            draw_text(camera_get_view_x(view_get_camera(0)) + tx + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), string(ingots));
            
            if (ingots >= ingotsMax)
                draw_set_colour(c_white);
            
            n += 1;
        }
        
        if (meat > 0)
        {
            draw_sprite(s37_Meat, 0, camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            
            if (meat >= meatMax)
                draw_set_colour(#FE626E);
            
            draw_text(camera_get_view_x(view_get_camera(0)) + tx + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), string(meat));
            
            if (meat >= meatMax)
                draw_set_colour(c_white);
            
            n += 1;
        }
        
        if (science > 0)
        {
            draw_sprite(s37_Science, 0, camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            
            if (science >= scienceMax)
                draw_set_colour(#FE626E);
            
            draw_text(camera_get_view_x(view_get_camera(0)) + tx + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), string(science));
            
            if (science >= scienceMax)
                draw_set_colour(c_white);
            
            n += 1;
        }
        
        if (silk > 0)
        {
            draw_sprite(s37_Silk, 0, camera_get_view_x(view_get_camera(0)) + tx, camera_get_view_y(view_get_camera(0)) + ty + (16 * n) + 4);
            
            if (silk >= silkMax)
                draw_set_colour(#FE626E);
            
            draw_text(camera_get_view_x(view_get_camera(0)) + tx + 16, camera_get_view_y(view_get_camera(0)) + ty + (16 * n), string(silk));
            
            if (silk >= silkMax)
                draw_set_colour(c_white);
            
            n += 1;
        }
    }
}

if (room == rm37_Incremental2 && !oGame.fadeOut && !oGame.fadeIn)
{
    if (noAmmoCount > 0)
    {
        scrSetFont(global.fontTall);
        
        if (gun > 0 || tGun > 0)
            scrDrawTextCentered(scrString("need_moon_drops"), camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 16, 8, 384);
        else
            scrDrawTextCentered(scrString("nothing_here"), camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 16, 8, 384);
        
        scrSetFont(global.fontDefault);
    }
    else
    {
        if (meatTimeDisp >= meatTime)
        {
            meatTimeDisp = meatTime;
        }
        else
        {
            meatTimeDisp += 60;
            draw_sprite(s37_Energy, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 48);
        }
        
        secs = max(0, floor(meatTimeDisp / 60));
        scrSetFont(global.fontTallBG);
        scrDrawTextCentered(string(secs), camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 16, 8, 384);
        scrSetFont(global.fontDefault);
    }
}

if (verify(o37_Player))
{
    if (o37_Player.state >= 901)
    {
        scrFillScreen(0);
        
        if (o37_Player.state >= 901)
        {
            scrSetFont(global.fontTall);
            draw_set_color(c_white);
            draw_sprite(s37_Meat, 0, camera_get_view_x(view_get_camera(0)) + 152, camera_get_view_y(view_get_camera(0)) + 88);
            draw_set_halign(fa_right);
            draw_text(camera_get_view_x(view_get_camera(0)) + 136, camera_get_view_y(view_get_camera(0)) + 80, string(meatCount));
            draw_set_halign(fa_left);
            draw_sprite(s37_ConversionArrow, 0, camera_get_view_x(view_get_camera(0)) + 184, camera_get_view_y(view_get_camera(0)) + 88);
            draw_set_halign(fa_right);
            draw_text(camera_get_view_x(view_get_camera(0)) + 240, camera_get_view_y(view_get_camera(0)) + 80, string(totalSecsCount + secsCount));
            draw_set_halign(fa_left);
            scrSetFont(global.fontDefault);
            draw_text(camera_get_view_x(view_get_camera(0)) + 248, camera_get_view_y(view_get_camera(0)) + 88, "SECS");
        }
    }
}

exit;

if (debugDispOn)
{
    draw_text(vx, vy + 96, string(currArea) + ", NOZ:" + string(nozzloLoc));
    
    for (var _i = 0; _i < 7; _i++)
        draw_text(vx, vy + 96 + 8 + (_i * 8), "DUN" + string(_i) + ":" + string(dunLoc[_i]));
}
