if (o08_mg_Mas.state == o08_mg_Mas.MGSTATE_GAME_OVER)
{
    speed = 0;
    exit;
}

if (!verify(o08_mgPlayer) && !verify(o08_mgScene))
{
    speed = 0;
    exit;
}

if (disappearTimer > 0)
    disappearTimer -= 1;
else if (disappearTimer == 0)
    visible = false;

var cx = x + floor(sprite_width / 2);
var cy = y + floor(sprite_height / 2);
var player = instance_place(x, y, o08_mgPlayer);

if (verify(player))
{
    var pcx = player.x + floor(player.sprite_width / 2);
    var pcy = player.y + floor(player.sprite_height / 2);
    
    if (collectible)
    {
        player.hasCollected = true;
        
        with (player)
        {
            if (moveType == MOVE_WORM)
            {
                var obj = instance_create(x, y, o08_mgSpawner);
                
                with (obj)
                {
                    spawnTimer = 30;
                    spawnType = SPAWN_ENEMY_CHASE;
                    destroyOnSpawn = true;
                }
            }
        }
        
        with (o08_mg_Mas)
        {
            scoreVal = 10;
            event_user(2);
            scoreVal = 1;
        }
        
        if (onCollect == ON_COLLECT_RESET_GAME)
        {
            with (o08_mgPlayer)
                instance_destroy();
            
            with (o08_mgPlayerShot)
                instance_destroy();
            
            with (o08_mgEnemy)
                instance_destroy();
            
            o08_mg_Mas.timer = o08_mg_Mas.timerMax;
        }
        else if (onCollect == ON_COLLECT_GENERATE_NEW)
        {
            with (o08_mg_Mas)
                event_user(4);
        }
        
        instance_destroy();
    }
    else if (bounces)
    {
        direction = 90 - ((cx - pcx) * 8);
        speed = speedMax;
    }
}

var enemy = instance_place(x + hspeed, y + vspeed, o08_mgEnemy);

if (verify(enemy))
{
    var vspeedPrev = vspeed;
    var hspeedPrev = hspeed;
    
    if (!collectible && !enemy.invincible)
    {
        if (bounces)
        {
            var ecx = enemy.x + floor(enemy.sprite_width / 2);
            var ecy = enemy.y + floor(enemy.sprite_height / 2);
            
            if (instance_place(x, y + vspeed, enemy))
            {
                if (vspeed < 0 && cy > ecy)
                    vspeed = -vspeed;
                else if (vspeed > 0 && cy < ecy)
                    vspeed = -vspeed;
            }
            
            if (instance_place(x + hspeed, y, enemy))
            {
                if (hspeed < 0 && cx > ecx)
                    hspeed = -hspeed;
                else if (hspeed > 0 && cx < ecx)
                    hspeed = -hspeed;
            }
        }
        else if (!isSword)
        {
            instance_destroy();
        }
        
        with (enemy)
            event_user(0);
    }
    
    if (verify(enemy))
    {
        if (enemy.knockbackWhenShot > 0)
        {
            if (hspeedPrev > 0)
                enemy.x = min(enemy.x + enemy.knockbackWhenShot, o08_mg_Mas.urx);
            else if (hspeedPrev < 0)
                enemy.x = max(enemy.x - enemy.knockbackWhenShot, o08_mg_Mas.ulx);
            
            if (vspeedPrev > 0)
                enemy.y = min(enemy.y + enemy.knockbackWhenShot, o08_mg_Mas.dry);
            else if (vspeedPrev < 0)
                enemy.y = min(enemy.y - enemy.knockbackWhenShot, o08_mg_Mas.ury);
            
            instance_destroy();
        }
    }
}

if (disappearTimer == -1)
    visible = true;

if (x < o08_mg_Mas.playX)
{
    if (isSword)
    {
        visible = false;
    }
    else if (bounces)
    {
        if (bouncesLeftSide)
        {
            x = o08_mg_Mas.playX;
            
            if (hspeed < 0)
                hspeed = -hspeed;
        }
        else
        {
            instance_destroy();
        }
    }
    else if (x <= (o08_mg_Mas.playX - sprite_width) && hspeed <= 0)
    {
        instance_destroy();
    }
}
else if ((x + sprite_width) > (o08_mg_Mas.playX + o08_mg_Mas.width))
{
    if (isSword)
    {
        visible = false;
    }
    else if (bounces)
    {
        if (bouncesRightSide)
        {
            x = (o08_mg_Mas.playX + o08_mg_Mas.width) - sprite_width;
            
            if (hspeed > 0)
                hspeed = -hspeed;
        }
        else
        {
            instance_destroy();
        }
    }
    else if (x > (o08_mg_Mas.playX + o08_mg_Mas.width) && hspeed >= 0)
    {
        instance_destroy();
    }
}

if (y < o08_mg_Mas.playY)
{
    if (isSword)
    {
        visible = false;
    }
    else if (bounces)
    {
        if (bouncesTopSide)
        {
            y = o08_mg_Mas.playY;
            
            if (vspeed < 0)
                vspeed = -vspeed;
        }
        else
        {
            instance_destroy();
        }
    }
    else if (y <= (o08_mg_Mas.playY - sprite_height))
    {
        instance_destroy();
    }
}
else if ((y + sprite_height) > (o08_mg_Mas.playY + o08_mg_Mas.height))
{
    if (isSword)
    {
        visible = false;
    }
    else if (bounces)
    {
        if (bouncesBottomSide)
        {
            y = (o08_mg_Mas.playY + o08_mg_Mas.height) - sprite_width;
            
            if (vspeed > 0)
                vspeed = -vspeed;
        }
        else if (y > (o08_mg_Mas.playY + o08_mg_Mas.height))
        {
            with (o08_mg_Mas)
                event_user(1);
            
            instance_destroy();
        }
    }
    else if (y > (o08_mg_Mas.playY + o08_mg_Mas.height))
    {
        instance_destroy();
    }
}
