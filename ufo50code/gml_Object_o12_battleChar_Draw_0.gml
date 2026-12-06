if (instance_exists(oGame))
{
    if (oGame.fadeIn || oGame.fadeOut)
        exit;
}

frameTotal = 9;
shakeX = 0;
shakeY = 0;
n = 0;
var _drawType = type;

if (berserk)
    _drawType = 9;

if (invisCount == 0)
{
    if (state == 0 && o12__Game.party[partyID].hp > 0)
    {
        if (o12__Game.party[partyID].atk > o12__Game.party[partyID].atkMax)
        {
            draw_sprite(s12_pBattleStats, 0, x + 32 + (n * 16), y + 24);
            n++;
        }
        else if (o12__Game.party[partyID].atk < o12__Game.party[partyID].atkMax)
        {
            draw_sprite(s12_pBattleStats, 1, x + 32 + (n * 16), y + 24);
            n++;
        }
        
        if (o12__Game.party[partyID].def > o12__Game.party[partyID].defMax)
        {
            draw_sprite(s12_pBattleStats, 2, x + 32 + (n * 16), y + 24);
            n++;
        }
        else if (o12__Game.party[partyID].def < o12__Game.party[partyID].defMax)
        {
            draw_sprite(s12_pBattleStats, 3, x + 32 + (n * 16), y + 24);
            n++;
        }
        
        if (o12__Game.party[partyID].spd > o12__Game.party[partyID].spdMax)
        {
            draw_sprite(s12_pBattleStats, 4, x + 32 + (n * 16), y + 24);
            n++;
        }
        else if (o12__Game.party[partyID].spd < o12__Game.party[partyID].spdMax)
        {
            draw_sprite(s12_pBattleStats, 5, x + 32 + (n * 16), y + 24);
            n++;
        }
        
        if (o12__Game.party[partyID].evd > o12__Game.party[partyID].evdMax)
        {
            draw_sprite(s12_pBattleStats, 6, x + 32 + (n * 16), y + 24);
            n++;
        }
        else if (o12__Game.party[partyID].evd < o12__Game.party[partyID].evdMax)
        {
            draw_sprite(s12_pBattleStats, 7, x + 32 + (n * 16), y + 24);
            n++;
        }
    }
    
    if (shakeCount > 0 && state == 0)
    {
        shakeX = randSpace(2);
        shakeY = randSpace(1);
        draw_sprite(sprite_index, ((_drawType - 1) * frameTotal) + 5, x + shakeX, y + shakeY);
        
        if (type == 8)
        {
            if (blind)
                draw_sprite(s12_pBattleFX, 0, (x - 8) + shakeX, (y - 3) + shakeY);
            else if (focus)
                draw_sprite(s12_pBattleFX, 5, (x - 8) + shakeX, (y - 3) + shakeY);
        }
        else if (blind)
        {
            draw_sprite(s12_pBattleFX, 0, x + shakeX, y + shakeY);
        }
        else if (focus)
        {
            draw_sprite(s12_pBattleFX, 5, x + shakeX, y + shakeY);
        }
    }
    else if (o12__Game.party[partyID].hp < 1)
    {
        draw_sprite(sprite_index, ((_drawType - 1) * frameTotal) + 7, x, y);
    }
    else if (o12__Game.substate == 5 || o12__Game.substate == 51 || o12__Game.substate == 52 || o12__Game.substate == 53 || o12__Game.substate == 54)
    {
        if (walkAnimToggle)
            draw_sprite(sprite_index, ((_drawType - 1) * frameTotal) + 8, x, y);
        else
            draw_sprite(sprite_index, (_drawType - 1) * frameTotal, x, y);
    }
    else if (state == 1 || state == 2)
    {
        draw_sprite(sprite_index, ((_drawType - 1) * frameTotal) + walkAnimToggle, x, y);
        
        if (type == 8)
        {
            if (blind)
                draw_sprite(s12_pBattleFX, 0, x + 4, y + 4);
            else if (focus)
                draw_sprite(s12_pBattleFX, 5, x + 4, y + 4);
        }
        else if (blind)
        {
            draw_sprite(s12_pBattleFX, 0, x, y);
        }
        else if (focus)
        {
            draw_sprite(s12_pBattleFX, 5, x, y);
        }
    }
    else if (state == 11)
    {
        var _attacking = false;
        
        if ((o12__Game.substate == 32 || o12__Game.substate == 32 || o12__Game.substate == 33 || o12__Game.substate == 34) && !defend && !run)
            _attacking = true;
        
        if (type == 7 && useSkill)
        {
            draw_sprite(sprite_index, ((_drawType - 1) * frameTotal) + 8, x, y);
        }
        else if (useItem)
        {
            draw_sprite(sprite_index, ((_drawType - 1) * frameTotal) + 4, x, y);
        }
        else if (_attacking)
        {
            draw_sprite(sprite_index, ((_drawType - 1) * frameTotal) + 3, x, y);
            
            if (!useSkill)
            {
                if (o12__Game.party[partyID].rightHand != "" && o12__Game.party[partyID].leftHand != "")
                {
                    if (scr12_ItemCheckType(o12__Game.party[partyID].leftHand) == "KNIFE")
                    {
                        if (o12__Game.party[partyID].leftHand == "e TOOTHPIK")
                            draw_sprite(s12_pWeapons, 12, x + 20, y - 4);
                        else
                            draw_sprite(s12_pWeapons, 6, x + 20, y - 4);
                    }
                    else if (o12__Game.party[partyID].leftHand == "a HELLFANG")
                    {
                        draw_sprite(s12_pWeapons, 9, x + 20, y - 4);
                    }
                    else
                    {
                        draw_sprite(s12_pWeapons, 3, x + 20, y - 4);
                    }
                    
                    if (scr12_ItemCheckType(o12__Game.party[partyID].rightHand) == "KNIFE")
                    {
                        if (o12__Game.party[partyID].rightHand == "e TOOTHPIK")
                            draw_sprite(s12_pWeapons, 12, x + 12, y + 4);
                        else
                            draw_sprite(s12_pWeapons, 6, x + 12, y + 4);
                    }
                    else if (o12__Game.party[partyID].rightHand == "a HELLFANG")
                    {
                        draw_sprite(s12_pWeapons, 9, x + 12, y + 4);
                    }
                    else
                    {
                        draw_sprite(s12_pWeapons, 3, x + 12, y + 4);
                    }
                }
                else if (attackType == "PISTOL")
                {
                    if (o12__Game.party[partyID].rightHand == "a HELLFANG" || o12__Game.party[partyID].leftHand == "a HELLFANG")
                        draw_sprite(s12_pWeapons, 9, x + 16, y);
                    else
                        draw_sprite(s12_pWeapons, 3, x + 16, y);
                }
                else if (attackType == "SHOTGUN")
                {
                    if (o12__Game.party[partyID].rightHand == "b PUNTER" || o12__Game.party[partyID].leftHand == "b PUNTER")
                        draw_sprite(s12_pWeapons, 10, x + 16, y);
                    else
                        draw_sprite(s12_pWeapons, 4, x + 16, y);
                }
                else if (attackType == "RIFLE")
                {
                    if (o12__Game.party[partyID].rightHand == "c CALAMITY" || o12__Game.party[partyID].leftHand == "c CALAMITY")
                        draw_sprite(s12_pWeapons, 11, x + 16, y);
                    else
                        draw_sprite(s12_pWeapons, 5, x + 16, y);
                }
                else if (attackType == "KNIFE")
                {
                    if (o12__Game.party[partyID].rightHand == "e TOOTHPIK" || o12__Game.party[partyID].leftHand == "e TOOTHPIK")
                        draw_sprite(s12_pWeapons, 12, x + 16, y);
                    else
                        draw_sprite(s12_pWeapons, 6, x + 16, y);
                }
                else if (attackType == "HEAVY")
                {
                    if (o12__Game.party[partyID].rightHand == "d INFERNO" || o12__Game.party[partyID].leftHand == "d INFERNO")
                        draw_sprite(s12_pWeapons, 13, x + 16, y);
                    else
                        draw_sprite(s12_pWeapons, 7, x + 16, y);
                }
                else if (attackType == "BOW")
                {
                    if (o12__Game.party[partyID].rightHand == "j EAGLE" || o12__Game.party[partyID].leftHand == "j EAGLE")
                        draw_sprite(s12_pWeapons, 14, x + 16, y);
                    else
                        draw_sprite(s12_pWeapons, 8, x + 16, y);
                }
                else if (attackType == "NONE")
                {
                    if (o12__Game.party[partyID].perkDOG == 1)
                    {
                    }
                    else if (type == 2)
                    {
                        draw_sprite(s12_pWeapons, 1, x + 16, y);
                    }
                    else if (type == 3)
                    {
                        draw_sprite(s12_pWeapons, 2, x + 16, y);
                    }
                    else if (type == 5)
                    {
                        draw_sprite(s12_pWeapons, 1, x + 16, y);
                    }
                    else if (berserk)
                    {
                        draw_sprite(s12_pWeapons, 15, x + 16, y);
                    }
                    else
                    {
                        draw_sprite(s12_pWeapons, 0, x + 16, y);
                    }
                }
            }
        }
        else if (defend)
        {
            draw_sprite(sprite_index, ((_drawType - 1) * frameTotal) + 2, x, y);
        }
        else if (run)
        {
            draw_sprite_ext(sprite_index, ((_drawType - 1) * frameTotal) + walkAnimToggle, x + 32, y, -1, 1, image_angle, image_blend, image_alpha);
        }
        else
        {
            draw_sprite(sprite_index, (_drawType - 1) * frameTotal, x, y);
        }
        
        if (type == 8)
        {
            var _eyesY = 4;
            
            if (_attacking)
                _eyesY = 0;
            
            if (blind)
                draw_sprite(s12_pBattleFX, 0, x + 4, y + _eyesY);
            else if (focus)
                draw_sprite(s12_pBattleFX, 5, x + 4, y + _eyesY);
        }
        else if (blind)
        {
            draw_sprite(s12_pBattleFX, 0, x, y);
        }
        else if (focus)
        {
            draw_sprite(s12_pBattleFX, 5, x, y);
        }
    }
    else if (scr12_PartyIsHurt(o12__Game.party[partyID].hp, o12__Game.party[partyID].hpMax) || poisoned || stunned || confused)
    {
        draw_sprite(sprite_index, ((_drawType - 1) * frameTotal) + 6, x, y);
        
        if (type == 8)
        {
            if (blind)
                draw_sprite(s12_pBattleFX, 0, x + 1, y + 10);
            else if (focus)
                draw_sprite(s12_pBattleFX, 5, x + 1, y + 10);
        }
        else if (blind)
        {
            draw_sprite(s12_pBattleFX, 0, x + 3, y + 10);
        }
        else if (focus)
        {
            draw_sprite(s12_pBattleFX, 5, x + 3, y + 10);
        }
        
        if (stunned)
            draw_sprite(s12_pBattleFX, 2, x, y);
        else if (confused)
            draw_sprite(s12_pBattleFX, 3, x, y);
        else if (poisoned)
            draw_sprite(s12_pBattleFX, 1, x, y);
    }
    else if (defend)
    {
        draw_sprite(sprite_index, ((_drawType - 1) * frameTotal) + 2, x, y);
        
        if (blind)
        {
            if (type == 8)
                draw_sprite(s12_pBattleFX, 0, x + 4, y + 4);
            else
                draw_sprite(s12_pBattleFX, 0, x, y);
        }
        else if (focus)
        {
            if (type == 8)
                draw_sprite(s12_pBattleFX, 5, x + 4, y + 4);
            else
                draw_sprite(s12_pBattleFX, 5, x, y);
        }
    }
    else if (run)
    {
        draw_sprite_ext(sprite_index, ((_drawType - 1) * frameTotal) + walkAnimToggle, x + 32, y, -1, 1, image_angle, image_blend, image_alpha);
    }
    else
    {
        draw_sprite(sprite_index, (_drawType - 1) * frameTotal, x, y);
        
        if (blind)
        {
            if (type == 8)
                draw_sprite(s12_pBattleFX, 0, x + 4, y + 4);
            else
                draw_sprite(s12_pBattleFX, 0, x, y);
        }
        else if (focus)
        {
            if (type == 8)
                draw_sprite(s12_pBattleFX, 5, x + 4, y + 4);
            else
                draw_sprite(s12_pBattleFX, 5, x, y);
        }
    }
}

if (o12__Game.debugOn)
    draw_text(x, y, string(state) + ":" + string(useItem) + ":" + string(useSkill));
