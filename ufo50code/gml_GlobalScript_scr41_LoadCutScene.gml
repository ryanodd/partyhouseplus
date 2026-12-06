function scr41_LoadCutScene(arg0)
{
    if (!verify(o41_Mini))
        exit;
    
    with (o41_Mini)
    {
        controller = 0;
        scrInputClear();
        deltaX = 0;
        inCrouch = false;
        hurtTimer = 0;
    }
    
    scr41_Freeze();
    cutIndex = -1;
    cutDialogue = false;
    cutReward = false;
    cutTalkAgain = false;
    cutGivingPermission = false;
    futureState = STATE_CUTSCENE;
    
    if (arg0 == -1)
    {
        if (verify(global.mmNPC))
        {
            var completed = false;
            var requestGiven = false;
            
            if (is_array(npcMemory))
            {
                for (var i = 0; i < array_length(o41_Game.npcMemory); i++)
                {
                    if (npcMemory[i] == global.mmNPC.requestGivenMemory)
                        requestGiven = true;
                    
                    if (npcMemory[i] == global.mmNPC.completedMemory)
                        completed = true;
                }
            }
            
            var correctObj = false;
            
            if (is_array(global.mmNPC.requestObj))
            {
                for (var i = 0; i < array_length(global.mmNPC.requestObj); i++)
                {
                    if (global.mmNPC.requestObj[i] == global.mmObj.type)
                        correctObj = true;
                }
            }
            else if (global.mmNPC.requestObj == global.mmObj.type)
            {
                correctObj = true;
            }
            
            var readyToFulfillRequest;
            
            if (correctObj || (global.mmNPC.requestEvent && o41_Game.eventTracker[global.mmNPC.requestEvent]) || (global.mmNPC.requestStars && global.mmStars >= global.mmNPC.requestStars))
                readyToFulfillRequest = true;
            else
                readyToFulfillRequest = false;
            
            if (global.mmNPC.hasRequestReward)
            {
                if (requestGiven)
                {
                    if (completed)
                    {
                        scr41_CutAddFromNPC(global.mmNPC.passiveText);
                    }
                    else if (readyToFulfillRequest)
                    {
                        if (!cutGavePermission && global.mmNPC.requestStars && global.mmStars >= global.mmNPC.requestStars)
                        {
                            scr41_CutAddAlt(-4, scrStringVal("pay_shinies", global.mmNPC.requestStars), 16777215, -4);
                            cutGivingPermission = true;
                        }
                        else
                        {
                            if (global.mmNPC.completedScene)
                                arg0 = global.mmNPC.completedScene;
                            else
                                scr41_CutAddFromNPC(global.mmNPC.completedText);
                            
                            if (!global.mmNPC.rewardRepeated)
                            {
                                var arraySize;
                                
                                if (is_array(npcMemory))
                                    arraySize = array_length(npcMemory);
                                else
                                    arraySize = 0;
                                
                                npcMemory[arraySize] = global.mmNPC.completedMemory;
                            }
                            
                            if (correctObj && global.mmNPC.requestObjDisappear)
                                scr41_ObjectRemove(global.mmObj);
                            
                            if (correctObj && global.mmNPC.requestObjDisappear)
                            {
                                global.mmNPC.objGiven = global.mmObj.type;
                                scr41_ObjectClear(global.mmObj);
                            }
                            
                            if (global.mmNPC.requestStars)
                                global.mmStars -= global.mmNPC.requestStars;
                            
                            cutReward = true;
                        }
                    }
                    else
                    {
                        scr41_CutAddFromNPC(global.mmNPC.requestShortText);
                    }
                }
                else
                {
                    if (global.mmNPC.mustRequest || !readyToFulfillRequest)
                    {
                        if (global.mmNPC.requestScene)
                            arg0 = global.mmNPC.requestScene;
                        else
                            scr41_CutAddFromNPC(global.mmNPC.requestText);
                    }
                    
                    var arraySize;
                    
                    if (is_array(npcMemory))
                        arraySize = array_length(npcMemory);
                    else
                        arraySize = 0;
                    
                    npcMemory[arraySize] = global.mmNPC.requestGivenMemory;
                    
                    if (readyToFulfillRequest)
                        cutTalkAgain = true;
                }
            }
            else if (global.mmNPC.merchant)
            {
                if (cutBuyingStuff)
                {
                    scr41_CutAdd(-4, " ", 16777215, -4);
                }
                else
                {
                    scr41_CutAddFromNPC(global.mmNPC.passiveText);
                    cutTalkAgain = true;
                }
            }
            else if (!completed)
            {
                if (global.mmNPC.completedScene)
                    arg0 = global.mmNPC.completedScene;
                else if (global.mmNPC.completedText != "")
                    scr41_CutAddFromNPC(global.mmNPC.completedText);
                else
                    scr41_CutAddFromNPC(global.mmNPC.passiveText);
                
                if (!global.mmNPC.rewardRepeated)
                {
                    var arraySize;
                    
                    if (is_array(npcMemory))
                        arraySize = array_length(npcMemory);
                    else
                        arraySize = 0;
                    
                    npcMemory[arraySize] = global.mmNPC.completedMemory;
                }
                
                cutReward = true;
            }
            else
            {
                scr41_CutAddFromNPC(global.mmNPC.passiveText);
            }
        }
        else
        {
            futureState = state;
            exit;
        }
    }
    
    if (arg0 == -2)
    {
        if (verify(global.mmNPC))
            scr41_CutAddAlt(global.mmNPC, global.mmNPC.passiveText, global.mmNPC.dialogueColor, -4);
    }
    
    if (arg0 == CUT_INTRO)
    {
        scr41_CutAdd(o41_Babysitter, "cut_intro_1", global.palette[14], -4);
        scr41_CutAdd(o41_Mini, "cut_intro_2", 16777215, -4);
        scr41_CutAdd(o41_Babysitter, "cut_intro_3", global.palette[14], -4);
        scr41_CutAdd(o41_Babysitter, "cut_intro_4", global.palette[14], -4);
        scr41_CutAdd(-4, -4, -4, 5);
        scr41_CutAdd(-4, -4, -4, 7);
        scr41_CutAdd(-4, -4, -4, 8);
        scr41_CutAdd(o41_Mini, "cut_intro_7", 16777215, -4);
        scr41_CutAdd(-4, -4, -4, 9);
        scr41_CutAdd(-4, -4, -4, 8);
        scr41_CutAdd(-4, -4, -4, 10);
        var i = scr41_CutAdd(-4, "cut_intro_8", global.palette[4], 6);
        scr41_CutAdd(o41_Mini, "cut_intro_9", 16777215, 36);
        scr41_CutAdd(o41_Max, "cut_intro_11", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_intro_12", 16777215, -4);
        scr41_CutAdd(o41_Max, "cut_intro_13", global.palette[2], -4);
        scr41_CutAdd(o41_Max, "cut_intro_14", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_intro_15", 16777215, -4);
        scr41_CutAdd(o41_Max, "cut_intro_16", global.palette[2], -4);
        scr41_CutAdd(o41_Max, "cut_intro_17", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_intro_18", 16777215, -4);
        scr41_CutAdd(o41_Max, "cut_intro_19", global.palette[2], -4);
        scr41_CutAdd(-4, -4, -4, 2);
    }
    
    if (arg0 == CUT_MAX_CHAT_1)
    {
        scr41_CutAdd(o41_Mini, "cut_max_chat_101", 16777215, -4);
        scr41_CutAdd(o41_Mini, "cut_max_chat_102", 16777215, -4);
        scr41_CutAdd(o41_Max, "cut_max_chat_103", global.palette[2], -4);
        scr41_CutAdd(o41_Max, "cut_max_chat_105", global.palette[2], -4);
        scr41_CutAdd(-4, -4, -4, 4);
    }
    
    if (arg0 == CUT_MAX_CHAT_TIP)
    {
        var tipID = eventTracker[EVENT_MAX_CHAT_TIP];
        var stringID = "cut_max_tip_" + string(tipID);
        
        if (tipID == 1 && eventTracker[EVENT_MAX_FLED])
            stringID += "_alt";
        
        if (tipID == 4 && global.mmUpgrades[UP_SMELL])
            stringID += "_alt";
        
        if (tipID == 6 && global.mmUpgrades[UP_ARMOR])
            stringID += "_alt";
        
        if (tipID == 7 && global.mmUpgrades[UP_WINGS])
        {
            stringID += "_alt";
        }
        else if (tipID == 7)
        {
            var add = scrChoose("", "_1", "_2");
            stringID += add;
        }
        
        scr41_CutAdd(o41_Max, stringID, global.palette[2], -4);
    }
    
    if (arg0 == CUT_OLD_LADY_CHAT_1)
    {
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_101", global.palette[4], -4);
        scr41_CutAdd(o41_Mini, "cut_old_lady_chat_102", 16777215, -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_103", global.palette[4], -4);
        scr41_CutAdd(o41_Mini, "cut_old_lady_chat_105", 16777215, -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_106", global.palette[4], -4);
        scr41_CutAddAlt(o41_NPC1, scrStringVal("cut_old_lady_chat_108", ELEANOR_PRICE), global.palette[4], -4);
        scr41_CutAdd(o41_Mini, "cut_old_lady_chat_111", 16777215, -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_112", global.palette[4], -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_113", global.palette[4], -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_114", global.palette[4], -4);
    }
    
    if (arg0 == CUT_MAX_CHAT_2)
        scr41_CutAdd(o41_Max, "cut_max_chat_201", global.palette[2], -4);
    
    if (arg0 == CUT_MAX_CHAT_3)
        scr41_CutAdd(o41_Max, "cut_max_chat_301", global.palette[2], -4);
    
    if (arg0 == CUT_MAX_CHAT_4)
    {
        scr41_CutAdd(o41_Max, "cut_max_chat_402", global.palette[2], -4);
        scr41_CutAdd(o41_Max, "cut_max_chat_403", global.palette[2], -4);
        scr41_CutAdd(-4, -4, -4, 4);
    }
    
    if (arg0 == CUT_MAX_CHAT_5)
    {
        scr41_CutAdd(o41_Max, "cut_max_chat_501", global.palette[2], -4);
        scr41_CutAdd(o41_Max, "cut_max_chat_503", global.palette[2], -4);
    }
    
    if (arg0 == CUT_MAX_CHAT_6)
    {
        scr41_CutAdd(o41_Max, "cut_max_chat_601", global.palette[2], -4);
        scr41_CutAdd(o41_Max, "cut_max_chat_602", global.palette[2], -4);
    }
    
    if (arg0 == CUT_MAX_FLED)
    {
        scr41_CutAdd(o41_Max, "cut_max_fled_1", global.palette[2], -4);
        scr41_CutAdd(o41_Max, "cut_max_fled_3", global.palette[2], -4);
    }
    
    if (arg0 == CUT_MAX_DIED)
    {
        scr41_CutAdd(o41_Max, "cut_max_died_1", global.palette[2], -4);
        scr41_CutAdd(o41_Max, "cut_max_died_2", global.palette[2], -4);
        scr41_CutAdd(-4, -4, -4, 2);
    }
    
    if (arg0 == CUT_OLD_LADY_CHAT_2)
    {
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_201", global.palette[4], -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_203", global.palette[4], -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_204", global.palette[4], -4);
        scr41_CutAdd(o41_Mini, "cut_old_lady_chat_206", 16777215, -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_207", global.palette[4], -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_209", global.palette[4], -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_210", global.palette[4], -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_211", global.palette[4], -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_212", global.palette[4], -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_215", global.palette[4], -4);
        scr41_CutAdd(o41_NPC1, "cut_old_lady_chat_216", global.palette[4], -4);
    }
    
    if (arg0 == CUT_PLASKNIGHT_DOOR)
    {
        scr41_CutAdd(global.mmNPC, "cut_plasknight_door_1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_plasknight_door_2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_Mini, "cut_plasknight_door_3", 16777215, -4);
        scr41_CutAdd(global.mmNPC, "cut_plasknight_door_5", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_plasknight_door_6", global.mmNPC.dialogueColor, -4);
    }
    
    if (arg0 == CUT_PLASKNIGHT_BOOK)
    {
        scr41_CutAdd(global.mmNPC, "cut_plasknight_book_q1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_plasknight_book_q2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_Mini, "cut_plasknight_book_q3", 16777215, -4);
        scr41_CutAdd(global.mmNPC, "cut_plasknight_book_q6", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_plasknight_book_q8", global.mmNPC.dialogueColor, -4);
    }
    
    if (arg0 == CUT_ENDING)
    {
        scr41_CutAdd(-4, -4, -4, 12);
        scr41_CutAdd(o41_Mini, "cut_ending_1", 16777215, -4);
        scr41_CutAdd(o41_Max, "cut_ending_2", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_ending_3", 16777215, -4);
        scr41_CutAdd(o41_Mini, "cut_ending_4", 16777215, -4);
        scr41_CutAdd(o41_Max, "cut_ending_5", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_ending_6", 16777215, -4);
        scr41_CutAdd(o41_Max, "cut_ending_7", global.palette[2], -4);
        scr41_CutAdd(-4, -4, -4, 13);
        scr41_CutAdd(-4, -4, -4, 14);
    }
    
    if (arg0 == CUT_CHERRY_ENDING)
    {
        scr41_CutAdd(-4, -4, -4, 12);
        scr41_CutAdd(o41_Mini, "cut_cherry_ending_1", 16777215, -4);
        scr41_CutAdd(o41_Mini, "cut_cherry_ending_2", 16777215, -4);
        scr41_CutAdd(o41_Mini, "cut_cherry_ending_3", 16777215, -4);
        scr41_CutAdd(o41_Max, "cut_cherry_ending_4", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_cherry_ending_5", 16777215, -4);
        scr41_CutAdd(o41_Max, "cut_cherry_ending_6", global.palette[2], -4);
        scr41_CutAdd(o41_Max, "cut_cherry_ending_7", global.palette[2], -4);
        scr41_CutAdd(o41_Max, "cut_cherry_ending_8", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_cherry_ending_9", 16777215, -4);
        scr41_CutAdd(o41_Mini, "cut_cherry_ending_10", 16777215, -4);
        scr41_CutAdd(o41_Max, "cut_cherry_ending_11", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_cherry_ending_12", 16777215, -4);
        scr41_CutAdd(o41_Max, "cut_cherry_ending_13", global.palette[2], -4);
        scr41_CutAdd(-4, -4, -4, 14);
    }
    
    if (arg0 == CUT_MEET_KING)
    {
        eventTracker[EVENT_MET_KING] = true;
        scr41_CutAdd(o41_KingMittens, "cut_meet_king_1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_Mini, "cut_meet_king_2", 16777215, -4);
        scr41_CutAdd(o41_KingMittens, "cut_meet_king_3", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittens, "cut_meet_king_4", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittens, "cut_meet_king_5", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittens, "cut_meet_king_6", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_GearFace, "cut_meet_king_7", global.palette[3], -4);
        scr41_CutAdd(o41_KingMittens, "cut_meet_king_8", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittens, "cut_meet_king_9", global.mmNPC.dialogueColor, -4);
        scr41_CutAddAlt(o41_KingMittens, scrStringExt("cut_meet_king_10", KING_PRICE, DIALOGUE_LENGTH, 0), global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittens, "cut_meet_king_11", global.mmNPC.dialogueColor, -4);
        
        if (global.mmStars < KING_PRICE)
            scr41_CutAdd(o41_KingMittens, "cut_meet_king_12", global.mmNPC.dialogueColor, -4);
    }
    
    if (arg0 == CUT_PAY_KING)
    {
        scr41_CutAdd(o41_KingMittens, "cut_pay_king_1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittens, "cut_pay_king_2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittens, "cut_pay_king_3", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_Mini, "cut_pay_king_4", 16777215, -4);
        scr41_CutAdd(o41_KingMittens, "cut_pay_king_5", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittens, "cut_pay_king_6", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittens, "cut_pay_king_7", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 3);
        scr41_CutAdd(o41_MaxTiedUp, "cut_pay_king_8", global.palette[2], -4);
        scr41_CutAdd(-4, -4, -4, 8);
        scr41_CutAdd(o41_Mini, "cut_pay_king_9", 16777215, -4);
        scr41_CutAdd(o41_KingMittens, "cut_pay_king_10", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittens, "cut_pay_king_11", global.mmNPC.dialogueColor, -4);
        scr41_CutAddAlt(o41_KingMittens, scrStringExt("cut_pay_king_12", KING_PRICE, DIALOGUE_LENGTH, 0), global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 8);
        scr41_CutAdd(o41_Mini, "cut_pay_king_13", 16777215, -4);
        scr41_CutAdd(o41_KingMittens, "cut_pay_king_14", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittens, "cut_pay_king_15", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 15);
    }
    
    if (arg0 == CUT_KING_RELENTS)
    {
        scr41_CutAdd(o41_KingMittensB, "cut_king_relents_1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittensB, "cut_king_relents_2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittensB, "cut_king_relents_3", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_KingMittensB, "cut_king_relents_4", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 16);
    }
    
    if (arg0 == CUT_KING_RELENTS_AGAIN)
    {
        scr41_CutAdd(o41_KingMittensB, "cut_king_relents_b1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 16);
    }
    
    if (arg0 == CUT_PLASKNIGHT_CITY)
    {
        scr41_CutAdd(global.mmNPC, "cut_plasknight_city_q1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_Mini, "cut_plasknight_city_q2", 16777215, -4);
        scr41_CutAdd(global.mmNPC, "cut_plasknight_city_q3", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_Mini, "cut_plasknight_city_q4", 16777215, -4);
        scr41_CutAdd(global.mmNPC, "cut_plasknight_city_q5", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_plasknight_city_q6", global.mmNPC.dialogueColor, -4);
    }
    
    if (arg0 == CUT_PLASKNIGHT_CITY2)
    {
        scr41_CutAdd(global.mmNPC, "cut_plasknight_city_c1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_plasknight_city_c2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 17);
    }
    
    if (arg0 == CUT_SPIDER_REQUEST)
    {
        scr41_CutAdd(o41_Spider, "cut_spider_request_1", global.palette[12], -4);
        scr41_CutAdd(-4, "cut_spider_request_2", 16777215, -4);
        scr41_CutAdd(o41_Spider, "cut_spider_request_3", global.palette[12], -4);
        scr41_CutAdd(o41_Spider, "cut_spider_request_4", global.palette[12], -4);
        scr41_CutAdd(o41_Spider, "cut_spider_request_5", global.palette[12], -4);
        scr41_CutAdd(o41_Spider, "cut_spider_request_6", global.palette[12], -4);
        scr41_CutAdd(o41_Spider, "cut_spider_request_7", global.palette[12], -4);
        scr41_CutAdd(o41_Spider, "cut_spider_request_8", global.palette[12], -4);
        scr41_CutAdd(o41_Spider, "cut_spider_request_9", global.palette[12], -4);
        scr41_CutAdd(o41_Spider, "cut_spider_request_10", global.palette[12], -4);
        scr41_CutAdd(o41_Spider, "cut_spider_request_11", global.palette[12], -4);
        scr41_CutAdd(o41_Spider, "cut_spider_request_12", global.palette[12], -4);
    }
    
    if (arg0 == CUT_ENGINEER)
    {
        scr41_CutAdd(global.mmNPC, "cut_engineer_q1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_engineer_q2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_engineer_q3", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_engineer_q4", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_engineer_q5", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_engineer_q6", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_engineer_q7", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 18);
    }
    
    if (arg0 == CUT_WILLIAM_CHAT_1)
    {
        eventTracker[EVENT_TALK_TO_WILLIAM] = true;
        scr41_CutAdd(o41_OldMan, "cut_william_chat_101", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_william_chat_102", 16777215, -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_103", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_104", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_105", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_106", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_william_chat_107", 16777215, -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_108", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_109", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_110", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_111", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_112", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_113", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_william_chat_114", 16777215, -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_115", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_116", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_117", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_118", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_119", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_120", global.palette[2], -4);
    }
    
    if (arg0 == CUT_WILLIAM_CHAT_2)
    {
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c1", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c2", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c3", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c4", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c5", global.palette[2], -4);
        scr41_CutAdd(o41_Mini, "cut_william_chat_c6", 16777215, -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c7", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c8", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c9", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c10", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c11", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c12", global.palette[2], -4);
        scr41_CutAdd(o41_OldMan, "cut_william_chat_c13", global.palette[2], -4);
    }
    
    if (arg0 == CUT_SCIENTIST_COMPLETE)
    {
        scr41_CutAdd(global.mmNPC, "hexan_inv_q1", 16777215, -4);
        scr41_CutAdd(global.mmNPC, "hexan_inv_q2", 16777215, -4);
        scr41_CutAdd(global.mmNPC, "hexan_inv_q3", 16777215, -4);
        scr41_CutAdd(-4, -4, -4, 19);
        scr41_CutAdd(global.mmNPC, "hexan_inv_q4", 16777215, -4);
        scr41_CutAdd(-4, -4, -4, 20);
    }
    
    if (arg0 == CUT_HEXAN_FIRST_MEET)
    {
        scr41_CutAdd(global.mmNPC, "hexan_first_meet_1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "hexan_first_meet_2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "hexan_first_meet_3", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "hexan_first_meet_4", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "hexan_first_meet_5", global.mmNPC.dialogueColor, -4);
        var n;
        
        if (is_array(hexanDialogue))
            n = array_length(hexanDialogue);
        else
            n = 0;
        
        if (!global.mmObjUnder.on)
        {
            hexanDialogue[n][0] = smallX;
            hexanDialogue[n][1] = smallY;
        }
        else
        {
            hexanDialogue[n][0] = global.mmObjUnder.seed;
        }
        
        hexanDialogue[n][2] = 1;
    }
    
    if (arg0 == CUT_ALGEAN_FIRST_MEET)
    {
        scr41_CutAdd(global.mmNPC, "algean_first_meet_1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "algean_first_meet_2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "algean_first_meet_3", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "algean_first_meet_4", global.mmNPC.dialogueColor, -4);
        var n;
        
        if (is_array(algeanDialogue))
            n = array_length(algeanDialogue);
        else
            n = 0;
        
        if (!global.mmObjUnder.on)
        {
            algeanDialogue[n][0] = smallX;
            algeanDialogue[n][1] = smallY;
        }
        else
        {
            algeanDialogue[n][0] = global.mmObjUnder.seed;
        }
        
        algeanDialogue[n][2] = 1;
    }
    
    if (arg0 == CUT_BELDOR_FIRST_MEET)
    {
        scr41_CutAdd(global.mmNPC, "beldor_first_meet_1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "beldor_first_meet_2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "beldor_first_meet_3", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "beldor_first_meet_4", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "beldor_first_meet_5", global.mmNPC.dialogueColor, -4);
        var n;
        
        if (is_array(beldorDialogue))
            n = array_length(beldorDialogue);
        else
            n = 0;
        
        if (!global.mmObjUnder.on)
        {
            beldorDialogue[n][0] = smallX;
            beldorDialogue[n][1] = smallY;
        }
        else
        {
            beldorDialogue[n][0] = global.mmObjUnder.seed;
        }
        
        beldorDialogue[n][2] = 1;
    }
    
    if (arg0 == CUT_MOLDOK_FIRST_MEET)
    {
        scr41_CutAdd(global.mmNPC, "moldok_first_meet_1", global.mmNPC.dialogueColor, -4);
        var n;
        
        if (is_array(moldokDialogue))
            n = array_length(moldokDialogue);
        else
            n = 0;
        
        if (!global.mmObjUnder.on)
        {
            moldokDialogue[n][0] = smallX;
            moldokDialogue[n][1] = smallY;
        }
        else
        {
            moldokDialogue[n][0] = global.mmObjUnder.seed;
        }
        
        moldokDialogue[n][2] = 1;
    }
    
    if (arg0 == CUT_LAMPIAN_FIRST_MEET)
    {
        scr41_CutAdd(global.mmNPC, "lampian_first_meet_1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "lampian_first_meet_2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "lampian_first_meet_3", global.mmNPC.dialogueColor, -4);
        var n;
        
        if (is_array(lampianDialogue))
            n = array_length(lampianDialogue);
        else
            n = 0;
        
        if (!global.mmObjUnder.on)
        {
            lampianDialogue[n][0] = smallX;
            lampianDialogue[n][1] = smallY;
        }
        else
        {
            lampianDialogue[n][0] = global.mmObjUnder.seed;
        }
        
        lampianDialogue[n][2] = 1;
    }
    
    if (arg0 == CUT_PLASMOID_WILD)
    {
        scr41_CutAdd(global.mmNPC, "plasmoid_wild1_c1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "plasmoid_wild1_c2", global.mmNPC.dialogueColor, -4);
        
        if (!scr41_HasVisited(6200, 2835))
        {
            scr41_CutAdd(o41_Mini, "plasmoid_wild1_c3", 16777215, -4);
            scr41_CutAdd(global.mmNPC, "plasmoid_wild1_c4", global.mmNPC.dialogueColor, -4);
            scr41_CutAdd(global.mmNPC, "plasmoid_wild1_c5", global.mmNPC.dialogueColor, -4);
        }
    }
    
    if (arg0 == CUT_BABY_RETURN)
    {
        babiesReturned++;
        scr41_ReconcileEvents();
        scr41_CutAdd(global.mmNPC, "hexan11_c1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "hexan11_c2", global.mmNPC.dialogueColor, -4);
        scrSaveGame(0);
    }
    
    if (arg0 == CUT_PLASMAGE_MOUSE)
    {
        scr41_CutAdd(o41_PlasmageRat, "plasmage_mouse_c1", global.palette[6], -4);
        scr41_CutAdd(o41_PlasmageRat, "plasmage_mouse_c2", global.palette[6], -4);
        scr41_CutAdd(o41_PlasmageRat, "plasmage_mouse_c3", global.palette[6], -4);
        scr41_CutAdd(o41_PlasmageRat, "plasmage_mouse_c4", global.palette[6], -4);
        scr41_CutAdd(-4, -4, -4, 23);
    }
    
    if (arg0 == CUT_DUST_BUNNY)
    {
        scr41_CutAdd(global.mmNPC, "cut_dust_bunny_3b_c1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_dust_bunny_3b_c2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 22);
        scr41_CutAdd(global.mmNPC, "cut_dust_bunny_3b_c3", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "cut_dust_bunny_3b_c4", global.mmNPC.dialogueColor, -4);
    }
    
    if (arg0 == CUT_ANT_PLAN_1)
    {
        scr41_CutAdd(global.mmNPC, "cut_ant_plan_1", global.palette[2], -4);
        scr41_CutAdd(global.mmNPC, "cut_ant_plan_2", global.palette[2], -4);
        scr41_CutAdd(global.mmNPC, "cut_ant_plan_3", global.palette[2], -4);
        scr41_CutAdd(global.mmNPC, "cut_ant_plan_4", global.palette[2], -4);
        scr41_CutAdd(global.mmNPC, "cut_ant_plan_5", global.palette[2], -4);
    }
    
    if (arg0 == CUT_SWITCH_KEEPER)
    {
        scr41_CutAdd(-4, -4, -4, 30);
        scr41_CutAdd(global.mmNPC, "switch_keeper_c1", global.mmNPC.dialogueColor, -4);
        
        if (lampOn)
            scr41_CutAdd(global.mmNPC, "switch_keeper_c2", global.mmNPC.dialogueColor, -4);
        else
            scr41_CutAdd(global.mmNPC, "switch_keeper_c2alt", global.mmNPC.dialogueColor, -4);
        
        scr41_CutAdd(-4, -4, -4, 25);
    }
    
    if (arg0 == CUT_CONFISCATE_EXPLOSIVES)
    {
        scr41_CutAdd(global.mmNPC, "cut_confiscate_1", global.palette[3], -4);
        scr41_CutAdd(-4, -4, -4, 11);
    }
    
    if (arg0 == CUT_SELF_DESTRUCT)
    {
        scr41_CutAdd(global.mmNPC, "computer_c1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(o41_Mini, "computer_c2", 16777215, -4);
        scr41_CutAdd(global.mmNPC, "computer_c3", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 24);
    }
    
    if (arg0 == CUT_NO_PASSWORD)
    {
        scr41_CutAdd(global.mmNPC, "computer_q1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, "computer_q2", 16777215, -4);
    }
    
    if (arg0 == CUT_CLOCKKEEPER_1)
    {
        scr41_CutAdd(global.mmNPC, "clockkeeper_q1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "clockkeeper_q2", global.mmNPC.dialogueColor, -4);
    }
    
    if (arg0 == CUT_CLOCKKEEPER_2)
    {
        scr41_CutAdd(global.mmNPC, "clockkeeper2_c1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "clockkeeper2_c2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "clockkeeper2_c3", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 26);
    }
    
    if (arg0 == CUT_LIVING_SHINY)
    {
        scr41_CutAdd(-4, "living_shiny_1", global.palette[5], -4);
        scr41_CutAdd(-4, "living_shiny_2", global.palette[5], -4);
    }
    
    if (arg0 == CUT_FACE_HALF)
    {
        scr41_CutAdd(-4, -4, -4, 27);
        scr41_CutAdd(global.mmNPC, "worse_half_c1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 28);
    }
    
    if (arg0 == CUT_SAD_SPIDER)
    {
        scr41_CutAdd(-4, -4, -4, 29);
        scr41_CutAdd(global.mmNPC, "sad_spider_c1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "sad_spider_c2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "sad_spider_c3", global.mmNPC.dialogueColor, -4);
    }
    
    if (arg0 == CUT_FLYSTATION)
    {
        scr41_CutAdd(global.mmNPC, "lampian_flystation4_p1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "lampian_flystation4_p2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 31);
    }
    
    if (arg0 == CUT_ENLIGHTENED)
    {
        scr41_CutAdd(global.mmNPC, "lamppost_climb4_c1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, -4, -4, 32);
    }
    
    if (arg0 == CUT_PILOT_DEAD)
    {
        scr41_CutAdd(global.mmNPC, "algean_ship3_c1", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(global.mmNPC, "algean_ship3_c2", global.mmNPC.dialogueColor, -4);
        scr41_CutAdd(-4, "algean_ship3_c3", global.mmNPC.dialogueColor, -4);
    }
    
    if (arg0 == CUT_RETURN_BOOK)
    {
        scr41_CutAdd(-4, -4, -4, 33);
        scr41_CutAdd(-4, "cut_return_book_1", global.palette[3], -4);
        scr41_CutAdd(-4, "cut_return_book_2", global.palette[3], -4);
    }
    
    if (arg0 == CUT_GREAT_ONE)
    {
        scr41_CutAdd(-4, -4, -4, 34);
        scr41_CutAdd(o41_GreatOne, "cut_great_one_1", global.palette[3], -4);
        scr41_CutAdd(o41_GreatOne, "cut_great_one_2", global.palette[3], -4);
        scr41_CutAdd(o41_GreatOne, "cut_great_one_3", global.palette[3], -4);
        scr41_CutAdd(o41_GreatOne, "cut_great_one_4", global.palette[3], -4);
        scr41_CutAdd(o41_GreatOne, "cut_great_one_5", global.palette[3], -4);
        scr41_CutAdd(o41_GreatOne, "cut_great_one_6", global.palette[3], -4);
        scr41_CutAdd(o41_GreatOne, "cut_great_one_7", global.palette[3], -4);
        scr41_CutAdd(o41_GreatOne, "cut_great_one_8", global.palette[3], -4);
        scr41_CutAdd(-4, -4, -4, 35);
    }
    
    if (arg0 == CUT_PONGO)
    {
        scr41_CutAdd(o41_Pongo, "pongo_c1", global.palette[14], -4);
        scr41_CutAdd(o41_Mini, "pongo_c2", 16777215, -4);
        scr41_CutAdd(o41_Pongo, "pongo_c3", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c4", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c5", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c6", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c7", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c8", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c9", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c10", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c11", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c12", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c13", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c14", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c15", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c16", global.palette[14], -4);
        scr41_CutAdd(o41_Pongo, "pongo_c17", global.palette[14], -4);
    }
}
