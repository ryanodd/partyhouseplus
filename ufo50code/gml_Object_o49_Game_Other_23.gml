var leftX = 384 * (subScene + 1);
var topY = 216 * scene;
foundScene = false;

for (var i = 0; i < 30; i++)
{
    for (var j = 0; j < 20; j++)
        board[i][j] = 0;
}

if (scene == 0)
{
    if (subScene == 0)
    {
        foundScene = true;
        transIn = 7;
        transOut = 12;
        timeLength = 260;
        var n = 0;
        soundList[n] = -1;
        soundTimes[n] = 100;
        n++;
        soundList[n] = -1;
        soundTimes[n] = 172;
        n++;
        var racer = instance_create(leftX + 120 + 12, (topY - 24) + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = false;
            stopMovement = false;
            SPEED_DEFAULT = 2;
            n = 0;
            
            repeat (4)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (5)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (12)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        var truck = instance_create(leftX + 384 + 12, topY + 72 + 12, o49___Bot);
        
        with (truck)
        {
            sprite_index = s49_RegularTruck;
            puppetMode = true;
            willPaint = false;
            SPEED_DEFAULT = 0.5;
            n = 0;
            
            repeat (18)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        truck = instance_create(leftX + 168 + 12, topY + 72 + 12, o49___Bot);
        
        with (truck)
        {
            sprite_index = s49_RegularTruck;
            puppetMode = true;
            willPaint = false;
            SPEED_DEFAULT = 0.6;
            n = 0;
            
            repeat (12)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        truck = instance_create(leftX + -120 + 12, topY + 120 + 12, o49___Bot);
        
        with (truck)
        {
            sprite_index = s49_RegularTruck;
            puppetMode = true;
            willPaint = false;
            SPEED_DEFAULT = 0.6;
            n = 0;
            
            repeat (24)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        truck = instance_create(leftX + 216 + 12, topY + 120 + 12, o49___Bot);
        
        with (truck)
        {
            sprite_index = s49_RegularTruck;
            puppetMode = true;
            willPaint = false;
            SPEED_DEFAULT = 0.5;
            n = 0;
            
            repeat (12)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        truck = instance_create(leftX + 144 + 12, topY + 216 + 12, o49___Bot);
        
        with (truck)
        {
            sprite_index = s49_RegularTruck;
            puppetMode = true;
            willPaint = false;
            SPEED_DEFAULT = 0.6;
            n = 0;
            
            repeat (4)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (6)
            {
                cmdList[n] = UP;
                n++;
            }
        }
        
        truck = instance_create(leftX + 96 + 12, topY + 48 + 12, o49___Bot);
        
        with (truck)
        {
            sprite_index = s49_RegularTruck;
            puppetMode = true;
            willPaint = false;
            SPEED_DEFAULT = 0.6;
            n = 0;
            
            repeat (12)
            {
                cmdList[n] = DOWN;
                n++;
            }
        }
    }
    
    if (subScene == 1)
    {
        foundScene = true;
        transIn = 11;
        transOut = 12;
        timeLength = 236;
        var n = 0;
        soundList[n] = -1;
        soundTimes[n] = 104;
        n++;
        var racer = instance_create((leftX - 24) + 12, topY + 96 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = false;
            stopMovement = false;
            SPEED_DEFAULT = 4;
            n = 0;
            
            repeat (5)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (20)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        var truck = instance_create(leftX + 384 + 12, topY + 72 + 12, o49___Bot);
        
        with (truck)
        {
            sprite_index = s49_RegularTruck;
            puppetMode = true;
            willPaint = false;
            SPEED_DEFAULT = 0.5;
            n = 0;
            
            repeat (18)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        truck = instance_create(leftX + 168 + 12, topY + 72 + 12, o49___Bot);
        
        with (truck)
        {
            sprite_index = s49_RegularTruck;
            puppetMode = true;
            willPaint = false;
            SPEED_DEFAULT = 0.6;
            n = 0;
            
            repeat (12)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        truck = instance_create(leftX + -120 + 12, topY + 120 + 12, o49___Bot);
        
        with (truck)
        {
            sprite_index = s49_RegularTruck;
            puppetMode = true;
            willPaint = false;
            SPEED_DEFAULT = 0.6;
            n = 0;
            
            repeat (24)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        truck = instance_create(leftX + 216 + 12, topY + 120 + 12, o49___Bot);
        
        with (truck)
        {
            sprite_index = s49_RegularTruck;
            puppetMode = true;
            willPaint = false;
            SPEED_DEFAULT = 0.5;
            n = 0;
            
            repeat (12)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
    }
    
    if (subScene == 2)
    {
        foundScene = true;
        transIn = 11;
        transOut = 7;
        timeLength = 400;
        var n = 0;
        soundList[n] = -1;
        soundTimes[n] = 80;
        n++;
        soundList[n] = soundAngry;
        soundTimes[n] = 264;
        n++;
        var racer = instance_create((leftX - 24) + 12, topY + 96 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = false;
            stopMovement = false;
            SPEED_DEFAULT = 4;
            SPEED_SLOW = 2;
            SPEED_SLOWER = 1;
            n = 0;
            
            repeat (4)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = RIGHT;
                n++;
            }
            
            repeat (4)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
    }
}

if (scene == 1)
{
    if (subScene == 0)
    {
        foundScene = true;
        transIn = 7;
        transOut = 7;
        timeLength = 640;
        var n = 0;
        soundList[n] = -1;
        soundTimes[n] = 96;
        n++;
        soundList[n] = soundAngry;
        soundTimes[n] = 500;
        n++;
        var racer = instance_create(leftX + 384 + 12, topY + 96 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            n = 0;
            
            repeat (4)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (6)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (5)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        racer = instance_create(leftX + 384 + 12, topY + 120 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            myColor = RED;
            n = 0;
            
            repeat (10)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (9)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        var dash = instance_create(leftX + 192 + 12, topY + 144 + 12, o49_Dash);
        
        with (dash)
            image_angle = 90;
    }
}

if (scene == 2)
{
    if (subScene == 0)
    {
        foundScene = true;
        transIn = 7;
        transOut = 13;
        timeLength = 524;
        var n = 0;
        soundList[n] = -1;
        soundTimes[n] = 48;
        n++;
        soundList[n] = -1;
        soundTimes[n] = 120;
        n++;
        soundList[n] = soundAngry;
        soundTimes[n] = 440;
        n++;
        var racer = instance_create(leftX + 384 + 12, topY + 120 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            n = 0;
            
            repeat (5)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (9)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        var bot = instance_create((leftX - 24) + 12, topY + 120 + 12, o49_EnemySpikeTruck);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            n = 0;
            
            repeat (2)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = RIGHT;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (9)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        var dash = instance_create(leftX + 192 + 12, topY + 144 + 12, o49_Dash);
        
        with (dash)
            image_angle = 90;
    }
    
    if (subScene == 1)
    {
        foundScene = true;
        transIn = 13;
        transOut = 7;
        timeLength = 640;
        var n = 0;
        soundList[n] = -1;
        soundTimes[n] = 48;
        n++;
        soundList[n] = -1;
        soundTimes[n] = 120;
        n++;
        var racer = instance_create(leftX + 384 + 12, topY + 120 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            n = 0;
            
            repeat (5)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (5)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = RIGHT;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (4)
            {
                cmdList[n] = RIGHT;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (6)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        var bot = instance_create((leftX - 24) + 12, topY + 120 + 12, o49_EnemySpikeTruck);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            n = 0;
            
            repeat (2)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = RIGHT;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (9)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        var dash = instance_create(leftX + 192 + 12, topY + 144 + 12, o49_Dash);
        
        with (dash)
            image_angle = 90;
    }
}

if (scene == 3)
{
    if (subScene == 0)
    {
        foundScene = true;
        transIn = 7;
        transOut = 13;
        timeLength = 500;
        var n = 0;
        soundList[n] = -1;
        soundTimes[n] = 48;
        n++;
        soundList[n] = -1;
        soundTimes[n] = 168;
        n++;
        soundList[n] = soundAngry;
        soundTimes[n] = 440;
        n++;
        var racer = instance_create(leftX + 384 + 12, topY + 96 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            n = 0;
            
            repeat (7)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (10)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        var bot = instance_create((leftX - 24) + 12, topY + 120 + 12, o49_EnemyBlob);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            n = 0;
            
            repeat (2)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = RIGHT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (9)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        var dash = instance_create(leftX + 192 + 12, topY + 144 + 12, o49_Dash);
        
        with (dash)
            image_angle = 90;
        
        instance_create(leftX + 24 + 12, topY + 144 + 12, o49__Wall);
    }
    
    if (subScene == 1)
    {
        foundScene = true;
        transIn = 13;
        transOut = 7;
        timeLength = 520;
        var n = 0;
        soundList[n] = -1;
        soundTimes[n] = 48;
        n++;
        soundList[n] = -1;
        soundTimes[n] = 168;
        n++;
        var racer = instance_create(leftX + 384 + 12, topY + 96 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            n = 0;
            
            repeat (7)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (4)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (5)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        var bot = instance_create((leftX - 24) + 12, topY + 120 + 12, o49_EnemyBlob);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            n = 0;
            
            repeat (2)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (3)
            {
                cmdList[n] = RIGHT;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (9)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        var dash = instance_create(leftX + 192 + 12, topY + 144 + 12, o49_Dash);
        
        with (dash)
            image_angle = 90;
    }
}

if (scene == 4)
{
    if (subScene == 0)
    {
        foundScene = true;
        transIn = 7;
        transOut = 7;
        timeLength = 480;
        var n = 0;
        soundList[n] = -1;
        soundTimes[n] = 96;
        n++;
        soundList[n] = -1;
        soundTimes[n] = 240;
        n++;
        var racer = instance_create((leftX - 24) + 12, topY + 96 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = false;
            stopMovement = false;
            n = 0;
            
            repeat (4)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (7)
            {
                cmdList[n] = RIGHT;
                n++;
            }
            
            repeat (4)
            {
                cmdList[n] = false;
                n++;
            }
        }
        
        racer = instance_create(leftX + 384 + 12, topY + 96 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = false;
            stopMovement = false;
            myColor = RED;
            n = 0;
            
            repeat (10)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (8)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
    }
}

if (scene == 5)
{
    if (subScene == 0)
    {
        foundScene = true;
        transIn = 7;
        transOut = 13;
        timeLength = 760;
        
        if (totalScore >= CHERRY_GOAL)
            scrWin(global.CHERRY_WIN);
        else
            scrWin(global.GOLD_WIN);
        
        scrSaveGame(0);
        var n = 0;
        soundList[n] = -1;
        soundTimes[n] = 96;
        n++;
        soundList[n] = soundTimerStopped;
        soundTimes[n] = 240;
        n++;
        soundList[n] = soundPowerUpClaim;
        soundTimes[n] = 320;
        n++;
        var racer = instance_create((leftX - 24) + 12, topY + 96 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = false;
            stopMovement = false;
            n = 0;
            
            repeat (4)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (7)
            {
                cmdList[n] = RIGHT;
                n++;
            }
            
            repeat (4)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (1)
            {
                cmdList[n] = UP;
                n++;
            }
            
            repeat (5)
            {
                cmdList[n] = RIGHT;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = DOWN;
                n++;
            }
            
            repeat (7)
            {
                cmdList[n] = LEFT;
                n++;
            }
            
            repeat (2)
            {
                cmdList[n] = UP;
                n++;
            }
        }
        
        racer = instance_create(leftX + 288 + 12, topY + 168 + 12, o49_Racer);
        
        with (racer)
        {
            puppetMode = true;
            willPaint = false;
            stopMovement = false;
            myColor = RED;
            faceDirection = UP;
            n = 0;
            
            repeat (26)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (5)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
    }
    
    if (subScene == 1)
    {
        foundScene = true;
        transIn = 7;
        transOut = 13;
        timeLength = 2200;
        depth = 100;
        var bot = instance_create(leftX + 384 + 12, topY + 0 + 12, o49_EnemyBrush);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            SPEED_DEFAULT = 1.6;
            var n = 0;
            
            repeat (4)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (17)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        bot = instance_create((leftX - 24) + 12, topY + 24 + 12, o49_EnemyTruck);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            SPEED_DEFAULT = 1.6;
            var n = 0;
            
            repeat (12)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (17)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        bot = instance_create(leftX + 384 + 12, topY + 48 + 12, o49_EnemyPlane);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            SPEED_DEFAULT = 1.6;
            var n = 0;
            
            repeat (20)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (17)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        bot = instance_create((leftX - 24) + 12, topY + 72 + 12, o49_EnemyGrenade);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            SPEED_DEFAULT = 1.6;
            var n = 0;
            
            repeat (28)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (17)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        bot = instance_create(leftX + 384 + 12, topY + 96 + 12, o49_EnemySlug);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            SPEED_DEFAULT = 1.6;
            var n = 0;
            
            repeat (36)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (17)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        bot = instance_create((leftX - 24) + 12, topY + 96 + 12, o49_EnemySlugRed);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            SPEED_DEFAULT = 1.6;
            var n = 0;
            
            repeat (36)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (17)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        bot = instance_create((leftX - 24) + 12, topY + 120 + 12, o49_EnemySpikeTruck);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            SPEED_DEFAULT = 1.6;
            var n = 0;
            
            repeat (44)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (17)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        bot = instance_create(leftX + 384 + 12, topY + 120 + 12, o49_Enemy4Spike);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            SPEED_DEFAULT = 1.6;
            var n = 0;
            
            repeat (44)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (17)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        bot = instance_create(leftX + 384 + 12, topY + 144 + 12, o49_EnemyBlob);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            SPEED_DEFAULT = 1.6;
            var n = 0;
            
            repeat (52)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (17)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
        
        bot = instance_create((leftX - 24) + 12, topY + 168 + 12, o49_Racer);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            stopMovement = false;
            SPEED_DEFAULT = 1.6;
            var n = 0;
            
            repeat (70)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (17)
            {
                cmdList[n] = RIGHT;
                n++;
            }
        }
        
        bot = instance_create(leftX + 384 + 12, topY + 192 + 12, o49_Helicopter);
        
        with (bot)
        {
            puppetMode = true;
            willPaint = true;
            myColor = BLUE;
            stopMovement = false;
            SPEED_DEFAULT = 1.6;
            var n = 0;
            
            repeat (70)
            {
                cmdList[n] = false;
                n++;
            }
            
            repeat (17)
            {
                cmdList[n] = LEFT;
                n++;
            }
        }
    }
}
