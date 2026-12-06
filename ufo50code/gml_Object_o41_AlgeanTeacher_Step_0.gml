event_inherited();

if (!verify(o41_Game))
    exit;

if (prevNPC == -4 && global.mmNPC == id)
    talkTrigger = true;

prevNPC = global.mmNPC;

if (talkTrigger)
{
    talkTrigger = false;
    o41_Game.algeanLessons++;
    
    if (o41_Game.algeanLessons == 7)
        scr41_NPCForget(id);
    
    if (o41_Game.algeanLessons == 2)
    {
        requestShortText = false;
        requestShortText[0] = scrStringExt("algean_wise_2_1", "*", DIALOGUE_LENGTH, 0);
        requestShortText[1] = scrStringExt("algean_wise_2_2", "*", DIALOGUE_LENGTH, 0);
        requestShortText[2] = scrStringExt("algean_wise_2_3", "*", DIALOGUE_LENGTH, 0);
        requestShortText[3] = scrStringExt("algean_wise_2_4", "*", DIALOGUE_LENGTH, 0);
        requestShortText[4] = scrStringExt("algean_wise_2_5", "*", DIALOGUE_LENGTH, 0);
        requestShortText[5] = scrStringExt("algean_wise_2_6", "*", DIALOGUE_LENGTH, 0);
        requestShortText[6] = scrStringExt("algean_wise_2_7", "*", DIALOGUE_LENGTH, 0);
        requestShortText[7] = scrStringExt("algean_wise_2_8", "*", DIALOGUE_LENGTH, 0);
    }
    
    if (o41_Game.algeanLessons == 3)
    {
        requestShortText = false;
        requestShortText[0] = scrStringExt("algean_wise_3_1", "*", DIALOGUE_LENGTH, 0);
        requestShortText[1] = scrStringExt("algean_wise_3_2", "*", DIALOGUE_LENGTH, 0);
        requestShortText[2] = scrStringExt("algean_wise_3_3", "*", DIALOGUE_LENGTH, 0);
        requestShortText[3] = scrStringExt("algean_wise_3_4", "*", DIALOGUE_LENGTH, 0);
        requestShortText[4] = scrStringExt("algean_wise_3_5", "*", DIALOGUE_LENGTH, 0);
        requestShortText[5] = scrStringExt("algean_wise_3_6", "*", DIALOGUE_LENGTH, 0);
        requestShortText[6] = scrStringExt("algean_wise_3_7", "*", DIALOGUE_LENGTH, 0);
    }
    
    if (o41_Game.algeanLessons == 4)
    {
        requestShortText = false;
        requestShortText[0] = scrStringExt("algean_wise_4_1", "*", DIALOGUE_LENGTH, 0);
        requestShortText[1] = scrStringExt("algean_wise_4_2", "*", DIALOGUE_LENGTH, 0);
        requestShortText[2] = scrStringExt("algean_wise_4_3", "*", DIALOGUE_LENGTH, 0);
        requestShortText[3] = scrStringExt("algean_wise_4_4", "*", DIALOGUE_LENGTH, 0);
        requestShortText[4] = scrStringExt("algean_wise_4_5", "*", DIALOGUE_LENGTH, 0);
        requestShortText[5] = scrStringExt("algean_wise_4_6", "*", DIALOGUE_LENGTH, 0);
        requestShortText[6] = scrStringExt("algean_wise_4_7", "*", DIALOGUE_LENGTH, 0);
        requestShortText[7] = scrStringExt("algean_wise_4_8", "*", DIALOGUE_LENGTH, 0);
    }
    
    if (o41_Game.algeanLessons == 5)
    {
        requestShortText = false;
        requestShortText[0] = scrStringExt("algean_wise_5_1", "*", DIALOGUE_LENGTH, 0);
        requestShortText[1] = scrStringExt("algean_wise_5_2", "*", DIALOGUE_LENGTH, 0);
        requestShortText[2] = scrStringExt("algean_wise_5_3", "*", DIALOGUE_LENGTH, 0);
        requestShortText[3] = scrStringExt("algean_wise_5_4", "*", DIALOGUE_LENGTH, 0);
        requestShortText[4] = scrStringExt("algean_wise_5_5", "*", DIALOGUE_LENGTH, 0);
        requestShortText[5] = scrStringExt("algean_wise_5_6", "*", DIALOGUE_LENGTH, 0);
        requestShortText[6] = scrStringExt("algean_wise_5_7", "*", DIALOGUE_LENGTH, 0);
        requestShortText[7] = scrStringExt("algean_wise_5_8", "*", DIALOGUE_LENGTH, 0);
        requestShortText[8] = scrStringExt("algean_wise_5_9", "*", DIALOGUE_LENGTH, 0);
        requestShortText[9] = scrStringExt("algean_wise_5_10", "*", DIALOGUE_LENGTH, 0);
        requestShortText[10] = scrStringExt("algean_wise_5_11", "*", DIALOGUE_LENGTH, 0);
    }
    
    if (o41_Game.algeanLessons == 6)
    {
        requestShortText = false;
        requestShortText[0] = scrStringExt("algean_wise_6_1", "*", DIALOGUE_LENGTH, 0);
        requestShortText[1] = scrStringExt("algean_wise_6_2", "*", DIALOGUE_LENGTH, 0);
        requestShortText[2] = scrStringExt("algean_wise_6_3", "*", DIALOGUE_LENGTH, 0);
        requestShortText[3] = scrStringExt("algean_wise_6_4", "*", DIALOGUE_LENGTH, 0);
        requestShortText[4] = scrStringExt("algean_wise_6_5", "*", DIALOGUE_LENGTH, 0);
        requestShortText[5] = scrStringExt("algean_wise_6_6", "*", DIALOGUE_LENGTH, 0);
        requestShortText[6] = scrStringExt("algean_wise_6_7", "*", DIALOGUE_LENGTH, 0);
        requestShortText[7] = scrStringExt("algean_wise_6_8", "*", DIALOGUE_LENGTH, 0);
    }
    
    if (o41_Game.algeanLessons >= 7)
    {
        requestText = false;
        requestText[0] = scrStringExt("algean_wise_7_1", "*", DIALOGUE_LENGTH, 0);
        requestText[1] = scrStringExt("algean_wise_7_2", "*", DIALOGUE_LENGTH, 0);
        requestShortText = false;
        requestShortText = requestText;
        requestStars = 5;
    }
}
