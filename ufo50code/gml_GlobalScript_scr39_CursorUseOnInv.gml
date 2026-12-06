function scr39_CursorUseOnInv()
{
    if (x < invx)
    {
        if (y < (invy + 32))
        {
            with (o39__Game)
            {
                if (arrState == 2 || arrState == 3)
                    invDispStart -= 6;
            }
        }
        else
        {
            with (o39__Game)
            {
                if (arrState == 1 || arrState == 2)
                    invDispStart += 6;
            }
        }
    }
    else if (instance_exists(o39_aKiller))
    {
        for (i = 0; i < 6; i++)
        {
            if (x > (invx + (i * 48)) && x < (invx + ((i + 1) * 48)))
            {
                j = o39__Game.invDispStart + i;
                
                if (o39__Game.inv[j] != "")
                {
                    o39__Game.item2 = o39__Game.inv[j];
                    
                    with (o39__Game)
                    {
                        state = STATE_TEXT;
                        
                        if (item1 == "THE CROSSBOW BOLT" && item2 == "THE CROSSBOW")
                        {
                            scrSfx(o39__Game.soundCrossbowLoad, 50);
                            scr39_SplitString(scrStringExt("use_bolt_on_crossbow_chased", 0, 0, 0));
                            scr39_RemoveObject("THE CROSSBOW BOLT");
                            scr39_CombineObjects("THE CROSSBOW", "THE ARMED CROSSBOW");
                        }
                        else if (item1 == item2)
                        {
                            scr39_SplitString(scrStringVal("use_on_itself", scr39_ItemGetName(item1)));
                        }
                        else
                        {
                            scr39_SplitString(o39__Cursor.strKillerOnScreen);
                        }
                    }
                    
                    break;
                }
            }
        }
    }
    else
    {
        for (i = 0; i < 6; i++)
        {
            if (x > (invx + (i * 48)) && x < (invx + ((i + 1) * 48)))
            {
                j = o39__Game.invDispStart + i;
                
                if (o39__Game.inv[j] != "")
                {
                    o39__Game.item2 = o39__Game.inv[j];
                    
                    with (o39__Game)
                    {
                        state = 1;
                        
                        if (item1 == "THE KNIFE" && item2 == "THE DOLL")
                        {
                            scrSfx(o39__Game.soundCutOpen, 50);
                            scr39_SplitString(scrString("use_knife_doll"));
                            scr39_RemoveObject("THE DOLL");
                            scr39_TakeObject("THE ALUMINUM KEY");
                        }
                        else if ((item1 == "THE HOOK" || item1 == "THE POOL CUE") && (item2 == "THE POOL CUE" || item2 == "THE HOOK") && item1 != item2)
                        {
                            scr39_SplitString(scrString("use_hook_pool_cue"));
                        }
                        else if ((item1 == "THE DUCT TAPE" || item1 == "THE POOL CUE") && (item2 == "THE POOL CUE" || item2 == "THE DUCT TAPE") && item1 != item2)
                        {
                            scr39_SplitString(scrString("use_tape_pool_cue"));
                        }
                        else if ((item1 == "THE DUCT TAPE" || item1 == "THE HOOK") && (item2 == "THE HOOK" || item2 == "THE DUCT TAPE") && item1 != item2)
                        {
                            scrSfx(o39__Game.soundTapeTogether, 50);
                            scr39_SplitString(scrString("use_tape_hook"));
                            
                            if (item2 == "THE HOOK")
                            {
                                scr39_RemoveObject("THE DUCT TAPE");
                                scr39_CombineObjects("THE HOOK", "THE TAPED HOOK");
                            }
                            else
                            {
                                scr39_RemoveObject("THE HOOK");
                                scr39_CombineObjects("THE DUCT TAPE", "THE TAPED HOOK");
                            }
                        }
                        else if (item1 == "THE BATTERIES" && item2 == "THE FLASHLIGHT")
                        {
                            scrSfx(o39__Game.soundChargeFlashlight, 50);
                            scr39_SplitString(scrString("use_batteries_flashlight"));
                            scr39_RemoveObject("THE BATTERIES");
                            scr39_CombineObjects("THE FLASHLIGHT", "THE LIT FLASHLIGHT");
                        }
                        else if ((item1 == "THE TAPED HOOK" && item2 == "THE POOL CUE") || (item1 == "THE POOL CUE" && item2 == "THE TAPED HOOK"))
                        {
                            scrSfx(o39__Game.soundTapeTogether, 50);
                            scr39_SplitString(scrString("use_taped_hook_pool_cue"));
                            scr39_RemoveObject("THE TAPED HOOK");
                            scr39_CombineObjects("THE POOL CUE", "THE HOOKED POLE");
                        }
                        else if (item1 == "THE CROSSBOW BOLT" && item2 == "THE CROSSBOW")
                        {
                            scrSfx(o39__Game.soundCrossbowLoad, 50);
                            scr39_SplitString(scrString("use_bolt_crossbow"));
                            scr39_RemoveObject("THE CROSSBOW BOLT");
                            scr39_CombineObjects("THE CROSSBOW", "THE ARMED CROSSBOW");
                        }
                        else if (item1 == "THE PEROXIDE" && item2 == "THE BOWL")
                        {
                            if (hasRecipe)
                            {
                                scrSfx(o39__Game.soundMixPotion, 50);
                                scr39_SplitString(scrString("use_peroxide_bowl"));
                                scr39_RemoveObject("THE PEROXIDE");
                                scr39_CombineObjects("THE BOWL", "THE BOWL WITH ONE INGREDIENT");
                            }
                            else
                            {
                                scr39_SplitString(o39__Cursor.strNoReason);
                            }
                        }
                        else if ((item1 == "THE PEROXIDE" && item2 == "THE TEA TREE OIL") || item2 == "THE CIGAR BUTT")
                        {
                            if (hasRecipe)
                                scr39_SplitString(scrString("use_ingredient_on_other"));
                            else
                                scr39_SplitString(o39__Cursor.strNoReason);
                        }
                        else if ((item1 == "THE TEA TREE OIL" && item2 == "THE CIGAR BUTT") || item2 == "THE PEROXIDE")
                        {
                            if (hasRecipe)
                                scr39_SplitString(scrString("use_ingredient_on_other"));
                            else
                                scr39_SplitString(o39__Cursor.strNoReason);
                        }
                        else if ((item1 == "THE CIGAR BUTT" && item2 == "THE TEA TREE OIL") || item2 == "THE PEROXIDE")
                        {
                            if (hasRecipe)
                                scr39_SplitString(scrString("use_ingredient_on_other"));
                            else
                                scr39_SplitString(o39__Cursor.strNoReason);
                        }
                        else if (item1 == "THE TEA TREE OIL" && item2 == "THE BOWL")
                        {
                            if (hasRecipe)
                            {
                                scrSfx(o39__Game.soundMixPotion, 50);
                                scr39_SplitString(scrString("use_teatree_bowl"));
                                scr39_RemoveObject("THE TEA TREE OIL");
                                scr39_CombineObjects("THE BOWL", "THE BOWL WITH ONE INGREDIENT");
                            }
                            else
                            {
                                scr39_SplitString(o39__Cursor.strNoReason);
                            }
                        }
                        else if (item1 == "THE CIGAR BUTT" && item2 == "THE BOWL")
                        {
                            if (hasRecipe)
                            {
                                scrSfx(o39__Game.soundMixPotion, 50);
                                scr39_SplitString(scrString("use_cigar_bowl"));
                                scr39_RemoveObject("THE CIGAR BUTT");
                                scr39_CombineObjects("THE BOWL", "THE BOWL WITH ONE INGREDIENT");
                            }
                            else
                            {
                                scr39_SplitString(o39__Cursor.strNoReason);
                            }
                        }
                        else if (item1 == "THE PEROXIDE" && item2 == "THE BOWL WITH ONE INGREDIENT")
                        {
                            scrSfx(o39__Game.soundMixPotion, 50);
                            scr39_SplitString(scrString("use_peroxide_bowl"));
                            scr39_RemoveObject("THE PEROXIDE");
                            scr39_CombineObjects("THE BOWL WITH ONE INGREDIENT", "THE BOWL WITH TWO INGREDIENTS");
                        }
                        else if (item1 == "THE TEA TREE OIL" && item2 == "THE BOWL WITH ONE INGREDIENT")
                        {
                            scrSfx(o39__Game.soundMixPotion, 50);
                            scr39_SplitString(scrString("use_teatree_bowl"));
                            scr39_RemoveObject("THE TEA TREE OIL");
                            scr39_CombineObjects("THE BOWL WITH ONE INGREDIENT", "THE BOWL WITH TWO INGREDIENTS");
                        }
                        else if (item1 == "THE CIGAR BUTT" && item2 == "THE BOWL WITH ONE INGREDIENT")
                        {
                            scrSfx(o39__Game.soundMixPotion, 50);
                            scr39_SplitString(scrString("use_cigar_bowl"));
                            scr39_RemoveObject("THE CIGAR BUTT");
                            scr39_CombineObjects("THE BOWL WITH ONE INGREDIENT", "THE BOWL WITH TWO INGREDIENTS");
                        }
                        else if (item1 == "THE PEROXIDE" && item2 == "THE BOWL WITH TWO INGREDIENTS")
                        {
                            scrSfx(o39__Game.soundMixPotion, 50);
                            scr39_SplitString(scrString("use_peroxide_bowl"));
                            scr39_RemoveObject("THE PEROXIDE");
                            scr39_CombineObjects("THE BOWL WITH TWO INGREDIENTS", "THE FUNGICIDE");
                        }
                        else if (item1 == "THE TEA TREE OIL" && item2 == "THE BOWL WITH TWO INGREDIENTS")
                        {
                            scrSfx(o39__Game.soundMixPotion, 50);
                            scr39_SplitString(scrString("use_teatree_bowl"));
                            scr39_RemoveObject("THE TEA TREE OIL");
                            scr39_CombineObjects("THE BOWL WITH TWO INGREDIENTS", "THE FUNGICIDE");
                        }
                        else if (item1 == "THE CIGAR BUTT" && item2 == "THE BOWL WITH TWO INGREDIENTS")
                        {
                            scrSfx(o39__Game.soundMixPotion, 50);
                            scr39_SplitString(scrString("use_cigar_bowl"));
                            scr39_RemoveObject("THE CIGAR BUTT");
                            scr39_CombineObjects("THE BOWL WITH TWO INGREDIENTS", "THE FUNGICIDE");
                        }
                        else if (item1 == "THE SPOON" && item2 == "THE BOWL")
                        {
                            scr39_SplitString(scrString("use_spoon_bowl"));
                        }
                        else if (item1 == "THE SPOON" && (item2 == "THE BOWL WITH ONE INGREDIENT" || item2 == "THE BOWL WITH TWO INGREDIENTS" || item2 == "THE FUNGICIDE"))
                        {
                            scr39_SplitString(scrString("use_spoon_bowl_ingredient"));
                        }
                        else if (item1 == item2)
                        {
                            scr39_SplitString(scrStringVal("use_on_itself", scr39_ItemGetName(item1)));
                        }
                        else
                        {
                            scr39_SplitString(scrStringFormat(scrString("use_nothing_happens"), scr39_ItemGetName(item1), scr39_ItemGetName(item2)));
                        }
                    }
                    
                    break;
                }
            }
        }
    }
}
