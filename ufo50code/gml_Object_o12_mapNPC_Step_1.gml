if (kill)
    exit;

if (specialID == 2700)
{
    if (o12__Game.area == 87)
        instance_destroy();
}
else if (specialID == 6400)
{
    partyCheckFor = scr12_PartyCheckFor(o12__Game.PTYPE_DANCER);
    
    if (scr12_PartyCheckForAlive(partyCheckFor))
    {
        replace_string = true;
        new_string_index = 0;
    }
}
else if (specialID == 6401)
{
    partyCheckFor = scr12_PartyCheckFor(o12__Game.PTYPE_DANCER);
    
    if (o12__Game.storyAnne == 0)
    {
        if (scr12_PartyCheckForAlive(partyCheckFor))
        {
            replace_string = true;
            new_string_index = 1;
        }
    }
    else if (scr12_PartyCheckForAlive(partyCheckFor))
    {
        replace_string = true;
        new_string_index = 2;
    }
    else if (scr12_PartyCheckForDead(partyCheckFor))
    {
        replace_string = true;
        new_string_index = 3;
    }
}
else if (specialID == 6402)
{
    if (o12__Game.storyAnne == 0)
    {
        partyCheckFor = scr12_PartyCheckFor(o12__Game.PTYPE_DANCER);
        
        if (scr12_PartyCheckForAlive(partyCheckFor))
        {
            replace_string = true;
            new_string_index = 4;
        }
    }
    else
    {
        convoID = 34;
    }
}
else if (specialID == 6403)
{
    partyCheckFor = scr12_PartyCheckFor(o12__Game.PTYPE_DANCER);
    
    if (scr12_PartyCheckForAlive(partyCheckFor))
    {
        replace_string = true;
        new_string_index = 5;
    }
}
else if (specialID == 6404)
{
    if (o12__Game.storyAnne > 0)
        instance_destroy();
}
else if (specialID == 12000)
{
    if (o12__Game.area == 12000)
        instance_destroy();
    else if (o12__Game.area == 12001)
        str1 = o12__Game.str_npc_hotel_01;
    else if (o12__Game.area == 12002)
        str1 = o12__Game.str_npc_hotel_02;
    else if (o12__Game.area == 12003)
        str1 = o12__Game.str_npc_hotel_03;
    else if (o12__Game.area == 12004)
        instance_destroy();
    else if (o12__Game.area == 12005)
        instance_destroy();
    else if (o12__Game.area == 12006)
        instance_destroy();
    else if (o12__Game.area == 12007)
        str1 = o12__Game.str_npc_hotel_04;
    else if (o12__Game.area == 12008)
        instance_destroy();
}
else if (specialID == 12001)
{
    if (o12__Game.area == 12000)
    {
        instance_destroy();
    }
    else if (o12__Game.area == 12001)
    {
        instance_destroy();
    }
    else if (o12__Game.area == 12002)
    {
        type = 31;
        canMove = false;
    }
    else if (o12__Game.area == 12003)
    {
        type = 5;
        canMove = false;
    }
    else if (o12__Game.area == 12004)
    {
        type = 37;
        partyCheckFor = scr12_PartyCheckFor(o12__Game.PTYPE_DOCTOR);
        
        if (o12__Game.storyDoc == 0)
        {
            if (o12__Game.story > 12)
                str1 = o12__Game.str_npc_hotel_05;
            else
                str1 = o12__Game.str_npc_hotel_06;
        }
        else if (scr12_PartyCheckForDead(partyCheckFor))
        {
            replace_string = true;
            new_string_index = 6;
        }
        else
        {
            replace_string = true;
            new_string_index = 7;
        }
    }
    else if (o12__Game.area == 12005)
    {
        instance_destroy();
    }
    else if (o12__Game.area == 12006)
    {
        type = 1;
        str1 = o12__Game.str_npc_hotel_09;
    }
    else if (o12__Game.area == 12007)
    {
        type = 9;
    }
    else if (o12__Game.area == 12008)
    {
        instance_destroy();
    }
}
else if (specialID == 12002)
{
    if (o12__Game.area == 12000)
    {
        instance_destroy();
    }
    else if (o12__Game.area == 12001)
    {
        type = 27;
        canMove = false;
    }
    else if (o12__Game.area == 12002)
    {
        type = 6;
    }
    else if (o12__Game.area == 12003)
    {
        type = 13;
        canMove = true;
    }
    else if (o12__Game.area == 12004)
    {
        type = 11;
        convoID = 39;
        
        if (o12__Game.storyDoc == 0)
        {
            if (o12__Game.story > 12)
                instance_destroy();
            else
                canMove = false;
        }
        else
        {
            canMove = true;
        }
    }
    else if (o12__Game.area == 12005)
    {
        instance_destroy();
    }
    else if (o12__Game.area == 12006)
    {
        instance_destroy();
    }
    else if (o12__Game.area == 12007)
    {
        type = 33;
    }
    else if (o12__Game.area == 12008)
    {
        instance_destroy();
    }
}
else if (specialID == 12003)
{
    if (o12__Game.area == 12000)
        instance_destroy();
    else if (o12__Game.area == 12001)
        instance_destroy();
    else if (o12__Game.area == 12002)
        instance_destroy();
    else if (o12__Game.area == 12003)
        str1 = o12__Game.str_npc_hotel_10;
    else if (o12__Game.area == 12004)
        instance_destroy();
    else if (o12__Game.area == 12005)
        instance_destroy();
    else if (o12__Game.area == 12006)
        instance_destroy();
    else if (o12__Game.area == 12007)
        instance_destroy();
    else if (o12__Game.area == 12008)
        instance_destroy();
}
else if (specialID == 12004)
{
    if (o12__Game.area == 12000)
    {
        type = 10;
        canMove = false;
        convoID = 36;
    }
    else if (o12__Game.area == 12001)
    {
        type = 1;
        canMove = true;
        str1 = o12__Game.str_npc_hotel_11;
    }
    else if (o12__Game.area == 12002)
    {
        instance_destroy();
    }
    else if (o12__Game.area == 12003)
    {
        type = 15;
        canMove = true;
    }
    else if (o12__Game.area == 12004)
    {
        type = 37;
        canMove = true;
        str1 = o12__Game.str_npc_hotel_12;
    }
    else if (o12__Game.area == 12005)
    {
        type = 11;
        canMove = true;
        str1 = o12__Game.str_npc_hotel_13;
    }
    else if (o12__Game.area == 12006)
    {
        instance_destroy();
    }
    else if (o12__Game.area == 12007)
    {
        type = 11;
        str1 = o12__Game.str_npc_hotel_14;
    }
    else if (o12__Game.area == 12008)
    {
        type = 6;
        canMove = true;
        str1 = o12__Game.str_npc_hotel_15;
    }
}
else if (specialID == 12005)
{
    if (o12__Game.area == 12000)
        instance_destroy();
    else if (o12__Game.area == 12001)
        instance_destroy();
    else if (o12__Game.area == 12002)
        instance_destroy();
    else if (o12__Game.area == 12003)
        instance_destroy();
    else if (o12__Game.area == 12004)
        instance_destroy();
    else if (o12__Game.area == 12005)
        instance_destroy();
    else if (o12__Game.area == 12006)
        instance_destroy();
    else if (o12__Game.area == 12007)
        instance_destroy();
    else if (o12__Game.area == 12008)
        str1 = o12__Game.str_npc_hotel_16;
}
else if (specialID == 12006)
{
    if (o12__Game.area == 12000)
    {
        type = 33;
        str1 = o12__Game.str_npc_hotel_17;
    }
    else if (o12__Game.area == 12001)
    {
        instance_destroy();
    }
    else if (o12__Game.area == 12002)
    {
        type = 2;
        str1 = o12__Game.str_npc_hotel_18;
    }
    else if (o12__Game.area == 12003)
    {
        type = 2;
        convoID = 38;
        canMove = false;
    }
    else if (o12__Game.area == 12004)
    {
        type = 11;
        canMove = true;
        str1 = o12__Game.str_npc_hotel_19;
    }
    else if (o12__Game.area == 12005)
    {
        instance_destroy();
    }
    else if (o12__Game.area == 12006)
    {
        instance_destroy();
    }
    else if (o12__Game.area == 12007)
    {
        type = 2;
        str1 = o12__Game.str_npc_hotel_20;
    }
    else if (o12__Game.area == 12008)
    {
        type = 6;
    }
}
else if (specialID == 1400)
{
    if (o12__Game.area == 14)
        str1 = o12__Game.str_npc_sheriff_01;
    else if (o12__Game.area == 24)
        convoID = 28;
    else if (o12__Game.area == 43)
        convoID = 29;
    else if (o12__Game.area == 84)
        convoID = 30;
}
else if (specialID == 1401)
{
    if (o12__Game.area == 14)
    {
        type = 27;
        canMove = false;
    }
    else if (o12__Game.area == 24)
    {
        type = 13;
    }
    else if (o12__Game.area == 43)
    {
        type = 11;
    }
}
else if (specialID == 1402)
{
    if (o12__Game.area == 14)
        str1 = o12__Game.str_npc_prisoner_01;
    else if (o12__Game.area == 24)
        str1 = o12__Game.str_npc_prisoner_02;
    else if (o12__Game.area == 43)
        str1 = o12__Game.str_npc_prisoner_03;
    else if (o12__Game.area == 84)
        str1 = o12__Game.str_npc_prisoner_04;
}
else if (specialID == 101 && o12__Game.storyZad > 0)
{
    instance_destroy();
}
else if (specialID == 100000 && o12__Game.story >= 2)
{
    str1 = o12__Game.str_npc_santonio_14;
    str2 = "";
    str3 = "";
}
else if (specialID == 10600 && o12__Game.storySam > 0)
{
    instance_destroy();
}
else if (specialID == 10300 && o12__Game.storySam < 1)
{
    instance_destroy();
}
else if (hestonDemon && o12__Game.storyHornHead > 1)
{
    instance_destroy();
}
else if (specialID == 201 && o12__Game.storyHornHead > 1)
{
    instance_destroy();
}
else if (specialID == 300 && o12__Game.storyHornHead > 0)
{
    if (!kill)
        instance_destroy();
}
else if (specialID == 301 && o12__Game.storyHornHead > 1)
{
    str1 = o12__Game.str_npc_heston_11;
    str2 = "";
    str3 = "";
}
else if (specialID == 302 && o12__Game.storyHornHead > 1)
{
    str1 = o12__Game.str_npc_heston_12;
    str2 = "";
    str3 = "";
}
else if (specialID == 303 && o12__Game.storyHornHead > 1)
{
    str1 = o12__Game.str_npc_heston_13;
    str2 = "";
    str3 = "";
}
else if (specialID == 304 && o12__Game.storyHornHead > 1)
{
    instance_create(x, y, o12_mapBar);
    instance_destroy();
}
else if (specialID == 401 && o12__Game.storyRobbers > 0)
{
    instance_destroy();
}
else if (specialID == 402 && o12__Game.storyRobbers > 0)
{
    str1 = o12__Game.str_npc_auster_11;
    str2 = "";
    str3 = "";
}
else if (specialID == 403 && o12__Game.storyRobbers > 0)
{
    str1 = o12__Game.str_npc_auster_12;
    str2 = "";
    str3 = "";
}
else if (specialID == 501 && o12__Game.storyFort > 0)
{
    str1 = o12__Game.str_npc_auster_13;
    str2 = "";
    str3 = "";
}
else if (specialID == 501 && o12__Game.story > 14)
{
    instance_destroy();
}
else if (specialID == 502 && (o12__Game.storyFort > 1 || o12__Game.story > 14))
{
    instance_destroy();
}
else if (specialID == 11400 && o12__Game.storyBetty == 1)
{
    instance_destroy();
}
else if (specialID == 11401 && o12__Game.storyBetty == 1)
{
    instance_destroy();
}
else if (specialID == 11402 && o12__Game.storyBetty == 1)
{
    instance_destroy();
}
else if (x == 2992 && y == 368 && o12__Game.area != 51)
{
    instance_destroy();
}
else if (specialID == 6000 && o12__Game.storyHorse > 0)
{
    instance_destroy();
}
else if (specialID == 11700 && o12__Game.story >= 9)
{
    str1 = o12__Game.str_npc_angelina_05;
    str2 = "";
    str3 = "";
}
else if (specialID == 11701 && o12__Game.story >= 9)
{
    str1 = o12__Game.str_npc_angelina_06;
    str2 = "";
    str3 = "";
}
else if (specialID == 11702 && o12__Game.story >= 9)
{
    str1 = o12__Game.str_npc_angelina_07;
    str2 = "";
    str3 = "";
}
else if (specialID == 11703 && o12__Game.story >= 9)
{
    str1 = o12__Game.str_npc_angelina_08;
    str2 = "";
    str3 = "";
}
else if (specialID == 11704 && o12__Game.story >= 9)
{
    instance_destroy();
}
else if (x == 2288 && y == 272 && o12__Game.story >= 3)
{
    instance_destroy();
}
else if (specialID == 13500 && o12__Game.story >= 21)
{
    instance_destroy();
}
else if (o12__Game.area == 91 || o12__Game.area == 92 || o12__Game.area == 94)
{
    type = 6;
}
