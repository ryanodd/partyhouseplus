scrSetFont(global.fontGrimstone);
viewx = camera_get_view_x(view_get_camera(0));
viewy = camera_get_view_y(view_get_camera(0));
viewyBot = viewy + 216;

if (sprite_index == sFadeBlack)
{
    if (state == GAMESTATE_BATTLE)
    {
        scrDrawMenuBorder(viewx + 8, viewyBot - 48, 368, 48);
        
        if (substate == GAMESTATE_BATTLE_SELECT_ACTION || substate == GAMESTATE_BATTLE_GET_NEXT_PLAYER)
        {
            if (currPlayer < numPlayers)
            {
                if (battleParty[currPlayer].reload)
                    draw_text(viewx + 30, (viewyBot - 44) + 8, scrString("battle_menu_01"));
                else
                    draw_text(viewx + 30, (viewyBot - 44) + 8, scrString("battle_menu_02"));
                
                draw_text(viewx + 30, (viewyBot - 44) + 24, scrString("battle_menu_03"));
            }
        }
        else if (substate == GAMESTATE_BATTLE_SELECT_TARGET_ENEMY)
        {
            draw_text(viewx + 22, (viewyBot - 44) + 8, scrString("battle_attack_who"));
        }
        else if (substate == GAMESTATE_BATTLE_PLAYER_ITEM_SELECT_TARGET_PLAYER)
        {
            draw_text(viewx + 22, (viewyBot - 44) + 8, scrString("battle_heal_who"));
        }
        else if (substate == GAMESTATE_BATTLE_REFLEX_GAME)
        {
            draw_sprite(s12_skillIcon, 0, viewx + 45, viewyBot - 24);
            draw_rectangle(viewx + 64, viewyBot - 26, viewx + 64 + 256 + 32, viewyBot - 22, false);
        }
        else if (substate == GAMESTATE_BATTLE_PLAYER_SKILL_SELECT_TARGET_ENEMY)
        {
            if (party[currPlayer].skill == "BRIBE")
                draw_text(viewx + 22, (viewyBot - 44) + 8, scrString("battle_bribe_who") + string(o12__Game.teeth));
            else
                draw_text(viewx + 22, (viewyBot - 44) + 8, scrStringVal("battle_skill_which_enemy", scr12_SkillGetName(party[currPlayer].skill)));
        }
        else if (substate == GAMESTATE_BATTLE_PLAYER_SKILL_SELECT_TARGET_PLAYER)
        {
            draw_text(viewx + 22, (viewyBot - 44) + 8, scrStringVal("battle_skill_who", scr12_SkillGetName(party[currPlayer].skill)));
        }
        
        for (j = 0; j < numPlayers; j++)
        {
            tx = viewx;
            ty = viewy + 8 + (40 * j);
            
            if (party[j] != -4)
            {
                scrDrawMenuBorder(tx, ty, 64, 40);
                draw_text(tx + 8, ty, party[j].name);
                draw_text(tx + 12, (ty - 4) + 16, scrString("stat_hp_short") + " " + string(party[j].hp));
                draw_text(tx + 12, (ty - 4) + 16 + 8, scrString("stat_sp_short") + " " + string(party[j].sp));
            }
        }
        
        if (substate == GAMESTATE_BATTLE_PLAYER_SELECT_SKILL)
        {
            scrDrawMenuBorder(viewx + 8 + 64 + 192, viewy + 8, 112, 184);
            
            for (i = 0; i < 10; i++)
            {
                if (party[currPlayer].skills[i] != "")
                {
                    n = scr12_SkillGetCost(party[currPlayer].skills[i]);
                    
                    if (party[currPlayer].skills[i] == "FORAGE")
                        draw_set_colour(#202040);
                    else if (party[currPlayer].skills[i] == "MINE")
                        draw_set_colour(#202040);
                    else if (party[currPlayer].skills[i] == "CAMO")
                        draw_set_colour(#202040);
                    else if (n <= party[currPlayer].sp)
                        draw_set_colour(c_white);
                    else
                        draw_set_colour(#202040);
                    
                    draw_text(viewx + 8 + 64 + 192 + 16, viewy + 24 + (16 * i), scr12_SkillGetName(party[currPlayer].skills[i]));
                    draw_text(viewx + 8 + 64 + 192 + 16 + 64, viewy + 24 + (16 * i), string(n));
                }
            }
            
            draw_sprite(s12_Hand, 0, viewx + 62 + 192, viewy + 22 + (16 * sel));
        }
        else if (substate == 400)
        {
            scrDrawMenuBorder(viewx + 8 + 64 + 192, viewy + 8, 112, 200);
            
            for (i = 0; i < 10; i++)
            {
                j = i + (10 * invPage);
                invType = scr12_ItemCheckType(inv[j]);
                
                if (invType == "ITEM_HEAL" || invType == "ITEM_ATTACK")
                    draw_set_colour(c_white);
                else
                    draw_set_colour(#202040);
                
                draw_text(viewx + 8 + 64 + 192 + 16, viewy + 24 + (16 * i), scr12_ItemGetName(inv[j]));
            }
            
            draw_set_colour(c_white);
            
            if (invPage == 0)
                draw_text(viewx + 8 + 64 + 192 + 16, viewy + 24 + 160, scrString("menu_nextpage"));
            else
                draw_text(viewx + 8 + 64 + 192 + 16, viewy + 24 + 160, scrString("menu_prevpage"));
            
            draw_sprite(s12_Hand, 0, viewx + 62 + 192, viewy + 22 + (16 * sel));
        }
    }
}

if (state == GAMESTATE_MENU && substate != 15 && substate != 16 && substate != 17 && substate != 18 && substate != 19)
{
    if (story >= 20 && scr12_RidingHorses(true) && instance_place(x, y, obj_floor))
    {
        scrDrawMenuBorder(viewx + 8, viewy + 8, 64, 80);
    }
    else if (story >= 22 && room == rm12_CowboysMap)
    {
        scrDrawMenuBorder(viewx + 8, viewy + 8, 64, 112);
        
        if (substate == 0)
            draw_set_colour(c_white);
        else
            draw_set_colour(global.palette[29]);
        
        draw_text(viewx + 20, viewy + 4 + 96, scrString("menu_mount"));
    }
    else if (rideHorse > 0 && room == rm12_CowboysMap)
    {
        scrDrawMenuBorder(viewx + 8, viewy + 8, 64, 112);
        
        if (substate == 0)
            draw_set_colour(c_white);
        else
            draw_set_colour(global.palette[29]);
        
        draw_text(viewx + 20, viewy + 4 + 96, scrString("menu_mount"));
    }
    else
    {
        scrDrawMenuBorder(viewx + 8, viewy + 8, 64, 96);
    }
    
    if (substate == 0 || substate == 1 || substate == 11 || substate == 12 || substate == 13 || substate == 14 || substate == 15)
        draw_set_colour(c_white);
    else
        draw_set_colour(global.palette[29]);
    
    draw_text(viewx + 20, viewy + 4 + 16, scrString("menu_item"));
    
    if (substate == 0 || substate == 2 || substate == 21 || substate == 22 || substate == 23)
        draw_set_colour(c_white);
    else
        draw_set_colour(global.palette[29]);
    
    draw_text(viewx + 20, viewy + 4 + 32, scrString("menu_skill"));
    
    if (substate == 0 || substate == 3 || substate == 31 || substate == 32 || substate == 33)
        draw_set_colour(c_white);
    else
        draw_set_colour(global.palette[29]);
    
    draw_text(viewx + 20, viewy + 4 + 48, scrString("menu_equip"));
    
    if (substate == 0 || substate == 4 || substate == 41)
        draw_set_colour(c_white);
    else
        draw_set_colour(global.palette[29]);
    
    draw_text(viewx + 20, viewy + 4 + 64, scrString("menu_stats"));
    
    if (substate == 0 || substate == 5 || substate == 51)
        draw_set_colour(c_white);
    else
        draw_set_colour(global.palette[29]);
    
    draw_text(viewx + 20, viewy + 4 + 80, scrString("menu_order"));
    draw_set_colour(c_white);
    
    if (substate == 0)
    {
        scrDrawMenuBorder(viewx + 8 + 64 + 192, viewy + 184, 112, 32);
        draw_text(viewx + 8 + 64 + 192 + 16, viewy + 184 + 12, string(teeth) + " " + MONEY_SYMBOL);
    }
    
    if (substate == 1 || substate == 11 || substate == 12 || substate == 13 || substate == 14 || substate == 15 || substate == 3 || substate == 31 || substate == 32 || substate == 33 || substate == 4 || substate == 5 || substate == 51)
        scrDrawMenuBorder(viewx + 8 + 64, viewy, 192, 216);
    
    if (substate == 1 || substate == 11 || substate == 12 || substate == 13 || substate == 14 || substate == 15 || substate == 3 || substate == 31 || substate == 32 || substate == 33)
    {
        scrDrawMenuBorder(viewx + 8 + 64 + 192, viewy + 8, 112, 200);
        
        for (i = 0; i < 10; i++)
        {
            j = i + (10 * invPage);
            
            if (miscCount == 0 && (substate == 11 || substate == 12 || substate == 13 || substate == 14 || substate == 15))
            {
                var _invType = scr12_ItemCheckType(inv[j]);
                
                if (_invType == "ITEM_HEAL" || _invType == "ITEM_UPGRADE" || (room == rm12_CowboysMap && _invType == "ITEM_SLEEP") || inv[j] == "FEATHER" || inv[j] == "SALT")
                    draw_set_colour(c_white);
                else
                    draw_set_colour(global.palette[29]);
            }
            else if (miscCount == 1 && (substate == 11 || substate == 14))
            {
                var _invType = scr12_ItemCheckType(inv[j]);
                
                if (_invType != "ITEM_PLOT")
                    draw_set_colour(c_white);
                else
                    draw_set_colour(global.palette[29]);
            }
            else if (substate == 3)
            {
                scr12_ItemCheckType(inv[j]);
                
                if (isWeapon || isNecklace || isArmor || isShoes)
                {
                    if (scr12_ItemCanEquip(party[sel], inv[j]))
                        draw_set_colour(c_white);
                    else
                        draw_set_colour(global.palette[29]);
                }
                else
                {
                    draw_set_colour(global.palette[29]);
                }
            }
            else if (substate == 31 || substate == 32 || substate == 33)
            {
                if (scr12_ItemCanEquip(party[currPlayer], inv[j]))
                    draw_set_colour(c_white);
                else
                    draw_set_colour(global.palette[29]);
            }
            
            draw_text(viewx + 8 + 64 + 192 + 16, viewy + 24 + (16 * i), scr12_ItemGetName(inv[j]));
        }
        
        draw_set_colour(c_white);
        
        if (substate != 4)
        {
            if (invPage == 0)
                draw_text(viewx + 8 + 64 + 192 + 16, viewy + 24 + 160, scrString("menu_nextpage"));
            else
                draw_text(viewx + 8 + 64 + 192 + 16, viewy + 24 + 160, scrString("menu_prevpage"));
        }
    }
    else if (substate == 2 || substate == 21 || substate == 22 || substate == 23)
    {
        scrDrawMenuBorder(viewx + 8 + 64, viewy, 192, 216);
        scrDrawMenuBorder(viewx + 8 + 64 + 192, viewy + 8, 112, 184);
        
        if (substate == 2)
            tempPlayer = sel;
        else
            tempPlayer = currPlayer;
        
        for (i = 0; i < 10; i++)
        {
            if (party[tempPlayer].skills[i] != "")
            {
                n = scr12_SkillGetCost(party[tempPlayer].skills[i]);
                
                if (party[tempPlayer].hp > 0 && n <= party[tempPlayer].sp && (party[tempPlayer].skills[i] == "HEAL" || party[tempPlayer].skills[i] == "HEAL2" || party[tempPlayer].skills[i] == "CAMO" || party[tempPlayer].skills[i] == "ANTI" || party[tempPlayer].skills[i] == "REVIVE" || party[tempPlayer].skills[i] == "FORAGE" || party[tempPlayer].skills[i] == "MINE"))
                    draw_set_colour(c_white);
                else
                    draw_set_colour(global.palette[29]);
                
                draw_text(viewx + 8 + 64 + 192 + 16, viewy + 24 + (16 * i), scr12_SkillGetName(party[tempPlayer].skills[i]));
                draw_text(viewx + 8 + 64 + 192 + 16 + 64, viewy + 24 + (16 * i), string(n));
            }
        }
    }
    else if (substate == 41)
    {
        scrDrawMenuBorder(viewx + 8 + 64, viewy, 192, 128);
        scrDrawMenuBorder(viewx + 8 + 64, viewy + 120 + 8, 192, 80);
        scrDrawMenuBorder(viewx + 8 + 64 + 192, viewy + 8, 112, 200);
        n = 0;
        tx = 88;
        ty = 112;
        
        if (party[currPlayer].perkDOG > 0)
        {
            draw_text(viewx + 280, viewy + 24 + (16 * n), scrString("perk_dog"));
            
            if (sel == n)
            {
                draw_text(viewx + tx, viewy + ty + 8 + 8 + 16, scrString("perk_dog_01"));
                draw_text(viewx + tx, viewy + ty + 8 + 48, scrString("perk_dog_02"));
                draw_text(viewx + tx, viewy + ty + 8 + 64, scrString("perk_dog_03"));
            }
            
            n++;
        }
        
        if (party[currPlayer].perkONEARM > 0)
        {
            draw_text(viewx + 280, viewy + 24 + (16 * n), scrString("perk_onearm"));
            
            if (sel == n)
            {
                draw_text(viewx + tx, viewy + ty + 8 + 8 + 16, scrString("perk_onearm_01"));
                draw_text(viewx + tx, viewy + ty + 8 + 48, scrString("perk_onearm_02"));
                draw_text(viewx + tx, viewy + ty + 8 + 64, scrString("perk_onearm_03"));
            }
            
            n++;
        }
        
        if (party[currPlayer].perkMELEE > 0)
        {
            draw_text(viewx + 280, viewy + 24 + (16 * n), scrString("perk_melee") + string(party[currPlayer].perkMELEE));
            
            if (sel == n)
            {
                draw_text(viewx + tx, viewy + ty + 8 + 8 + 16, scrString("perk_melee_01") + string(party[currPlayer].perkMELEE) + ":");
                draw_text(viewx + tx, viewy + ty + 8 + 48, scrString("perk_melee_02"));
                draw_text(viewx + tx, viewy + ty + 8 + 64, scrString("perk_melee_03"));
            }
            
            n++;
        }
        
        if (party[currPlayer].perkPISTOL > 0)
        {
            draw_text(viewx + 280, viewy + 24 + (16 * n), scrString("perk_pistol") + string(party[currPlayer].perkPISTOL));
            
            if (sel == n)
            {
                draw_text(viewx + tx, viewy + ty + 8 + 8 + 16, scrString("perk_pistol_01") + string(party[currPlayer].perkPISTOL) + ":");
                draw_text(viewx + tx, viewy + ty + 8 + 48, scrString("perk_pistol_02"));
                draw_text(viewx + tx, viewy + ty + 8 + 64, scrString("perk_pistol_03"));
            }
            
            n++;
        }
        
        if (party[currPlayer].perkSHOTGUN > 0)
        {
            draw_text(viewx + 280, viewy + 24 + (16 * n), scrString("perk_shotgun") + string(party[currPlayer].perkSHOTGUN));
            
            if (sel == n)
            {
                draw_text(viewx + tx, viewy + ty + 8 + 8 + 16, scrString("perk_shotgun_01") + string(party[currPlayer].perkSHOTGUN) + ":");
                draw_text(viewx + tx, viewy + ty + 8 + 48, scrString("perk_shotgun_02"));
                draw_text(viewx + tx, viewy + ty + 8 + 64, scrString("perk_shotgun_03"));
            }
            
            n++;
        }
        
        if (party[currPlayer].perkRIFLE > 0)
        {
            draw_text(viewx + 280, viewy + 24 + (16 * n), scrString("perk_rifle") + string(party[currPlayer].perkRIFLE));
            
            if (sel == n)
            {
                draw_text(viewx + tx, viewy + ty + 8 + 8 + 16, scrString("perk_rifle_01") + string(party[currPlayer].perkRIFLE) + ":");
                draw_text(viewx + tx, viewy + ty + 8 + 48, scrString("perk_rifle_02"));
                draw_text(viewx + tx, viewy + ty + 8 + 64, scrString("perk_rifle_03"));
            }
            
            n++;
        }
        
        if (party[currPlayer].perkHEAVY > 0)
        {
            draw_text(viewx + 280, viewy + 24 + (16 * n), scrString("perk_heavy") + string(party[currPlayer].perkHEAVY));
            
            if (sel == n)
            {
                draw_text(viewx + tx, viewy + ty + 8 + 8 + 16, scrString("perk_heavy_01") + string(party[currPlayer].perkHEAVY) + ":");
                draw_text(viewx + tx, viewy + ty + 8 + 48, scrString("perk_heavy_02"));
                draw_text(viewx + tx, viewy + ty + 8 + 64, scrString("perk_heavy_03"));
            }
            
            n++;
        }
        
        if (party[currPlayer].perkDOC > 0)
        {
            draw_text(viewx + 280, viewy + 24 + (16 * n), scrString("perk_doc") + string(party[currPlayer].perkDOC));
            
            if (sel == n)
            {
                draw_text(viewx + tx, viewy + ty + 8 + 8 + 16, scrString("perk_doc_01") + string(party[currPlayer].perkDOC) + ":");
                draw_text(viewx + tx, viewy + ty + 8 + 48, scrString("perk_doc_02"));
                draw_text(viewx + tx, viewy + ty + 8 + 64, scrString("perk_doc_03"));
            }
            
            n++;
        }
        
        if (party[currPlayer].perkSPIRIT > 0)
        {
            draw_text(viewx + 280, viewy + 24 + (16 * n), scrString("perk_spirit") + string(party[currPlayer].perkSPIRIT));
            
            if (sel == n)
            {
                draw_text(viewx + tx, viewy + ty + 8 + 8 + 16, scrString("perk_spirit_01") + string(party[currPlayer].perkSPIRIT) + ":");
                draw_text(viewx + tx, viewy + ty + 8 + 48, scrString("perk_spirit_02"));
                draw_text(viewx + tx, viewy + ty + 8 + 64, scrString("perk_spirit_03"));
            }
            
            n++;
        }
        
        if (party[currPlayer].perkDUALW > 0)
        {
            draw_text(viewx + 280, viewy + 24 + (16 * n), scrString("perk_dualw"));
            
            if (sel == n)
            {
                draw_text(viewx + tx, viewy + ty + 8 + 8 + 16, scrString("perk_dualw_01"));
                draw_text(viewx + tx, viewy + ty + 8 + 48, scrString("perk_dualw_02"));
                draw_text(viewx + tx, viewy + ty + 8 + 64, scrString("perk_dualw_03"));
            }
            
            n++;
        }
        
        if (party[currPlayer].perkSURVIVE > 0)
        {
            draw_text(viewx + 280, viewy + 24 + (16 * n), scrString("perk_survive") + string(party[currPlayer].perkSURVIVE));
            
            if (sel == n)
            {
                draw_text(viewx + tx, viewy + ty + 8 + 8 + 16, scrString("perk_survive_01") + string(party[currPlayer].perkSURVIVE) + ":");
                draw_text(viewx + tx, viewy + ty + 8 + 48, scrString("perk_survive_02"));
                draw_text(viewx + tx, viewy + ty + 8 + 64, scrString("perk_survive_03"));
            }
            
            n++;
        }
        
        draw_set_colour(c_white);
    }
    
    if (substate == 31 || substate == 32 || substate == 33 || substate == 41)
    {
        if (party[currPlayer].hp < 1)
            draw_sprite(s12_pPortraits, 9, viewx + 24 + 64, viewy + 16);
        else if (party[currPlayer].origType != 0 && party[currPlayer].type != party[currPlayer].origType)
            draw_sprite(s12_pPortraits, party[currPlayer].origType, viewx + 24 + 64, viewy + 16);
        else
            draw_sprite(s12_pPortraits, party[currPlayer].type, viewx + 24 + 64, viewy + 16);
        
        draw_text(viewx + 16 + 120, viewy + 16, party[currPlayer].name);
        draw_set_colour(c_white);
        
        if (party[currPlayer].poisoned)
        {
            draw_set_colour(#9600DC);
            draw_text(viewx + 16 + 120 + 64, viewy + 16, scrString("status_poison"));
            draw_set_colour(c_white);
        }
        else if (scr12_PartyIsHurt(party[currPlayer].hp, party[currPlayer].hpMax))
        {
            draw_set_colour(#E03C32);
            
            if (party[currPlayer].hp < 1)
                draw_text(viewx + 16 + 120 + 64, viewy + 16, scrString("status_dead"));
            else
                draw_text(viewx + 16 + 120 + 64, viewy + 16, scrString("status_hurt"));
            
            draw_set_colour(c_white);
        }
        else
        {
            draw_text(viewx + 16 + 120 + 64, viewy + 16, scrString("status_normal"));
        }
        
        tx = 152;
        draw_text((viewx + tx) - 8, viewy + 32, scrString("stat_lvl"));
        draw_text(((viewx + tx) - 8) + 32, viewy + 32, string(party[currPlayer].level));
        draw_text((viewx + tx) - 8, viewy + 40, scrString("stat_hp"));
        draw_text(((viewx + tx) - 8) + 32, viewy + 40, string(party[currPlayer].hp) + " / " + string(party[currPlayer].hpMax));
        draw_text((viewx + tx) - 8, viewy + 48, scrString("stat_sp"));
        draw_text(((viewx + tx) - 8) + 32, viewy + 48, string(party[currPlayer].sp) + " / " + string(party[currPlayer].spMax));
        tx = 88;
        ty = 64;
        draw_text(viewx + tx, viewy + ty, scrString("stat_xp"));
        draw_text(viewx + tx + 40, viewy + ty, string(party[currPlayer].xp) + " / " + string(scr12_GetXpNext(party[currPlayer].level)));
        draw_text(viewx + tx, viewy + ty + 16, scrString("stat_atk"));
        draw_text(viewx + tx + 40, viewy + ty + 16, string(party[currPlayer].atk + scr12_ItemStatBonus(currPlayer, ITEM_STAT_WEAPON)));
        draw_text(viewx + tx, viewy + ty + 32, scrString("stat_def"));
        draw_text(viewx + tx + 40, viewy + ty + 32, string(party[currPlayer].def + scr12_ItemStatBonus(currPlayer, ITEM_STAT_ARMOR)));
        draw_text(viewx + tx + 88, viewy + ty + 16, scrString("stat_spd"));
        draw_text(viewx + tx + 88 + 40, viewy + ty + 16, string(party[currPlayer].spd + scr12_ItemStatBonus(currPlayer, ITEM_STAT_SHOES)));
        draw_text(viewx + tx + 88, viewy + ty + 32, scrString("stat_evd"));
        draw_text(viewx + tx + 88 + 40, viewy + ty + 32, string(party[currPlayer].evd + scr12_ItemStatBonus(currPlayer, ITEM_STAT_NECKLACE)));
        draw_text(viewx + tx, viewy + ty + 32 + 16, scrString("stat_vit"));
        draw_text(viewx + tx + 40, viewy + ty + 32 + 16, string(party[currPlayer].vit));
        draw_text(viewx + tx + 88, viewy + ty + 32 + 16, scrString("stat_res"));
        draw_text(viewx + tx + 88 + 40, viewy + ty + 32 + 16, string(party[currPlayer].res));
        
        if ((substate == 31 && sel < 10) || substate == 32)
        {
            tx = 88;
            ty = 64;
            
            if (substate == 31)
                scr12_ItemCheckType(inv[sel + (10 * invPage)]);
            else
                scr12_ItemCheckType(inv[prevSel + (10 * invPage)]);
            
            var _statBonus = 0;
            var _invItemStat = tempStat;
            var _isWeapon = isWeapon;
            var _isArmor = isArmor;
            var _isShoes = isShoes;
            var _isNecklace = isNecklace;
            
            if (_isWeapon)
            {
                if ((substate == 31 && !party[currPlayer].perkONEARM && !party[currPlayer].perkDOG) || (substate == 32 && sel == 0))
                {
                    scr12_ItemCheckType(party[currPlayer].rightHand);
                    _statBonus = _invItemStat - tempStat;
                }
                else if ((substate == 31 && party[currPlayer].perkONEARM) || (substate == 32 && sel == 1))
                {
                    scr12_ItemCheckType(party[currPlayer].leftHand);
                    _statBonus = _invItemStat - tempStat;
                }
                else
                {
                    n = 0;
                }
            }
            else if (_isNecklace)
            {
                _statBonus = _invItemStat - scr12_ItemStatBonus(currPlayer, ITEM_STAT_NECKLACE);
            }
            else if (_isArmor)
            {
                _statBonus = _invItemStat - scr12_ItemStatBonus(currPlayer, ITEM_STAT_ARMOR);
            }
            else if (_isShoes)
            {
                _statBonus = _invItemStat - scr12_ItemStatBonus(currPlayer, ITEM_STAT_SHOES);
            }
            else if (substate == 32)
            {
                var _selToStat = 0;
                
                if (sel == 2)
                    _selToStat = 1;
                else if (sel == 3)
                    _selToStat = 2;
                else if (sel == 4)
                    _selToStat = 3;
                
                if (_selToStat == 0)
                {
                    if (sel == 0)
                        _statBonus = _invItemStat - scr12_ItemGetVal(party[currPlayer].rightHand, 0);
                    else
                        _statBonus = _invItemStat - scr12_ItemGetVal(party[currPlayer].leftHand, 0);
                }
                else
                {
                    _statBonus = _invItemStat - scr12_ItemStatBonus(currPlayer, _selToStat);
                }
            }
            
            var _canEquip = false;
            
            if (substate == 31)
            {
                _canEquip = scr12_ItemCanEquip(party[currPlayer], inv[sel + (10 * invPage)]);
            }
            else
            {
                _canEquip = scr12_ItemCanEquip(party[currPlayer], inv[prevSel + (10 * invPage)]);
                
                if (sel == 1 && scr12_ItemCheckType(inv[prevSel + (10 * invPage)], false) == "BOW")
                    _canEquip = false;
                
                if (sel == 1 && scr12_ItemCheckType(party[currPlayer].rightHand, false) == "BOW")
                    _canEquip = false;
                
                if (inv[prevSel + (10 * invPage)] == "")
                    _canEquip = true;
            }
            
            if (_statBonus != 0 && _canEquip)
            {
                if (debugOn)
                    draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 8, string(_statBonus) + ", " + string(_canEquip));
                
                if (_statBonus < 0)
                {
                    draw_set_colour(global.palette[9]);
                    
                    if ((substate == 31 && _isWeapon) || (substate == 32 && sel < 2))
                    {
                        draw_text(viewx + tx + 56, viewy + ty + 16, string(_statBonus));
                    }
                    else if ((substate == 31 && _isNecklace) || (substate == 32 && sel == 2))
                    {
                        draw_text(viewx + tx + 144, viewy + ty + 32, string(_statBonus));
                        
                        if (party[currPlayer].neck == "f RESIST")
                        {
                            draw_text(viewx + tx + 144, viewy + ty + 48, string(RESIST_NECKLACE_BONUS));
                        }
                        else if (substate == 31)
                        {
                            draw_set_colour(global.palette[11]);
                            
                            if (inv[sel + (10 * invPage)] == "f RESIST")
                                draw_text(viewx + tx + 144, viewy + ty + 48, "+" + string(RESIST_NECKLACE_BONUS));
                        }
                        else
                        {
                            draw_set_colour(global.palette[11]);
                            
                            if (inv[prevSel + (10 * invPage)] == "f RESIST")
                                draw_text(viewx + tx + 144, viewy + ty + 48, "+" + string(RESIST_NECKLACE_BONUS));
                        }
                    }
                    else if ((substate == 31 && _isArmor) || (substate == 32 && sel == 3))
                    {
                        draw_text(viewx + tx + 56, viewy + ty + 32, string(_statBonus));
                    }
                    else if ((substate == 31 && _isShoes) || (substate == 32 && sel == 4))
                    {
                        draw_text(viewx + tx + 144, viewy + ty + 16, string(_statBonus));
                    }
                }
                else
                {
                    draw_set_colour(global.palette[11]);
                    
                    if ((substate == 31 && _isWeapon) || (substate == 32 && sel < 2))
                    {
                        draw_text(viewx + tx + 56, viewy + ty + 16, "+" + string(_statBonus));
                    }
                    else if ((substate == 31 && _isNecklace) || (substate == 32 && sel == 2))
                    {
                        draw_text(viewx + tx + 144, viewy + ty + 32, "+" + string(_statBonus));
                        
                        if (party[currPlayer].neck == "f RESIST")
                        {
                            draw_set_colour(global.palette[9]);
                            draw_text(viewx + tx + 144, viewy + ty + 48, "-" + string(RESIST_NECKLACE_BONUS));
                        }
                        else if (substate == 31)
                        {
                            if (inv[sel + (10 * invPage)] == "f RESIST")
                                draw_text(viewx + tx + 144, viewy + ty + 48, "+" + string(RESIST_NECKLACE_BONUS));
                        }
                        else if (inv[prevSel + (10 * invPage)] == "f RESIST")
                        {
                            draw_text(viewx + tx + 144, viewy + ty + 48, "+" + string(RESIST_NECKLACE_BONUS));
                        }
                    }
                    else if ((substate == 31 && _isArmor) || (substate == 32 && sel == 3))
                    {
                        draw_text(viewx + tx + 56, viewy + ty + 32, "+" + string(_statBonus));
                    }
                    else if ((substate == 31 && _isShoes) || (substate == 32 && sel == 4))
                    {
                        draw_text(viewx + tx + 144, viewy + ty + 16, "+" + string(_statBonus));
                    }
                }
                
                draw_set_colour(c_white);
            }
        }
        
        if (substate == 31 || substate == 32 || substate == 33)
        {
            ty = 112;
            
            if (party[currPlayer].perkDOG)
            {
                draw_set_colour(global.palette[29]);
                draw_text(viewx + tx, viewy + ty + 16, scrString("equip_r_hand"));
                draw_text(viewx + tx + 56, viewy + ty + 16, scr12_ItemGetName(party[currPlayer].rightHand));
                draw_text(viewx + tx, viewy + ty + 32, scrString("equip_l_hand"));
                draw_text(viewx + tx + 56, viewy + ty + 32, scr12_ItemGetName(party[currPlayer].leftHand));
                draw_text(viewx + tx, viewy + ty + 64, scrString("equip_body"));
                draw_text(viewx + tx + 56, viewy + ty + 64, scr12_ItemGetName(party[currPlayer].body));
                draw_text(viewx + tx, viewy + ty + 80, scrString("equip_feet"));
                draw_text(viewx + tx + 56, viewy + ty + 80, scr12_ItemGetName(party[currPlayer].feet));
                draw_set_colour(c_white);
                draw_text(viewx + tx, viewy + ty + 48, scrString("equip_neck"));
                draw_text(viewx + tx + 56, viewy + ty + 48, scr12_ItemGetName(string(party[currPlayer].neck)));
            }
            else
            {
                if (party[currPlayer].perkONEARM)
                    draw_set_colour(global.palette[29]);
                
                draw_text(viewx + tx, viewy + ty + 16, scrString("equip_r_hand"));
                draw_text(viewx + tx + 56, viewy + ty + 16, scr12_ItemGetName(party[currPlayer].rightHand));
                
                if (!party[currPlayer].perkDUALW && !party[currPlayer].perkONEARM)
                    draw_set_colour(global.palette[29]);
                else
                    draw_set_colour(c_white);
                
                draw_text(viewx + tx, viewy + ty + 32, scrString("equip_l_hand"));
                draw_text(viewx + tx + 56, viewy + ty + 32, scr12_ItemGetName(party[currPlayer].leftHand));
                draw_set_colour(c_white);
                draw_text(viewx + tx, viewy + ty + 48, scrString("equip_neck"));
                draw_text(viewx + tx + 56, viewy + ty + 48, scr12_ItemGetName(party[currPlayer].neck));
                draw_text(viewx + tx, viewy + ty + 64, scrString("equip_body"));
                draw_text(viewx + tx + 56, viewy + ty + 64, scr12_ItemGetName(party[currPlayer].body));
                draw_text(viewx + tx, viewy + ty + 80, scrString("equip_feet"));
                draw_text(viewx + tx + 56, viewy + ty + 80, scr12_ItemGetName(party[currPlayer].feet));
            }
        }
    }
    
    var _handLeftX = 67;
    var _handCenterX = 61;
    var _handRightX = 253;
    
    if (substate == 1 || substate == 11 || substate == 12 || substate == 13 || substate == 14 || substate == 15)
    {
        scrDrawMenuBorder(viewx + 8, viewy + 8 + 88, 64, 64);
        
        if (substate == 1 || miscCount == 0)
            draw_set_colour(c_white);
        else
            draw_set_colour(global.palette[29]);
        
        draw_text(viewx + 20, viewy + 4 + 88 + 16, scrString("menu_use"));
        
        if (substate == 1 || miscCount == 1)
            draw_set_colour(c_white);
        else
            draw_set_colour(global.palette[29]);
        
        draw_text(viewx + 20, viewy + 4 + 88 + 32, scrString("menu_drop"));
        
        if (substate == 1 || miscCount == 2)
            draw_set_colour(c_white);
        else
            draw_set_colour(global.palette[29]);
        
        draw_text(viewx + 20, viewy + 4 + 88 + 48, scrString("menu_sort"));
        
        if (substate == 1)
            draw_sprite(s12_Hand, 1, viewx + _handLeftX, viewy + 18 + 88 + (16 * sel));
    }
    
    if (substate == 0)
    {
        draw_sprite(s12_Hand, 1, viewx + _handLeftX, viewy + 18 + (16 * sel));
    }
    else if (substate == 1 || substate == 11 || substate == 12 || substate == 13 || substate == 14 || substate == 15 || substate == 2 || substate == 21 || substate == 22 || substate == 23 || substate == 3 || substate == 4 || substate == 5 || substate == 51)
    {
        for (i = 0; i < numPlayers; i++)
        {
            if (substate == 51 && currPlayer == i)
            {
                if (party[i].hp < 1)
                    draw_sprite(s12_pPortraits, 9, (viewx + 24 + 64) - 8, viewy + 16 + (48 * i));
                else if (party[i].origType != 0 && party[i].type != party[i].origType)
                    draw_sprite(s12_pPortraits, party[i].origType, (viewx + 24 + 64) - 8, viewy + 16 + (48 * i));
                else
                    draw_sprite(s12_pPortraits, party[i].type, (viewx + 24 + 64) - 8, viewy + 16 + (48 * i));
            }
            else if (party[i].hp < 1)
            {
                draw_sprite(s12_pPortraits, 9, viewx + 24 + 64, viewy + 16 + (48 * i));
            }
            else if (party[i].origType != 0 && party[i].type != party[i].origType)
            {
                draw_sprite(s12_pPortraits, party[i].origType, viewx + 24 + 64, viewy + 16 + (48 * i));
            }
            else
            {
                draw_sprite(s12_pPortraits, party[i].type, viewx + 24 + 64, viewy + 16 + (48 * i));
            }
            
            draw_set_colour(c_white);
            
            if (party[i].poisoned)
            {
                draw_set_colour(#9600DC);
                draw_text(viewx + 16 + 120 + 64, viewy + 16 + (48 * i), scrString("status_poison"));
            }
            else if (scr12_PartyIsHurt(party[i].hp, party[i].hpMax))
            {
                draw_set_colour(#E03C32);
                
                if (party[i].hp < 1)
                    draw_text(viewx + 16 + 120 + 64, viewy + 16 + (48 * i), scrString("status_dead"));
                else
                    draw_text(viewx + 16 + 120 + 64, viewy + 16 + (48 * i), scrString("status_hurt"));
            }
            else
            {
                draw_text(viewx + 16 + 120 + 64, viewy + 16 + (48 * i), scrString("status_normal"));
            }
            
            draw_set_colour(c_white);
            draw_text(viewx + 16 + 120, viewy + 16 + (48 * i), party[i].name);
            draw_text((viewx + 32 + 120) - 8, viewy + 32 + (48 * i), scrString("stat_lvl"));
            draw_text(((viewx + 32 + 120) - 8) + 32, viewy + 32 + (48 * i), string(party[i].level));
            draw_text((viewx + 32 + 120) - 8, viewy + 40 + (48 * i), scrString("stat_hp"));
            draw_text(((viewx + 32 + 120) - 8) + 32, viewy + 40 + (48 * i), string(party[i].hp) + " / " + string(party[i].hpMax));
            draw_text((viewx + 32 + 120) - 8, viewy + 48 + (48 * i), scrString("stat_sp"));
            draw_text(((viewx + 32 + 120) - 8) + 32, viewy + 48 + (48 * i), string(party[i].sp) + " / " + string(party[i].spMax));
        }
        
        if (substate == 11 || substate == 21)
        {
            draw_sprite(s12_Hand, 0, viewx + _handRightX, viewy + 22 + (16 * sel));
        }
        else if (substate != 1 && substate != 13 && substate != 14 && substate != 23)
        {
            draw_sprite(s12_Hand, 0, viewx + _handCenterX, viewy + 32 + (48 * sel));
            
            if (substate == 51)
            {
                if (prevHandBlinkToggle)
                    draw_sprite(s12_Hand, 0, viewx + _handCenterX, viewy + 32 + (48 * currPlayer));
            }
        }
    }
    
    if (substate == 21 || substate == 31 || substate == 41)
    {
        draw_sprite(s12_Hand, 0, viewx + _handRightX, viewy + 22 + (16 * sel));
    }
    else if (substate == 12 || substate == 22)
    {
        if (prevHandBlinkToggle)
            draw_sprite(s12_Hand, 0, viewx + _handRightX, viewy + 22 + (16 * prevSel));
        
        draw_sprite(s12_Hand, 0, viewx + _handCenterX, viewy + 32 + (48 * sel));
    }
    else if (substate == 32)
    {
        if (prevHandBlinkToggle)
            draw_sprite(s12_Hand, 0, viewx + _handRightX, viewy + 22 + (16 * prevSel));
        
        draw_sprite(s12_Hand, 0, viewx + _handCenterX, viewy + 126 + (16 * sel));
    }
}

if (state == GAMESTATE_SHOP)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawMenuBorder(viewx + 8, viewy + 72, 64, 64);
        
        if (substate == 0 || substate == 1)
            draw_set_colour(c_white);
        else
            draw_set_colour(#202040);
        
        draw_text(viewx + 20, viewy + 68 + 16, scrString("menu_buy"));
        
        if (substate == 0 || substate == 2)
            draw_set_colour(c_white);
        else
            draw_set_colour(#202040);
        
        draw_text(viewx + 20, viewy + 68 + 32, scrString("menu_sell"));
        
        if (substate == 0)
            draw_set_colour(c_white);
        else
            draw_set_colour(#202040);
        
        draw_text(viewx + 20, viewy + 68 + 48, scrString("menu_exit"));
        draw_set_colour(c_white);
        
        if (substate == 2)
        {
            scrDrawMenuBorder(viewx + 264, viewy + 8, 112, 200);
            
            for (i = 0; i < 10; i++)
            {
                j = i + (10 * invPage);
                draw_text(viewx + 280, viewy + 24 + (16 * i), scr12_ItemGetName(inv[j]));
            }
            
            if (invPage == 0)
                draw_text(viewx + 280, viewy + 24 + 160, scrString("menu_nextpage"));
            else
                draw_text(viewx + 280, viewy + 24 + 160, scrString("menu_prevpage"));
            
            scr12_DrawTeeth(152);
            scrDrawMenuBorder(viewx + 152, viewy + 120, 112, 48);
            draw_text(viewx + 168, viewy + 132, scrString("sell_price"));
            
            if (sel == 10 || inv[sel + (10 * invPage)] == "")
                draw_text(viewx + 168, viewy + 132 + 16, "-");
            else
                draw_text(viewx + 168, viewy + 132 + 16, string(floor(scr12_ItemGetVal(inv[sel + (10 * invPage)], 1) / 2)) + " " + MONEY_SYMBOL);
            
            draw_sprite(s12_Hand, 0, viewx + 62 + 192, viewy + 22 + (16 * sel));
        }
        else if (substate != 3)
        {
            scrDrawMenuBorder(viewx + 72, viewy + 64, 192, 152);
            tx = 88;
            ty = 80;
            
            for (i = 0; i < shopItemsMax; i++)
            {
                if (shopPrices[i] > teeth)
                    draw_set_colour(global.palette[29]);
                else
                    draw_set_colour(c_white);
                
                draw_text(viewx + tx, viewy + ty + (16 * i), scr12_ItemGetName(shopItems[i]));
                
                if (shopItems[i] != "")
                {
                    draw_set_halign(fa_right);
                    draw_text(viewx + tx + 96 + 64, viewy + ty + (16 * i), string(shopPrices[i]) + " " + MONEY_SYMBOL);
                    draw_set_halign(fa_left);
                }
                
                draw_set_colour(c_white);
            }
            
            scrDrawMenuBorder(viewx + 264, viewy + 64 + 8, 112, 104);
            
            if (substate == 1)
            {
                for (j = 0; j < numPlayers; j++)
                {
                    scr12_ItemCheckType(shopItems[sel]);
                    n = 0;
                    m = tempStat;
                    
                    if (isWeapon)
                    {
                        if (party[j].perkONEARM || scr12_ItemGetVal(party[j].leftHand, 0) > scr12_ItemGetVal(party[j].rightHand, 0))
                        {
                            scr12_ItemCheckType(party[j].leftHand);
                            n = m - tempStat;
                        }
                        else
                        {
                            scr12_ItemCheckType(party[j].rightHand);
                            n = m - tempStat;
                        }
                    }
                    else if (isNecklace)
                    {
                        n = m - scr12_ItemStatBonus(j, ITEM_STAT_NECKLACE);
                    }
                    else if (isArmor)
                    {
                        n = m - scr12_ItemStatBonus(j, ITEM_STAT_ARMOR);
                    }
                    else if (isShoes)
                    {
                        n = m - scr12_ItemStatBonus(j, ITEM_STAT_SHOES);
                    }
                    
                    if (n != 0 && scr12_ItemCanEquip(party[j], shopItems[sel]))
                    {
                        if (n < 0)
                        {
                            draw_set_colour(#E03C32);
                            draw_text(viewx + 280 + 48, viewy + 64 + 24 + (16 * j), string(n));
                        }
                        else
                        {
                            draw_set_colour(#63B31D);
                            draw_text(viewx + 280 + 48, viewy + 64 + 24 + (16 * j), "+" + string(n));
                        }
                        
                        if (abs(n) > 9)
                        {
                            if (isWeapon)
                                draw_text(viewx + 280 + 48 + 24, viewy + 64 + 24 + (16 * j), scrString("stat_atk_shortest"));
                            else if (isNecklace)
                                draw_text(viewx + 280 + 48 + 24, viewy + 64 + 24 + (16 * j), scrString("stat_evd_shortest"));
                            else if (isArmor)
                                draw_text(viewx + 280 + 48 + 24, viewy + 64 + 24 + (16 * j), scrString("stat_def_shortest"));
                            else if (isShoes)
                                draw_text(viewx + 280 + 48 + 24, viewy + 64 + 24 + (16 * j), scrString("stat_spd_shortest"));
                        }
                        else if (isWeapon)
                        {
                            draw_text(viewx + 280 + 48 + 16, viewy + 64 + 24 + (16 * j), scrString("stat_atk_short"));
                        }
                        else if (isNecklace)
                        {
                            draw_text(viewx + 280 + 48 + 16, viewy + 64 + 24 + (16 * j), scrString("stat_evd_short"));
                        }
                        else if (isArmor)
                        {
                            draw_text(viewx + 280 + 48 + 16, viewy + 64 + 24 + (16 * j), scrString("stat_def_short"));
                        }
                        else if (isShoes)
                        {
                            draw_text(viewx + 280 + 48 + 16, viewy + 64 + 24 + (16 * j), scrString("stat_spd_short"));
                        }
                        
                        draw_set_colour(c_white);
                    }
                    else
                    {
                        draw_text(viewx + 280 + 56, viewy + 64 + 24 + (16 * j), "-");
                    }
                    
                    draw_text(viewx + 280, viewy + 64 + 24 + (16 * j), party[j].name);
                }
                
                n = 0;
                
                for (i = 0; i < invMax; i++)
                {
                    if (inv[i] == shopItems[sel])
                        n++;
                }
                
                for (i = 0; i < numPlayers; i++)
                {
                    if (party[i].rightHand == shopItems[sel])
                        n++;
                    
                    if (party[i].leftHand == shopItems[sel])
                        n++;
                    
                    if (party[i].neck == shopItems[sel])
                        n++;
                    
                    if (party[i].body == shopItems[sel])
                        n++;
                    
                    if (party[i].feet == shopItems[sel])
                        n++;
                }
                
                draw_text(viewx + 280, viewy + 64 + 24 + 64, scrString("shop_owned") + string(n));
            }
            
            scr12_DrawTeeth(264);
        }
        
        if (substate == 0)
        {
            scrDrawMenuBorder(viewx + 8, viewy + 8, 368, 48);
            draw_text(viewx + 24, viewy + 20, scrString("shop_dialogue_01"));
            draw_sprite_ext(s12_Hand, 0, viewx + 80 + 3, viewy + 82 + (16 * sel), -1, image_yscale, image_angle, image_blend, image_alpha);
        }
        else if (substate == 1)
        {
            scrDrawMenuBorder(viewx + 8, viewy + 8, 368, 48);
            draw_text(viewx + 24, viewy + 20, scrString("shop_dialogue_02"));
            tx = 77;
            ty = 78;
            draw_sprite(s12_Hand, 0, (viewx + tx) - 16, viewy + ty + (16 * sel));
        }
    }
}

if (state == 4)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawMenuBorder(viewx + 8, viewy + 64 + 8, 64, 64);
        
        if (substate == 0 || substate == 1)
            draw_set_colour(c_white);
        else
            draw_set_colour(#202040);
        
        draw_text(viewx + 20, viewy + 64 + 4 + 16, scrString("menu_deposit"));
        
        if (substate == 0 || substate == 2)
            draw_set_colour(c_white);
        else
            draw_set_colour(#202040);
        
        draw_text(viewx + 20, viewy + 64 + 4 + 32, scrString("menu_withdraw"));
        
        if (substate == 0)
            draw_set_colour(c_white);
        else
            draw_set_colour(#202040);
        
        draw_text(viewx + 20, viewy + 64 + 4 + 48, scrString("menu_exit"));
        draw_set_colour(c_white);
        tx = 88;
        ty = 80;
        
        if (substate == 1 || substate == 2)
        {
            scrDrawMenuBorder(viewx + 8 + 64, viewy + 64, 192, 152);
            draw_text(viewx + tx, viewy + ty + 0, "10 " + MONEY_SYMBOL);
            draw_text(viewx + tx, viewy + ty + 16, "100 " + MONEY_SYMBOL);
            draw_text(viewx + tx, viewy + ty + 32, "1,000 " + MONEY_SYMBOL);
            draw_text(viewx + tx, viewy + ty + 48, "10,000 " + MONEY_SYMBOL);
            draw_text(viewx + tx, viewy + ty + 64, scrString("bank_all_of_it"));
            scrDrawMenuBorder(viewx + 8 + 64 + 192, viewy + 64 + 8, 112, 72);
            draw_text(viewx + 280, viewy + 88, scrString("bank_balance"));
            draw_text(viewx + 280, viewy + 88 + 8, string(bankBalance) + " " + MONEY_SYMBOL);
            draw_text(viewx + 280, viewy + 88 + 8 + 16, scrString("bank_yield"));
            draw_text(viewx + 280, viewy + 88 + 8 + 24, string(bankYield) + " " + MONEY_SYMBOL);
        }
        
        scr12_DrawTeeth(264);
        
        if (substate == 0)
        {
            scrDrawMenuBorder(viewx + 8, viewy + 8, 368, 48);
            draw_text(viewx + 24, viewy + 20, scrString("bank_dialogue_01"));
            draw_sprite_ext(s12_Hand, 0, viewx + 80 + 3, viewy + 82 + (16 * sel), -1, image_yscale, image_angle, image_blend, image_alpha);
        }
        else if (substate == 1)
        {
            scrDrawMenuBorder(viewx + 8, viewy + 8, 368, 48);
            draw_text(viewx + 24, viewy + 20, scrString("bank_dialogue_02"));
            tx = 76;
            ty = 77;
            draw_sprite(s12_Hand, 0, (viewx + tx) - 16, viewy + ty + (16 * sel));
        }
        else if (substate == 2)
        {
            scrDrawMenuBorder(viewx + 8, viewy + 8, 368, 48);
            draw_text(viewx + 24, viewy + 20, scrString("bank_dialogue_03"));
            tx = 76;
            ty = 77;
            draw_sprite(s12_Hand, 0, (viewx + tx) - 16, viewy + ty + (16 * sel));
        }
    }
}

if (state == 5)
{
    if (!instance_exists(oTextBox) && !oGame.fadeOut && !skipFrame && trainDestination == -1)
    {
        tx = 88;
        ty = 80;
        
        if (substate == 1 || substate == 2)
        {
            scrDrawMenuBorder(viewx + 8 + 64, viewy + 64, 192, 152);
            
            if (o12__Game.area == 29)
            {
                draw_text(viewx + tx, viewy + ty + 0, scrString("town_heston"));
                draw_text(viewx + tx, viewy + ty + 16, scrString("town_auster"));
                draw_text(viewx + tx, viewy + ty + 32, scrString("town_lawbuck"));
                
                if (storyHornHead < 2)
                    draw_text(viewx + tx + 96, viewy + ty + 0, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 0, "40 " + MONEY_SYMBOL);
                
                if (storyRobbers < 1)
                    draw_text(viewx + tx + 96, viewy + ty + 16, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 16, "80 " + MONEY_SYMBOL);
                
                if (story < 15)
                    draw_text(viewx + tx + 96, viewy + ty + 32, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 32, "120 " + MONEY_SYMBOL);
            }
            else if (o12__Game.area == 37)
            {
                draw_text(viewx + tx, viewy + ty + 0, scrString("town_santonio"));
                draw_text(viewx + tx, viewy + ty + 16, scrString("town_auster"));
                draw_text(viewx + tx, viewy + ty + 32, scrString("town_lawbuck"));
                
                if (storyHornHead < 2)
                    draw_text(viewx + tx + 96, viewy + ty + 0, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 0, "40 " + MONEY_SYMBOL);
                
                if (storyRobbers < 1)
                    draw_text(viewx + tx + 96, viewy + ty + 16, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 16, "40 " + MONEY_SYMBOL);
                
                if (story < 15)
                    draw_text(viewx + tx + 96, viewy + ty + 32, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 32, "80 " + MONEY_SYMBOL);
            }
            else if (o12__Game.area == 46)
            {
                draw_text(viewx + tx, viewy + ty + 0, scrString("town_santonio"));
                draw_text(viewx + tx, viewy + ty + 16, scrString("town_heston"));
                draw_text(viewx + tx, viewy + ty + 32, scrString("town_lawbuck"));
                
                if (storyHornHead < 2)
                    draw_text(viewx + tx + 96, viewy + ty + 0, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 0, "80 " + MONEY_SYMBOL);
                
                if (storyHornHead < 2)
                    draw_text(viewx + tx + 96, viewy + ty + 16, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 16, "40 " + MONEY_SYMBOL);
                
                if (story < 15)
                    draw_text(viewx + tx + 96, viewy + ty + 32, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 32, "40 " + MONEY_SYMBOL);
            }
            else if (o12__Game.area == 89)
            {
                draw_text(viewx + tx, viewy + ty + 0, scrString("town_santonio"));
                draw_text(viewx + tx, viewy + ty + 16, scrString("town_heston"));
                draw_text(viewx + tx, viewy + ty + 32, scrString("town_auster"));
                
                if (storyHornHead < 2)
                    draw_text(viewx + tx + 96, viewy + ty + 0, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 0, "120 " + MONEY_SYMBOL);
                
                if (storyHornHead < 2)
                    draw_text(viewx + tx + 96, viewy + ty + 16, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 16, "80 " + MONEY_SYMBOL);
                
                if (storyRobbers < 1)
                    draw_text(viewx + tx + 96, viewy + ty + 32, "-");
                else
                    draw_text(viewx + tx + 96, viewy + ty + 32, "40 " + MONEY_SYMBOL);
            }
        }
        
        scrDrawMenuBorder(viewx + 8 + 64 + 192, viewy + 184, 112, 32);
        draw_text(viewx + 8 + 64 + 192 + 16, viewy + 184 + 12, string(teeth) + " " + MONEY_SYMBOL);
        
        if (substate == 1)
        {
            scrDrawMenuBorder(viewx + 8, viewy + 8, 368, 48);
            draw_text(viewx + 24, viewy + 20, scrString("train_dialogue_01"));
            tx = 76;
            ty = 77;
            draw_sprite(s12_Hand, 0, (viewx + tx) - 16, viewy + ty + (16 * sel));
        }
    }
}

if (state == 501)
{
    if (!instance_exists(oTextBox))
    {
        if (global.language == global.LANG_JAPANESE)
        {
            scrDrawMenuBorder(viewx + 4, viewy + 64 + 4, 64, 64);
            draw_sprite(s12_pPortraits, party[currPlayer].type, viewx + 16, viewy + 64 + 16);
            draw_set_colour(c_white);
            scrDrawMenuBorder(viewx + 112, viewy + 64, 216, 136);
            tx = 128;
            ty = 80;
            draw_text(viewx + tx, viewy + ty, party[currPlayer].name);
            
            if (nameEntryKatakana)
            {
                draw_text(viewx + tx, viewy + ty + 16, "ア☐カ☐サ☐タ☐ナ☐ハ☐マ☐ヤ☐ラ☐ワ☐ァ☐ッ");
                draw_text(viewx + tx, viewy + ty + 16 + 16, "イ☐キ☐シ☐チ☐ニ☐ヒ☐ミ☐☐☐リ☐☐☐ィ");
                draw_text(viewx + tx, viewy + ty + 16 + 32, "ウ☐ク☐ス☐ツ☐ヌ☐フ☐ム☐ユ☐ル☐ヲ☐ゥ☐ャ");
                draw_text(viewx + tx, viewy + ty + 16 + 48, "エ☐ケ☐セ☐テ☐ネ☐ヘ☐メ☐☐☐レ☐☐☐ェ☐ュ");
                draw_text(viewx + tx, viewy + ty + 16 + 64, "オ☐コ☐ソ☐ト☐ノ☐ホ☐モ☐ヨ☐ロ☐ン☐ォ☐ョ");
                draw_text(viewx + tx, viewy + ty + 16 + 80, "～☐？☐！☐゛☐゜☐☐☐☐☐☐☐かな☐☐m☐l");
            }
            else
            {
                draw_text(viewx + tx, viewy + ty + 16, "あ☐か☐さ☐た☐な☐は☐ま☐や☐ら☐わ☐ぁ☐っ");
                draw_text(viewx + tx, viewy + ty + 16 + 16, "い☐き☐し☐ち☐に☐ひ☐み☐☐☐り☐☐☐ぃ");
                draw_text(viewx + tx, viewy + ty + 16 + 32, "う☐く☐す☐つ☐ぬ☐ふ☐む☐ゆ☐る☐を☐ぅ☐ゃ");
                draw_text(viewx + tx, viewy + ty + 16 + 48, "え☐け☐せ☐て☐ね☐へ☐め☐☐☐れ☐☐☐ぇ☐ゅ");
                draw_text(viewx + tx, viewy + ty + 16 + 64, "お☐こ☐そ☐と☐の☐ほ☐も☐よ☐ろ☐ん☐ぉ☐ょ");
                draw_text(viewx + tx, viewy + ty + 16 + 80, "～☐？☐！☐゛☐゜☐☐☐☐☐☐☐カナ☐☐m☐l");
            }
            
            scrDrawMenuBorder(viewx + 8, viewy + 8, 368, 48);
            draw_text(viewx + 24, viewy + 20, scrString("whats_your_name"));
            draw_sprite(s12_Hand, 0, ((viewx + tx) - 24) + (16 * mx), ((viewy + ty + 16) - 2) + (16 * my));
        }
        else
        {
            scrDrawMenuBorder(viewx + 4, viewy + 64 + 4, 64, 64);
            draw_sprite(s12_pPortraits, party[currPlayer].type, viewx + 16, viewy + 64 + 16);
            draw_set_colour(c_white);
            scrDrawMenuBorder(viewx + 112, viewy + 64, 152, 136);
            tx = 128;
            ty = 80;
            draw_text(viewx + tx, viewy + ty, party[currPlayer].name);
            
            for (i = 0; i < 8; i++)
            {
                for (j = 0; j < 5; j++)
                {
                    if ((i + (j * 8)) == 39)
                        draw_text(viewx + tx + (16 * i), viewy + ty + 32 + (16 * j), "l");
                    else if ((i + (j * 8)) == 38)
                        draw_text(viewx + tx + (16 * i), viewy + ty + 32 + (16 * j), "m");
                    else if ((i + (j * 8)) == 37)
                        draw_text(viewx + tx + (16 * i), viewy + ty + 32 + (16 * j), " ");
                    else if ((i + (j * 8)) == 36)
                        draw_text(viewx + tx + (16 * i), viewy + ty + 32 + (16 * j), "!");
                    else if ((i + (j * 8)) > 25)
                        draw_text(viewx + tx + (16 * i), viewy + ty + 32 + (16 * j), chr(22 + i + (j * 8)));
                    else
                        draw_text(viewx + tx + (16 * i), viewy + ty + 32 + (16 * j), chr(65 + i + (j * 8)));
                }
            }
            
            scrDrawMenuBorder(viewx + 8, viewy + 8, 368, 48);
            draw_text(viewx + 24, viewy + 20, scrString("whats_your_name"));
            draw_sprite(s12_Hand, 0, ((viewx + tx) - 24) + (16 * mx), ((viewy + ty + 32) - 2) + (16 * my));
        }
    }
}

if ((state == 0 || state == 100) && allDead)
{
    for (j = 0; j < 7; j++)
    {
        for (i = 0; i < 12; i++)
            draw_sprite(sFadeBlack, 0, camera_get_view_x(view_get_camera(0)) + (i * 32), camera_get_view_y(view_get_camera(0)) + (j * 32));
    }
}

if (debugOn)
    draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), "STATE: " + string(state) + "-" + string(substate));
