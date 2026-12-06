spriteList = ds_list_create();
ds_list_add(spriteList, s48_NPC1, s48_NPC2, s48_NPC3, s48_NPC4, s48_NPC5, s48_NPC6, s48_NPC7);
scrShuffle(spriteList);

for (var e = 0; e < NUM_ENEMIES; e++)
    enemyTypes[e] = instance_create(0, 0, o48_Struct);

for (var e = 0; e < NUM_ENEMIES; e++)
{
    enemyTypes[e].sprite_index = ds_list_find_value(spriteList, 0);
    ds_list_delete(spriteList, 0);
}

for (var e = 0; e < NUM_ENEMIES; e++)
{
    var res = scrIRandomRange(0, NUM_RESOURCES - 1);
    var redundant;
    
    do
    {
        res = scr48_PlusWrap(res, NUM_RESOURCES - 1);
        var fixedRes;
        
        if (resRarity[res] == EXTRA_RARE)
            fixedRes = -1;
        else
            fixedRes = res;
        
        redundant = false;
        var prev = e - 1;
        
        while (prev >= 0)
        {
            if (enemyTypes[prev].resource == fixedRes)
                redundant = true;
            
            prev--;
        }
        
        enemyTypes[e].resource = fixedRes;
    }
    until (!redundant);
}

var numTraits = 7;
var averageDiff = NUM_ENEMIES * numTraits * 0.5;
var acceptableDeviation = 1;

do
{
    enemyDiff = 0;
    acceptableDeviation += 0.1;
    
    for (var e = 0; e < NUM_ENEMIES; e++)
    {
        var hp = scrChoose(2, 3, 4);
        enemyDiff += scrNormalize(hp, 2, 4);
        enemyTypes[e].hp = hp;
        var moveSpeed = scrChoose(0.4, 0.6, 0.8, 1);
        enemyDiff += scrNormalize(moveSpeed, 0.4, 1);
        enemyTypes[e].moveSpeed = moveSpeed;
        var damage = scrChoose(1, 2, 3);
        enemyDiff += scrNormalize(damage, 1, 3);
        enemyTypes[e].damage = damage;
        var shootDistance = scrChoose(56, 88, 120, 152);
        enemyDiff += scrNormalize(shootDistance, 56, 152);
        enemyTypes[e].shootDistance = shootDistance;
        var shoot4Way = scrChoose(0, 0, 1);
        enemyDiff += shoot4Way;
        enemyTypes[e].shoot4Way = shoot4Way;
        var behavior;
        
        do
            behavior = scrIRandomRange(1, NUM_BEHAVIORS - 1);
        until (behavior != 1);
        
        enemyDiff += scrNormalize(behavior, 0, NUM_BEHAVIORS - 1);
        enemyTypes[e].behavior = behavior;
        var deathEvent = scrChoose(DEATH_NONE, DEATH_NONE, DEATH_HAZARD, DEATH_EXPLODE);
        enemyDiff += scrNormalize(deathEvent, DEATH_NONE, DEATH_EXPLODE);
        enemyTypes[e].deathEvent = deathEvent;
    }
}
until (abs(enemyDiff - averageDiff) <= acceptableDeviation);

for (var i = 0; i < NUM_NATURES; i++)
{
    for (var j = 0; j < NUM_MESSAGES_PER_NATURE; j++)
        messagesAssigned[i][j] = false;
}

for (var f = 0; f < NUM_FRIENDLIES; f++)
    friendlyTypes[f] = instance_create(0, 0, o48_Struct);

for (var f = 0; f < NUM_FRIENDLIES; f++)
{
    friendlyTypes[f].sprite_index = ds_list_find_value(spriteList, 0);
    ds_list_delete(spriteList, 0);
}

var lang = scrChoose(LANG_ENGLISH, LANG_ALIEN);
friendlyTypes[0].language = lang;
friendlyTypes[1].language = !lang;

for (var f = 0; f < NUM_FRIENDLIES; f++)
{
    var nature = scrIRandomRange(0, NUM_NATURES - 1);
    var redundant;
    
    do
    {
        nature = scr48_PlusWrap(nature, NUM_NATURES - 1);
        redundant = false;
        var prev = f - 1;
        
        while (prev >= 0)
        {
            if (friendlyTypes[prev].nature == nature)
                redundant = true;
            
            prev--;
        }
        
        friendlyTypes[f].nature = nature;
    }
    until (!redundant);
}

var valence = scrChoose(-1, 1);

for (var f = 0; f < NUM_FRIENDLIES; f++)
{
    valence *= -1;
    friendlyTypes[f].valence = valence;
}

for (var f = 0; f < NUM_FRIENDLIES; f++)
{
    friendlyTypes[f].behavior = scrChoose(BEHAVIOR_RUN, BEHAVIOR_STAND_SHOOT, BEHAVIOR_RUN_SHOOT, BEHAVIOR_CHASE, BEHAVIOR_CHASE_SHOOT);
    friendlyTypes[f].deathEvent = scrChoose(1, 1, 2, 3);
    friendlyTypes[f].hp = scrChoose(2, 3, 4, 5);
    friendlyTypes[f].moveSpeed = scrChoose(0.4, 0.6, 0.8, 1);
    friendlyTypes[f].damage = scrChoose(1, 2, 3);
    friendlyTypes[f].shootDistance = scrChoose(56, 88, 120, 152);
    friendlyTypes[f].shoot4Way = scrChoose(0, 0, 1);
    friendlyTypes[f].resource = scrIRandomRange(0, NUM_RESOURCES - 1);
}

ds_list_destroy(spriteList);
spriteList = -1;
