if (scrTransitionDone())
{
    if (!bgmTrig)
    {
        scrBGM(bgm30_gameplay);
        bgmTrig = true;
    }
}

if (gear[MEDKITS] > 0)
    kitTimer++;

if (kitTimer >= 1800 && gear[MEDKITS] == 1)
{
    scrSfx(soundMedkitAppear, 65);
    instance_create(32 * scrIRandomRange(1, 11), 32 * scrIRandomRange(2, 5), o30_Medkit);
    kitTimer = 0;
}

if (kitTimer >= 900 && gear[MEDKITS] == 2)
{
    scrSfx(soundMedkitAppear, 65);
    instance_create(32 * scrIRandomRange(1, 11), 32 * scrIRandomRange(2, 5), o30_Medkit);
    kitTimer = 0;
}

if (flowerDelay)
    flowerDelay--;

var enemyCount = instance_number(o30_Rabbit) + instance_number(o30_PumpkinDrone) + instance_number(o30_Toucan) + instance_number(o30_Whale) + instance_number(o30_Flower) + instance_number(o30_Runner) + ceil(instance_number(o30_WhaleChild) / 2) + instance_number(o30_Boss);
var enemiesUnspawned = 0;

for (var i = 0; i < NUM_ENEMIES; i++)
    enemiesUnspawned += numEnemies[i];

enemiesUnspawned += numBoss;
enemiesLeft = enemiesUnspawned + enemyCount;
weightedEnemies = instance_number(o30_Rabbit) + instance_number(o30_PumpkinDrone) + instance_number(o30_Toucan) + instance_number(o30_Runner) + instance_number(o30_Flower) + (0.34 * instance_number(o30_Whale)) + (2 * instance_number(o30_Boss));

if (weightedEnemies < ENEMY_SOFT_MAX)
    enemyTimerMax = enemyGenPace;
else
    enemyTimerMax = enemyGenPace * 5;

if (enemiesUnspawned > 0)
{
    enemyTimer++;
    
    if (enemyTimer >= enemyTimerMax)
    {
        var i = scrIRandomRange(0, NUM_ENEMIES);
        
        if (i < NUM_ENEMIES)
        {
            if (numEnemies[i] > 0)
            {
                if (i != FLOWER)
                {
                    numEnemies[i]--;
                    enemyTimer = 0;
                    spawnFrom = !spawnFrom;
                    var gen;
                    
                    if (spawnFrom)
                        gen = instance_find(o30_Generator1, scrIRandom(instance_number(o30_Generator1) - 1));
                    else
                        gen = instance_find(o30_Generator2, scrIRandom(instance_number(o30_Generator2) - 1));
                    
                    if (verify(gen))
                        instance_create(gen.x, gen.y, THREAT_OBJ[i]);
                }
                else if (flowerDelay == 0)
                {
                    scrSfx(soundFlowerAppear, 80);
                    numEnemies[i]--;
                    enemyTimer = 0;
                    var xPos = o30_Player.x + 16;
                    var yPos = o30_Player.y + 16;
                    xPos = scrQuantize(xPos, 8);
                    yPos = scrQuantize(yPos, 8);
                    
                    if (xPos < 32)
                        xPos = 32;
                    
                    if (xPos > 352)
                        xPos = 352;
                    
                    if (yPos < 32)
                        yPos = 32;
                    
                    if (yPos > 160)
                        yPos = 160;
                    
                    instance_create(xPos, yPos, o30_Flower);
                    flowerDelay = FLOWER_DELAY_TIME;
                }
            }
        }
        else if (numBoss > 0 && enemiesLeft < 10)
        {
            numBoss--;
            enemyTimer = 0;
            spawnFrom = !spawnFrom;
            var gen;
            
            if (spawnFrom)
                gen = instance_find(o30_Generator1, scrIRandom(instance_number(o30_Generator1) - 1));
            else
                gen = instance_find(o30_Generator2, scrIRandom(instance_number(o30_Generator2) - 1));
            
            if (verify(gen))
                instance_create(gen.x, gen.y, o30_Boss);
        }
    }
}

if (hp <= 0)
{
    muteBGM();
    scrSfx(soundPlayerDie, 85);
    hp = 0;
    scrFFrame(6);
    var playerDie = instance_create(o30_Player.x, o30_Player.y, o30_PlayerDie);
    
    if (verify(playerDie))
    {
        playerDie.depth = 5;
        playerDie.image_speed = 0.3;
    }
    
    with (o30_Player)
        instance_destroy();
    
    with (o30_Hologram)
        instance_destroy();
    
    with (o30_ShotBlast)
        instance_destroy();
    
    with (o30_BasicShot)
        instance_destroy();
    
    with (o30__Enemy)
        state = STOPPED;
    
    futureState = STATE_GAME_OVER;
    exit;
}

if (enemiesLeft == 0)
{
    muteBGM();
    
    with (o30_ShotBlast)
        instance_destroy();
    
    with (o30_BasicShot)
        instance_destroy();
    
    futureState = STATE_WIN_MATCH;
}

set_view(0, 0);

if (instance_number(o30_ExplosionRound) > 0)
    screenShake = 16;
