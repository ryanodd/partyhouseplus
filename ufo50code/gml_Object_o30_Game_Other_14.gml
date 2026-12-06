instance_create(32, 32, o30_Generator1);
instance_create(32, 160, o30_Generator1);
instance_create(352, 32, o30_Generator2);
instance_create(352, 160, o30_Generator2);

for (var i = 0; i < NUM_ENEMIES; i++)
    numEnemies[i] = 0;

for (var i = 0; i < threatCount; i++)
{
    var threatType = threat[i][TYPE];
    var threatAmt = threat[i][AMT];
    
    if (threatType < NUM_ENEMIES)
        numEnemies[threatType] += threatAmt;
}

if (lvl == LAST_LEVEL)
    numBoss = 1;
else
    numBoss = 0;

enemyTotal = 0;

for (var i = 0; i < NUM_ENEMIES; i++)
    enemyTotal += numEnemies[i];

enemiesLeft = enemyTotal;
enemyTimer = 0;

if (lvl == 1 && numPlayers == 1)
    enemyTimer = -80;

if (numPlayers == 1)
{
    if (threatCount <= 3)
    {
        enemyGenPace = 60;
        ENEMY_SOFT_MAX = 4;
    }
    else if (threatCount <= 4)
    {
        enemyGenPace = 60;
        ENEMY_SOFT_MAX = 5;
    }
    else if (threatCount <= 5)
    {
        enemyGenPace = 50;
        ENEMY_SOFT_MAX = 5;
    }
    else if (threatCount <= 6)
    {
        enemyGenPace = 50;
        ENEMY_SOFT_MAX = 6;
    }
    else if (threatCount <= 7)
    {
        enemyGenPace = 50;
        ENEMY_SOFT_MAX = 7;
    }
    else if (threatCount <= 8)
    {
        enemyGenPace = 40;
        ENEMY_SOFT_MAX = 7;
    }
    else
    {
        enemyGenPace = 40;
        ENEMY_SOFT_MAX = 8;
    }
}
else if (numPlayers == 2)
{
    enemyGenPace = 50;
    ENEMY_SOFT_MAX = 6;
}

spawnFrom = scrIRandomRange(0, 1);
hp = 30;

if (gear[HP] > 0)
    hp += (gear[HP] * 30);

switch (gear[MINES])
{
    case 0:
        mines = 3;
        break;
    
    case 1:
        mines = 6;
        break;
    
    case 2:
        mines = 9;
        break;
    
    case 3:
        mines = 12;
        break;
    
    case 4:
        mines = 15;
        break;
    
    default:
        mines = 3;
        break;
}

var player = instance_create(176, 92, o30_Player);

if (verify(player))
{
    player.controller = controller;
    
    if (gear[SHIELD] > 0)
    {
        player.BLAST_SHIELD = gear[SHIELD];
        player.shieldUses = gear[SHIELD];
    }
    
    if (gear[DEFLECT] > 0)
    {
        player.PROJECTILE_DEFLECT = gear[DEFLECT];
        player.deflectUses = gear[DEFLECT];
    }
    
    if (gear[TRIGGER] > 0)
        player.SHOOT_TIMER_MAX -= 2 * gear[TRIGGER];
    
    if (gear[DAMAGE] > 0)
        player.SHOOT_DAMAGE += 0.5 * gear[DAMAGE];
    
    if (gear[SPREAD] > 0)
        player.SHOOT_SPREAD = gear[SPREAD];
    
    if (gear[BOUNCE] > 0)
        player.SHOOT_BOUNCE = gear[BOUNCE];
    
    if (gear[PUSH] > 0)
        player.SHOOT_PUSH = 3.5;
    
    if (gear[CLONE] > 0)
    {
        player.CLONE = true;
        instance_create(player.x, player.y, o30_Hologram);
    }
    
    if (gear[WALK] > 0)
    {
        player.LAVA_WALK = gear[WALK];
        player.lavaWalkUses = gear[WALK];
    }
    
    if (gear[DASH] > 0)
        player.DASH = gear[DASH];
    
    if (gear[REMOTE] > 0)
        player.MINE_REMOTE = true;
    
    if (gear[SPRAY] > 0)
        player.MINE_SPRAY = gear[SPRAY];
    
    if (gear[LURE] > 0)
        player.MINE_LURE = true;
}

var numPits = 3;

for (var i = 0; i < threatCount; i++)
{
    var threatType = threat[i][TYPE];
    var threatAmt = threat[i][AMT];
    
    if (threatType == LAVA)
        numPits += threatAmt;
}

repeat (numPits)
{
    var xPos, yPos;
    
    do
    {
        xPos = scrIRandomRange(1, 10) * 32;
        yPos = (scrIRandomRange(1, 5) * 32) + 8;
    }
    until (!instance_position(xPos + 16, yPos + 16, o30_Lava) && !collision_rectangle(xPos, yPos, xPos + 32, yPos + 32, o30_Player, 0, 0) && !collision_rectangle(xPos, yPos, xPos + 32, yPos + 32, o30__Generator, 0, 0));
    
    instance_create(xPos, yPos, o30_Lava);
}

kitTimer = 300;
flowerDelay = FLOWER_DELAY_TIME;
futureState = STATE_START_FIGHT;
