if (!visible)
    exit;

if (keyboard_check_pressed(ord("0")))
{
    petDebugOn = !petDebugOn;
    
    with (oPet_Node)
        visible = !visible;
}

if (keyboard_check_pressed(ord("1")))
    hunger += 100;

if (keyboard_check_pressed(ord("2")))
{
    gardenList[ITEM_COW] = true;
    gardenList[ITEM_FRUIT] = true;
    gardenList[ITEM_MONKEY] = true;
    gardenList[ITEM_OWL] = true;
    
    with (oPet_Item)
        instance_destroy();
    
    scrPetCreateItems();
}

if (keyboard_check_pressed(ord("3")))
{
}

if (keyboard_check_pressed(ord("4")))
    poop += 100;

if (keyboard_check_pressed(ord("5")))
{
    nodeHere = NODE_OUT_HOT_TUB;
    need = NEED_NONE;
    carrySprite = -1;
    interacted = false;
    scrSwitchState(STATE_THINK);
    x = nodeID[nodeHere].x;
    y = nodeID[nodeHere].y;
    nodeNext = -1;
    ACTION_CHANCE = 1;
    
    with (oPet_Item)
        instance_destroy();
    
    scrPetCreateItems();
}

if (keyboard_check_pressed(ord("6")))
{
    WALK_SPEED = 1;
    IDLE_TIME = 1;
    
    if (speed > 0)
        speed = 1;
    
    activityTime = 1;
    stateCounter = 9999;
}

if (keyboard_check_pressed(ord("7")))
{
    tree++;
    
    if (tree > 5)
        tree = 0;
    
    with (oPet_Item)
        instance_destroy();
    
    scrPetCreateItems();
}

if (keyboard_check_pressed(ord("8")))
{
    for (var i = 1; i <= global.NUM_GAMES; i++)
    {
        numPlayed = 50;
        numGold = 50;
        numCherry = 50;
        numGarden = 50;
        ACTION_CHANCE = min(3, floor(numGarden / 7.5));
        goldList[i] = true;
        cherryList[i] = true;
        gardenList[i] = true;
    }
    
    tree = floor(numPlayed / 10);
    
    with (oPet_Item)
        instance_destroy();
    
    scrPetCreateItems();
}

if (keyboard_check_pressed(ord("9")))
    fatigue += 100;
