if (human)
    scrGetInput(num);

if (!instance_exists(o34_Mas))
    exit;

if (o34_Mas.scroll == 1)
{
    if (holdLeft == false)
    {
        if (global.halfTime == 0)
            x++;
    }
}

if (state == 0)
{
    if (holdLeft)
    {
        face = -1;
        move = -1;
        image_speed = 0.2;
    }
    else if (holdRight)
    {
        face = 1;
        move = 1;
        image_speed = 0.2;
    }
    else
    {
        move = 0;
        image_speed = 0.1;
    }
    
    x += (move * mSpeed);
    
    if (!collision_line(x - 6, y + 16, x + 6, y + 16, oCliff, 1, 0))
        grace++;
    else
        grace = 0;
    
    if (grace > 3)
    {
        grace = 0;
        image_index = 1;
        image_speed = 0;
        state = 1;
    }
    else if (fire2pressed)
    {
        grace = 0;
        image_index = 1;
        image_speed = 0;
        
        if (holdDown)
        {
            y++;
            yy++;
            ySpeed = 0;
        }
        else
        {
            ySpeed = jPow;
        }
        
        jCount = 1;
        state = 1;
    }
    
    var cloud = instance_place(x, y + 1, o34_Cloud);
    
    if (cloud)
        cloud.state = 1;
}
else if (state == 1)
{
    if (fire2pressed)
    {
        if (jCount < 2)
        {
            scrSfx(sfx_spin00, 40, false, false);
            sprite_index = spriteJump;
            image_index = 0;
            mask_index = s34_NinjaJump2;
            image_speed = 0.5;
            jCount = 2;
            ySpeed = jPow;
        }
    }
    
    if (holdLeft)
    {
        face = -1;
        move = -1;
    }
    else if (holdRight)
    {
        face = 1;
        move = 1;
    }
    else
    {
        x = round(x);
        move = 0;
    }
    
    x += (move * jSpeed);
    
    if ((ySpeed + grav) < ySpeedMax)
        ySpeed += grav;
    else
        ySpeed = ySpeedMax;
    
    var airTest = scrMovGrav(ySpeed);
    
    if (airTest == 2)
    {
        sprite_index = spriteRun;
        mask_index = s34_NinjaMask;
        image_index = 0;
        image_speed = 0.2;
        
        if (face == 1)
            x = ceil(x);
        else
            x = floor(x);
        
        ySpeed = 0;
        jCount = 0;
        state = 0;
    }
}

if (tShot > 0)
    tShot--;

if (fire1)
{
    if (shotCount < 3 && tShot == 0)
    {
        if (instance_number(myWpn) < (1 + powerLevel))
        {
            scrSfx(sfx_shot00, 20);
            shotCount++;
            tShot = 8;
            var shuri = instance_create(x + (12 * face), y + 6, myWpn);
            
            if (face == -1)
                shuri.direction = 180;
            else
                shuri.direction = 0;
            
            shuri.speed = 4;
            shuri.t = 8 - (powerLevel * 4);
            shuri.face = face;
            shuri.num = num;
            shuri.dad = id;
        }
    }
    else if (instance_number(myWpn) == 0)
    {
        shotCount = 0;
    }
}
else
{
    shotCount = 0;
    tShot = 0;
}

var key = instance_place(x, y, o34_Key);

if (key)
{
    if (key.mode == 0)
        key.mode = 1;
}

var powerUp = instance_place(x, y, o34_PowerUp);

if (powerUp)
{
    if (powerLevel < 2)
    {
        scrSfx(sfx_powerup03, 70);
        powerLevel++;
    }
    else
    {
        scrSfx(sfx_collect02, 60);
        var pfx = instance_create(powerUp.x - 8, powerUp.y - 8, o34_Points);
        pfx.image_index = 0;
        o34_Mas.points[num] += 50;
    }
    
    with (powerUp)
        instance_destroy();
}

var bonus = instance_place(x, y, o34_Bonus);

if (bonus)
{
    scrSfx(sfx_score01, 70);
    bFlash = 1;
    var pfx = instance_create(bonus.x, bonus.y, o34_Points);
    pfx.image_index = 3;
    var fx = scrFX(s34_FxSparkle, 0.5, x, y - 8);
    o34_Mas.points[num] += bonus.worth;
    global.g34_sandwichesEaten++;
    
    if (global.g34_sandwichesEaten >= global.g34_gardenGoal)
        scrWin(global.GARDEN_WIN);
    
    with (bonus)
        instance_destroy();
}

var bonusB = instance_place(x, y, o34_BonusSmall);

if (bonusB)
{
    scrSfx(sfx_collect03, 10);
    o34_Mas.points[num] += bonusB.worth;
    
    with (bonusB)
        instance_destroy();
    
    o34_Mas.bItemCount++;
    
    if (o34_Mas.bItemCount >= 100)
    {
        if (o34_Mas.bItemType < 2)
        {
            o34_Mas.bItemCount -= 100;
            o34_Mas.bItemType++;
            
            with (o34_BonusSmall)
            {
                if (o34_Mas.bItemType == 1)
                {
                    worth = 20;
                    sprite_index = s34_BonusSmallB;
                }
                else
                {
                    worth = 50;
                    sprite_index = s34_BonusSmallC;
                }
            }
        }
    }
}

var bonusGhost = instance_place(x, y, o34_BonusGhost);

if (bonusGhost)
{
    if (bonusGhost.canCollect)
    {
        scrSfx(sfx_collect02, 60);
        var pfx = instance_create(bonusGhost.x - 8, bonusGhost.y - 8, o34_Points);
        
        if (bonusGhost.worth == 50)
            pfx.image_index = 0;
        else if (bonusGhost.worth == 100)
            pfx.image_index = 1;
        else
            pfx.image_index = 2;
        
        o34_Mas.points[num] += bonusGhost.worth;
        
        with (bonusGhost)
            instance_destroy();
    }
}

if (instance_place(x, y, oHarm) || instance_place(x, y, oEnemy))
{
    death = 1;
    var fx = scrFX(sWCircle, 1, x, y);
}

if (y > ((camera_get_view_y(view_get_camera(0)) + 216) - 8))
    death = 1;

if (death == 1)
{
    if (o34_Mas.state == 20)
    {
        scrSfx(sfx_die04, 80);
        global.g34_killStreak = 0;
        
        if (o34_Mas.life[num] > 0)
        {
            o34_Mas.life[num]--;
            var ghost = instance_create(round(camera_get_view_x(view_get_camera(0)) + 192), camera_get_view_y(view_get_camera(0)) - 48, o34_Ghost);
            
            if (num == 0)
                ghost.sprite_index = s34_NinjaGhost;
            else
                ghost.sprite_index = s34_P2Ghost;
            
            ghost.num = num;
            ghost.myWpn = myWpn;
        }
        else
        {
            o34_Mas.life[num]--;
            
            if (o34_Mas.multip == false || (o34_Mas.multip == true && o34_Mas.life[0] < 0 && o34_Mas.life[1] < 0))
            {
                mute(sfx_special_loop00);
                muteBGM();
                o34_Mas.depth = -200;
                o34_Mas.scroll = false;
                o34_Mas.state = 50;
            }
        }
    }
    
    instance_destroy();
}
