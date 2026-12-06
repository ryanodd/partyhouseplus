var currGame = gamesOrdered[game];

if (currGame == 2)
{
    varB += 1;
    
    with (o08_mgEnemy)
    {
        y += 4;
        
        if (y >= (other.playY + other.height))
            instance_destroy();
    }
    
    var n = rand(0, 5);
    
    if (varA >= 5)
        n = 0;
    else if (varA >= 4)
        n = rand(0, 1);
    else if (varA >= 3)
        n = rand(0, 2);
    else if (varA >= 2)
        n = rand(0, 3);
    else if (varA >= 1)
        n = rand(0, 4);
    
    for (var i = 0; i < 6; i++)
    {
        obj = instance_create(playX + (8 * i), playY, o08_mgEnemy);
        obj.sprite_index = s08_mg8x4;
        
        if (i == n || (varA >= 1 && i == (n + 1)) || (varA >= 2 && i == (n + 2)) || (varA >= 3 && i == (n + 3)) || (varA >= 4 && i == (n + 4)) || (varA >= 5 && i == (n + 5)))
        {
            obj.image_index = 2;
            obj.hp = 2;
        }
        else
        {
            obj.image_index = 1;
            obj.suicideBullet = true;
        }
    }
    
    if ((varB % 10) == 0)
        timerMax = max(10, timerMax - 1);
    
    timer = timerMax;
}
else if (currGame == 5)
{
    with (o08_mgEnemy)
    {
        y += 4;
        
        if (y >= (other.playY + other.height))
            instance_destroy();
    }
    
    var str = "111111111111";
    var n = varA - floor(varB / 2);
    
    if (n < 1)
        n = 1;
    
    if (n > 9)
        n = 9;
    
    for (var i = 0; i < varB; i++)
    {
        if (rand(1, 2) == 1 && varB == 8 && (i == 3 || i == 4))
            str = string_insert("1", str, n + 1);
        else
            str = string_insert("0", str, n + 1);
    }
    
    for (var i = 0; i < 12; i++)
    {
        if (string_char_at(str, i + 1) == "1")
        {
            obj = instance_create(playX + (4 * i), playY, o08_mgEnemy);
            obj.image_index = 2;
        }
    }
    
    var m = rand(1, 3);
    var sizeChange = false;
    
    if (varB == 3)
    {
        if (m == 1)
        {
            varB = 4;
            sizeChange = true;
        }
    }
    else if (varB == 4)
    {
        if (m == 1)
        {
            if (varA <= 3)
                varA += 1;
            else if (varA >= 8)
                varA -= 1;
            else
                varB = 6;
            
            sizeChange = true;
        }
        else if (timerMax <= 5 && m == 2)
        {
            varB = 3;
            sizeChange = true;
        }
    }
    else if (varB == 6)
    {
        if (m == 1)
        {
            varB = 4;
            sizeChange = true;
        }
        else if (m == 2)
        {
            if (varA <= 4)
                varA += 1;
            else if (varA >= 7)
                varA -= 1;
            else
                varB = 8;
            
            sizeChange = true;
        }
    }
    else if (varB == 8)
    {
        if (m == 1)
        {
            varB = 6;
            sizeChange = true;
        }
    }
    
    if (!sizeChange)
    {
        m = rand(1, 3);
        
        if (m == 1)
            varA -= 1;
        else if (m == 2)
            varA += 1;
    }
    
    if (varB <= 4)
    {
        if (varA < 3)
            varA = 3;
        
        if (varA > 8)
            varA = 8;
    }
    else if (varB == 6)
    {
        if (varA < 4)
            varA = 4;
        
        if (varA > 7)
            varA = 7;
    }
    else if (varB == 8)
    {
        if (varA < 5)
            varA = 5;
        
        if (varA > 6)
            varA = 6;
    }
    
    varC += 1;
    
    if (varC == 8)
    {
        if (timerMax > 5)
            timerMax -= 1;
        
        varC = 0;
    }
}
else if (currGame == 10)
{
    timer = -1;
    timerMax = 1;
    
    if ((varC % 2) == 0)
        obj = instance_create(playX, centerY, o08_mgPlayer);
    else
        obj = instance_create(urx, playY + (rand(0, heightTiles - 1) * 4), o08_mgPlayer);
    
    var m1 = 0;
    var m2 = 0;
    var m3 = 0;
    var m4 = 0;
    var m5 = 0;
    var n = rand(0, 1);
    
    for (var i = 0; i < 5; i++)
    {
        m1 = rand(0, 7);
        m2 = rand(0, 7);
        m3 = rand(0, 7);
        m4 = rand(0, 7);
        m5 = rand(0, 7);
        obj = instance_create(playX + 4 + (n * 4) + (i * 8), playY + (m1 * 4), o08_mgEnemy);
        obj.disappearTimer = max(100 - varC, 60);
        
        if (!instance_place(playX + 4 + (n * 4) + (i * 8), playY + (m2 * 4), o08_mgEnemy))
        {
            obj = instance_create(playX + 4 + (n * 4) + (i * 8), playY + (m2 * 4), o08_mgEnemy);
            obj.disappearTimer = max(100 - varC, 60);
        }
        
        if (!instance_place(playX + 4 + (n * 4) + (i * 8), playY + (m3 * 4), o08_mgEnemy))
        {
            obj = instance_create(playX + 4 + (n * 4) + (i * 8), playY + (m3 * 4), o08_mgEnemy);
            obj.disappearTimer = max(100 - varC, 60);
        }
        
        if (!instance_place(playX + 4 + (n * 4) + (i * 8), playY + (m4 * 4), o08_mgEnemy))
        {
            obj = instance_create(playX + 4 + (n * 4) + (i * 8), playY + (m4 * 4), o08_mgEnemy);
            obj.disappearTimer = max(100 - varC, 60);
        }
        
        if (!instance_place(playX + 4 + (n * 4) + (i * 8), playY + (m5 * 4), o08_mgEnemy))
        {
            obj = instance_create(playX + 4 + (n * 4) + (i * 8), playY + (m5 * 4), o08_mgEnemy);
            obj.disappearTimer = max(100 - varC, 60);
        }
    }
    
    if ((varC % 2) == 0)
        obj = instance_create(urx, playY + (rand(0, heightTiles - 1) * 4), o08_mgPlayerShot);
    else
        obj = instance_create(playX, centerY, o08_mgPlayerShot);
    
    obj.collectible = true;
    obj.onCollect = obj.ON_COLLECT_RESET_GAME;
    varC += 1;
}
else if (currGame == 11)
{
    var n = rand(1, 4);
    
    if (n == 1)
    {
        obj = instance_create(urx + 4, dry - 8, o08_mgEnemy);
        
        with (obj)
        {
            sprite_index = s08_mg4x8;
            image_index = 2;
            moveType = MOVE_BULLET;
            hspeed = -1;
        }
    }
    else if (n == 2)
    {
        for (var i = 0; i < 2; i++)
        {
            if (i == 0)
                obj = instance_create(urx + 4, dry - 16, o08_mgEnemy);
            else
                obj = instance_create(urx + 4, dry - 8, o08_mgEnemy);
            
            with (obj)
            {
                sprite_index = s08_mg4x8;
                image_index = 2;
                moveType = MOVE_BULLET;
                hspeed = -1;
            }
        }
    }
    else if (n == 3)
    {
        obj = instance_create(ulx - 4, dry - 8, o08_mgEnemy);
        
        with (obj)
        {
            sprite_index = s08_mg4x8;
            image_index = 2;
            moveType = MOVE_BULLET;
            hspeed = 1;
        }
    }
    else if (n == 4)
    {
        for (var i = 0; i < 2; i++)
        {
            if (i == 0)
                obj = instance_create(ulx - 4, dry - 16, o08_mgEnemy);
            else
                obj = instance_create(ulx - 4, dry - 8, o08_mgEnemy);
            
            with (obj)
            {
                sprite_index = s08_mg4x8;
                image_index = 2;
                moveType = MOVE_BULLET;
                hspeed = 1;
            }
        }
    }
    
    obj = instance_create(urx + 4, ury + 4, o08_mgPlayerShot);
    
    with (obj)
    {
        image_index = 11;
        collectible = true;
        direction = 180;
        speedMax = 1;
        speed = speedMax;
    }
    
    timerMax = max(180 - varC, 40);
    timer = timerMax;
    
    if (varC < 180)
        varC += 1;
}
else if (currGame == 12)
{
    varA += 1;
    varB += 1;
    
    if ((varB % varC) == 0)
    {
        var n = rand(1, 4);
        
        if (n == 1)
        {
            obj = instance_create(urx + 4, dry - 8, o08_mgEnemy);
            
            with (obj)
            {
                hp = 5;
                sprite_index = s08_mg4x8;
                image_index = 4;
                animated = true;
                moveType = MOVE_BULLET;
                hspeed = -0.2;
            }
        }
        else if (n == 2)
        {
            obj = instance_create(urx + 4, dry - 8, o08_mgEnemy);
            
            with (obj)
            {
                hp = 3;
                sprite_index = s08_mg4x8;
                image_index = 6;
                animated = true;
                moveType = MOVE_BULLET;
                hspeed = -0.2;
                shootType = SHOOT_STRAIGHT;
                shootDir = 180;
                shootTimerMax = 80;
                shootTimer = 30;
            }
        }
        else if (n == 3)
        {
            obj = instance_create(urx - 4, playY + 4, o08_mgEnemy);
            obj.shootTimer = 60;
            obj.sprite_index = s08_mg8x4;
            obj.image_index = 5;
            obj.origImageIndex = obj.image_index;
            obj.hpMax = 2;
            obj.hp = obj.hpMax;
            obj.moveType = obj.MOVE_BAT;
            obj.animated = true;
            obj.hspeed = 0.5;
            obj.shootType = obj.SHOOT_STRAIGHT;
            obj.shootTimerMax = 120;
        }
        else if (n == 4)
        {
            obj = instance_create(urx, playY + 8, o08_mgEnemy);
            
            with (obj)
            {
                invincible = true;
                sprite_index = s08_mg4x8;
                image_index = 2;
                moveType = MOVE_BULLET;
                hspeed = -0.5;
            }
        }
    }
    
    if ((varB % 4) == 0)
    {
        obj = instance_create(urx + 4, dry, o08_mgEnemy);
        obj.image_index = 2;
        obj.isWall = true;
    }
    
    with (o08_mgEnemy)
    {
        if (isWall)
        {
            x -= 1;
            
            if (x < (o08_mg_Mas.playX - 4))
                instance_destroy();
        }
    }
    
    if ((varA % 30) == 0)
        varC = max(1, varC - 1);
}
else if (currGame == 15)
{
    timer = -1;
    timerMax = 60;
    
    with (o08_mgPlayer)
    {
        dir = DIR_NONE;
        image_index = 0;
    }
    
    with (o08_mgEnemy)
        instance_destroy();
    
    with (o08_mgPlayerShot)
        instance_destroy();
    
    for (var j = 0; j < 8; j++)
    {
        for (var i = 0; i < 8; i++)
        {
            if (i == 7 && j == 7)
                continue;
            
            if (rand(1, 2) == 1)
            {
                obj = instance_create(urx - (i * 4), ury + (j * 4), o08_mgEnemy);
                obj.image_index = 10;
                obj.disappearTimer = max(100 - varC, 60);
            }
            else
            {
                obj = instance_create(urx - (i * 4), ury + (j * 4), o08_mgPlayerShot);
                obj.image_index = 11;
                obj.disappearTimer = max(100 - varC, 60);
            }
        }
    }
    
    varC += 1;
}
else if (currGame == 19)
{
    obj = instance_create(dlx, dly + 4, o08_mgEnemy);
    obj.image_index = 12;
    obj.vspeed = -1;
    obj.moveType = obj.MOVE_BULLET;
    obj = instance_create(drx, dly + 4, o08_mgEnemy);
    obj.image_index = 12;
    obj.vspeed = -1;
    obj.moveType = obj.MOVE_BULLET;
    varC += 1;
    
    if ((varC % 12) == 0)
    {
        obj = instance_create(dlx + (rand(1, 10) * 4), dly + 4, o08_mgEnemy);
        obj.image_index = 10;
        obj.vspeed = -1;
        obj.moveType = obj.MOVE_BULLET;
    }
    else if ((varC % 6) == 0)
    {
        obj = instance_create(dlx + (rand(1, 10) * 4), dly + 4, o08_mgPlayerShot);
        obj.image_index = 11;
        obj.vspeed = -1;
        obj.collectible = true;
    }
}
else if (currGame == 20)
{
    obj = instance_create(dlx, dly + 4, o08_mgEnemy);
    obj.image_index = 12;
    obj.vspeed = -1;
    obj.moveType = obj.MOVE_BULLET;
    obj = instance_create(drx, dly + 4, o08_mgEnemy);
    obj.image_index = 12;
    obj.vspeed = -1;
    obj.moveType = obj.MOVE_BULLET;
    varB += 1;
    varC += 1;
    
    if ((varC % 12) == 0)
    {
        var n = rand(1, 6) * 4;
        
        for (var i = 0; i < 4; i++)
        {
            obj = instance_create(dlx + n + (i * 4), dly, o08_mgEnemy);
            obj.image_index = 10;
            obj.vspeedNext = -1;
            obj.moveType = obj.MOVE_BULLET;
            obj.blinkPauseTimer = max(0, 60 - varB);
            obj.alarm[0] = 10;
        }
    }
}
else if (currGame == 22)
{
    with (o08_mgPlayer)
    {
        if (image_index == 16)
            image_index = rand(11, 15);
        else
            image_index += 1;
        
        if (image_index > 15)
            image_index = 11;
    }
    
    timerMax = max(5, timerMax - 1);
    timer = timerMax;
}
else if (currGame == 23)
{
    varC += 1;
    
    if (varC > 4)
        varC = 0;
    
    if (varC == 1)
    {
        with (o08_mgEnemy)
        {
            if (moveType == MOVE_STATIC)
                y -= 4;
        }
    }
    else if (varC == 2)
    {
        with (o08_mgEnemy)
        {
            if (moveType == MOVE_STATIC)
                y += 4;
        }
    }
    else if (varC == 3)
    {
        with (o08_mgEnemy)
        {
            if (moveType == MOVE_STATIC)
                y += 4;
        }
    }
    else if (varC == 4)
    {
        with (o08_mgEnemy)
        {
            if (moveType == MOVE_STATIC)
                y -= 4;
        }
    }
}
else if (currGame == 25)
{
    obj = instance_create(urx, ury + (rand(0, 7) * 4), o08_mgEnemy);
    obj.image_index = 10;
    obj.moveType = obj.MOVE_WEED;
    obj.moveSpeed = 10;
    obj.moveTimer = obj.moveSpeed;
    obj.hp = 3;
    timerMax = max(30, timerMax - 1);
    timer = timerMax;
}
else if (currGame == 26)
{
    varA += 1;
    
    if ((varA % 5) == 0)
    {
        obj = instance_create(urx, ury + (rand(0, 7) * 4), o08_mgEnemy);
        obj.image_index = 3;
        obj.moveType = obj.MOVE_BULLET;
        obj.hspeed = -1;
        obj.hp = 1;
        obj.gameOverOnDeath = true;
    }
    else
    {
        varB = ury + (rand(0, 5) * 4);
        obj = instance_create(urx, varB, o08_mgEnemy);
        obj.image_index = 6;
        obj.moveType = obj.MOVE_BULLET;
        obj.hspeed = -1;
        obj.hp = 1;
        
        if (rand(1, 3) == 1)
        {
            obj = instance_create(urx, varB + 4, o08_mgEnemy);
            obj.image_index = 10;
            obj.moveType = obj.MOVE_BULLET;
            obj.hspeed = -1;
            obj.hp = 2;
        }
        else
        {
            obj = instance_create(urx, varB + 4, o08_mgEnemy);
            obj.image_index = 6;
            obj.moveType = obj.MOVE_BULLET;
            obj.hspeed = -1;
            obj.hp = 1;
        }
        
        obj = instance_create(urx, varB + 8, o08_mgEnemy);
        obj.image_index = 6;
        obj.moveType = obj.MOVE_BULLET;
        obj.hspeed = -1;
        obj.hp = 1;
    }
    
    if ((varA % 10) == 0)
        timerMax = max(4, timerMax - 1);
    
    timer = timerMax;
}
else if (currGame == 27)
{
    timer = -1;
    timerMax = 1;
    
    if ((varC % 2) == 0)
        obj = instance_create(playX, centerY, o08_mgPlayer);
    else
        obj = instance_create(urx, playY + (rand(0, heightTiles - 1) * 4), o08_mgPlayer);
    
    obj.moveType = obj.MOVE_TELEPORT;
    var m1 = 0;
    var m2 = 0;
    var m3 = 0;
    var m4 = 0;
    var m5 = 0;
    var n = rand(0, 1);
    
    for (var i = 0; i < 5; i++)
    {
        m1 = rand(0, 7);
        m2 = rand(0, 7);
        m3 = rand(0, 7);
        m4 = rand(0, 7);
        m5 = rand(0, 7);
        obj = instance_create(playX + 4 + (n * 4) + (i * 8), playY + (m1 * 4), o08_mgEnemy);
        obj.disappearTimer = max(100 - varC, 60);
        
        if (!instance_place(playX + 4 + (n * 4) + (i * 8), playY + (m2 * 4), o08_mgEnemy))
        {
            obj = instance_create(playX + 4 + (n * 4) + (i * 8), playY + (m2 * 4), o08_mgEnemy);
            obj.disappearTimer = max(100 - varC, 60);
        }
        
        if (!instance_place(playX + 4 + (n * 4) + (i * 8), playY + (m3 * 4), o08_mgEnemy))
        {
            obj = instance_create(playX + 4 + (n * 4) + (i * 8), playY + (m3 * 4), o08_mgEnemy);
            obj.disappearTimer = max(100 - varC, 60);
        }
        
        if (!instance_place(playX + 4 + (n * 4) + (i * 8), playY + (m4 * 4), o08_mgEnemy))
        {
            obj = instance_create(playX + 4 + (n * 4) + (i * 8), playY + (m4 * 4), o08_mgEnemy);
            obj.disappearTimer = max(100 - varC, 60);
        }
        
        if (!instance_place(playX + 4 + (n * 4) + (i * 8), playY + (m5 * 4), o08_mgEnemy))
        {
            obj = instance_create(playX + 4 + (n * 4) + (i * 8), playY + (m5 * 4), o08_mgEnemy);
            obj.disappearTimer = max(100 - varC, 60);
        }
    }
    
    for (var i = 0; i < heightTiles; i++)
    {
        if ((varC % 2) == 0)
            obj = instance_create(urx, playY + (i * 4), o08_mgPlayerShot);
        else
            obj = instance_create(playX, playY + (i * 4), o08_mgPlayerShot);
        
        obj.collectible = true;
        obj.onCollect = obj.ON_COLLECT_RESET_GAME;
    }
    
    varC += 1;
}
else if (currGame == 28)
{
    varA += 1;
    
    if (rand(1, 2) == 1)
    {
        for (var i = 0; i < heightTiles; i++)
        {
            obj = instance_create(urx, playY + (i * 4), o08_mgEnemy);
            obj.image_index = 4;
            obj.moveType = obj.MOVE_BULLET;
            obj.hspeed = -1;
        }
    }
    else
    {
        for (var i = 0; i < heightTiles; i++)
        {
            obj = instance_create(ulx, playY + (i * 4), o08_mgEnemy);
            obj.image_index = 4;
            obj.moveType = obj.MOVE_BULLET;
            obj.hspeed = 1;
        }
    }
    
    if ((varA % 10) == 0)
        timerMax = max(4, timerMax - 1);
    
    timer = timerMax;
}
else if (currGame == 30)
{
    if ((varA % varC) == 0)
    {
        obj = instance_create(ulx + (rand(0, 11) * 4), ury, o08_mgEnemy);
        obj.image_index = 10;
        obj.moveType = obj.MOVE_BULLET;
        obj.vspeed = 1;
        obj.invincible = true;
    }
    else
    {
        obj = instance_create(ulx + (rand(0, 11) * 4), ury, o08_mgPlayerShot);
        
        with (obj)
        {
            image_index = 11;
            collectible = true;
            direction = 270;
            speedMax = 1;
            speed = speedMax;
        }
    }
    
    varA += 1;
    varB += 1;
    
    if ((varB % 10) == 0)
    {
        if (varC > 2)
            varC -= 1;
    }
}
else if (currGame == 32)
{
    varC += 1;
    
    if (varC > 4)
        varC = 0;
    
    if (varC == 1)
    {
        with (o08_mgEnemy)
        {
            if (moveType == MOVE_STATIC)
                y -= 4;
        }
    }
    else if (varC == 2)
    {
        with (o08_mgEnemy)
        {
            if (moveType == MOVE_STATIC)
                y += 4;
        }
    }
    else if (varC == 3)
    {
        with (o08_mgEnemy)
        {
            if (moveType == MOVE_STATIC)
                y += 4;
        }
    }
    else if (varC == 4)
    {
        with (o08_mgEnemy)
        {
            if (moveType == MOVE_STATIC)
                y -= 4;
        }
    }
}
else if (currGame == 36)
{
    var n = rand(1, 4);
    
    if (n == 1)
    {
        obj = instance_create(urx + 4, dry - 8, o08_mgEnemy);
        
        with (obj)
        {
            sprite_index = s08_mg4x8;
            image_index = 2;
            moveType = MOVE_BULLET;
            hspeed = -0.5;
        }
    }
    else if (n == 2)
    {
        obj = instance_create(urx + 4, ury, o08_mgEnemy);
        
        with (obj)
        {
            sprite_index = s08_mg4x8;
            image_index = 2;
            moveType = MOVE_BULLET;
            hspeed = -0.5;
        }
    }
    else if (n == 3)
    {
        obj = instance_create(ulx - 4, dry - 8, o08_mgEnemy);
        
        with (obj)
        {
            sprite_index = s08_mg4x8;
            image_index = 2;
            moveType = MOVE_BULLET;
            hspeed = 0.5;
        }
    }
    else if (n == 4)
    {
        obj = instance_create(ulx - 4, ury, o08_mgEnemy);
        
        with (obj)
        {
            sprite_index = s08_mg4x8;
            image_index = 2;
            moveType = MOVE_BULLET;
            hspeed = 0.5;
        }
    }
    
    obj = instance_create(urx + 4, ury + 4, o08_mgPlayerShot);
    
    with (obj)
    {
        image_index = 11;
        collectible = true;
        direction = 180;
        speedMax = 1;
        speed = speedMax;
    }
    
    timerMax = max(180 - varC, 40);
    timer = timerMax;
    
    if (varC < 180)
        varC += 1;
}
else if (currGame == 39)
{
    varA += 1;
    
    if ((varA % 5) == 0)
    {
        obj = instance_create(urx, ury + (rand(0, 6) * 4), o08_mgPlayerShot);
        
        with (obj)
        {
            image_index = 11;
            collectible = true;
            direction = 180;
            speedMax = 0.5;
            speed = speedMax;
        }
    }
    else
    {
        varB = ury + (rand(0, 5) * 4);
        
        if (rand(1, 4) == 1)
        {
            obj = instance_create(urx, varB + 8, o08_mgEnemy);
            obj.image_index = 6;
            obj.moveType = obj.MOVE_BULLET;
            obj.hspeed = -0.25;
        }
        else
        {
            obj = instance_create(ulx, varB + 8, o08_mgEnemy);
            obj.image_index = 6;
            obj.moveType = obj.MOVE_BULLET;
            obj.hspeed = 0.25;
        }
    }
    
    if ((varA % 10) == 0)
        timerMax = max(4, timerMax - 1);
    
    timer = timerMax;
}
else if (currGame == 40)
{
    varA += 1;
    obj = instance_create(urx, dry - 4 - (rand(0, 1) * 4), o08_mgEnemy);
    obj.image_index = 2;
    obj.moveType = obj.MOVE_BULLET;
    obj.hspeed = -0.5;
    obj.isWall = true;
    
    if ((varA % 2) == 0)
    {
        obj = instance_create(urx, ury + (rand(0, 2) * 4), o08_mgPlayerShot);
        
        with (obj)
        {
            image_index = 11;
            collectible = true;
            direction = 180;
            speedMax = 0.5;
            speed = speedMax;
        }
    }
    
    if ((varA % 10) == 0)
        timerMax += 1;
    
    timer = timerMax;
}
else if (currGame == 42)
{
    varA += 1;
    varB = ulx + (rand(2, 9) * 4);
    obj = instance_create(varB, ury, o08_mgEnemy);
    obj.image_index = 10;
    obj.moveType = obj.MOVE_BULLET;
    obj.vspeed = 0.25;
    
    if (rand(1, 3) == 1)
    {
        if (varB < (centerX - 2))
            obj.hspeed = 0.1;
        else
            obj.hspeed = -0.1;
    }
    
    if ((varA % 10) == 0)
        timerMax = max(4, timerMax - 1);
    
    timer = timerMax;
}
else if (currGame == 48)
{
    varA += 1;
    var n = rand(1, 4);
    
    if (level < 4)
    {
        if (n == 1 || n == 2)
        {
            obj = instance_create(dlx + (rand(0, 11) * 4), dly, o08_mgEnemy);
            obj.val = rand(1, 5);
            obj.sprite_index = s08_mg4x4;
            obj.image_index = 21;
            obj.vspeedNext = -0.1;
            obj.moveType = obj.MOVE_FISH;
            obj.blinkPauseTimer = max(0, 60 - varB);
            obj.alarm[0] = 10;
        }
        else if (n == 3 || n == 4)
        {
            obj = instance_create(dlx + (rand(0, 10) * 4), dly, o08_mgEnemy);
            obj.val = rand(8, 12);
            obj.sprite_index = s08_mg8x4;
            obj.image_index = 10;
            obj.vspeedNext = -0.1;
            obj.moveType = obj.MOVE_FISH;
            obj.blinkPauseTimer = max(0, 60 - varB);
            obj.alarm[0] = 10;
        }
    }
    else if (level < 8)
    {
        if (n == 1)
        {
            obj = instance_create(dlx + (rand(0, 11) * 4), dly, o08_mgEnemy);
            obj.val = rand(1, 5) * 2;
            obj.sprite_index = s08_mg4x4;
            obj.image_index = 21;
            obj.vspeedNext = -0.1;
            obj.moveType = obj.MOVE_FISH;
            obj.blinkPauseTimer = max(0, 60 - varB);
            obj.alarm[0] = 10;
        }
        else if (n == 2)
        {
            obj = instance_create(dlx + (rand(0, 10) * 4), dly, o08_mgEnemy);
            obj.val = rand(8, 12) * 2;
            obj.sprite_index = s08_mg8x4;
            obj.image_index = 10;
            obj.vspeedNext = -0.1;
            obj.moveType = obj.MOVE_FISH;
            obj.blinkPauseTimer = max(0, 60 - varB);
            obj.alarm[0] = 10;
        }
        else if (n == 3)
        {
            obj = instance_create(dlx + (rand(0, 10) * 4), dly, o08_mgEnemy);
            obj.val = rand(50, 100);
            obj.sprite_index = s08_mg8x8;
            obj.image_index = 40;
            obj.vspeedNext = -0.1;
            obj.moveType = obj.MOVE_FISH;
            obj.blinkPauseTimer = max(0, 60 - varB);
            obj.alarm[0] = 10;
        }
        else if (n == 4)
        {
            obj = instance_create(dlx + (rand(0, 10) * 4), dly, o08_mgEnemy);
            obj.val = rand(80, 150);
            obj.sprite_index = s08_mg8x8;
            obj.image_index = 42;
            obj.vspeedNext = -0.1;
            obj.moveType = obj.MOVE_FISH;
            obj.blinkPauseTimer = max(0, 60 - varB);
            obj.alarm[0] = 10;
        }
    }
    else if (level < 16)
    {
        if (n == 1)
        {
            obj = instance_create(dlx + (rand(0, 11) * 4), dly, o08_mgEnemy);
            obj.val = rand(1, 5) * 3;
            obj.sprite_index = s08_mg4x4;
            obj.image_index = 21;
            obj.vspeedNext = -0.1;
            obj.moveType = obj.MOVE_FISH;
            obj.blinkPauseTimer = max(0, 60 - varB);
            obj.alarm[0] = 10;
        }
        else if (n == 2)
        {
            obj = instance_create(dlx + (rand(0, 10) * 4), dly, o08_mgEnemy);
            obj.val = rand(8, 12) * 3;
            obj.sprite_index = s08_mg8x4;
            obj.image_index = 10;
            obj.vspeedNext = -0.1;
            obj.moveType = obj.MOVE_FISH;
            obj.blinkPauseTimer = max(0, 60 - varB);
            obj.alarm[0] = 10;
        }
        else if (n == 3)
        {
            obj = instance_create(dlx + (rand(0, 10) * 4), dly, o08_mgEnemy);
            obj.val = rand(50, 100) * 2;
            obj.sprite_index = s08_mg8x8;
            obj.image_index = 40;
            obj.vspeedNext = -0.1;
            obj.moveType = obj.MOVE_FISH;
            obj.blinkPauseTimer = max(0, 60 - varB);
            obj.alarm[0] = 10;
        }
        else if (n == 4)
        {
            obj = instance_create(dlx + (rand(0, 8) * 4), dly, o08_mgEnemy);
            obj.val = rand(250, 600);
            obj.sprite_index = s08_mg16x8;
            obj.image_index = 0;
            obj.vspeedNext = -0.1;
            obj.moveType = obj.MOVE_FISH;
            obj.blinkPauseTimer = max(0, 60 - varB);
            obj.alarm[0] = 10;
        }
    }
    else if (n == 1)
    {
        obj = instance_create(dlx + (rand(0, 11) * 4), dly, o08_mgEnemy);
        obj.val = (rand(1, 5) * 3) + level;
        obj.sprite_index = s08_mg4x4;
        obj.image_index = 21;
        obj.vspeedNext = -0.1;
        obj.moveType = obj.MOVE_FISH;
        obj.blinkPauseTimer = max(0, 60 - varB);
        obj.alarm[0] = 10;
    }
    else if (n == 2)
    {
        obj = instance_create(dlx + (rand(0, 10) * 4), dly, o08_mgEnemy);
        obj.val = (rand(8, 12) * 3) + (level * 8);
        obj.sprite_index = s08_mg8x4;
        obj.image_index = 10;
        obj.vspeedNext = -0.1;
        obj.moveType = obj.MOVE_FISH;
        obj.blinkPauseTimer = max(0, 60 - varB);
        obj.alarm[0] = 10;
    }
    else if (n == 3)
    {
        obj = instance_create(dlx + (rand(0, 10) * 4), dly, o08_mgEnemy);
        obj.val = (rand(50, 100) * 2) + (level * 50);
        obj.sprite_index = s08_mg8x8;
        obj.image_index = 40;
        obj.vspeedNext = -0.1;
        obj.moveType = obj.MOVE_FISH;
        obj.blinkPauseTimer = max(0, 60 - varB);
        obj.alarm[0] = 10;
    }
    else if (n == 4)
    {
        obj = instance_create(dlx + (rand(0, 8) * 4), dly, o08_mgEnemy);
        obj.val = rand(250, 600) + (level * 250);
        obj.sprite_index = s08_mg16x8;
        obj.image_index = 0;
        obj.vspeedNext = -0.1;
        obj.moveType = obj.MOVE_FISH;
        obj.blinkPauseTimer = max(0, 60 - varB);
        obj.alarm[0] = 10;
    }
    
    if ((varA % 10) == 0)
        timerMax = max(60, timerMax - 1);
    
    timer = rand(ceil(timerMax / 2), timerMax);
}
