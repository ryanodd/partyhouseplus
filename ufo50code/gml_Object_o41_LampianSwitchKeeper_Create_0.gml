if (!verify(o41_Game))
    exit;

event_inherited();
ADDITIONAL_HEIGHT = 31;
faceDirection = RIGHT;
autoTalk = false;
autoLook = false;
dialogueColor = global.palette[3];
species = SPECIES_LAMPIAN;
requestText[0] = scrStringExt("switch_keeper_q1", 0, 72, 0);
requestText[1] = scrStringExt("switch_keeper_q2", 0, 72, 0);
requestText[2] = scrStringExt("switch_keeper_q3", 0, 72, 0);

if (!o41_Game.eventTracker[EVENT_VISITED_LAMPTOPIA])
{
    requestText[3] = scrStringExt("switch_keeper_q4", 0, 72, 0);
    requestText[4] = scrStringExt("switch_keeper_q5", 0, 72, 0);
}

requestShortText[0] = scrStringExt("switch_keeper_qs1", 0, 72, 0);

if (!o41_Game.eventTracker[EVENT_VISITED_LAMPTOPIA])
    requestShortText[1] = scrStringExt("switch_keeper_qs2", 0, 72, 0);

hasRequestReward = true;
requestObj = o41_Mirror;
completedScene = CUT_SWITCH_KEEPER;
passiveText = "A PROBLEM HAS OCCURRED";
rewardRepeated = true;
