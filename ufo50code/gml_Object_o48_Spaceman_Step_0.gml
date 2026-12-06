event_inherited();

if (moveDirection > 0 && !fire1)
    faceDirection = moveDirection;

var wallLeft = instance_place(x - 1, y, oJTopDown_Wall);
var wallRight = instance_place(x + 1, y, oJTopDown_Wall);
var wallTop = instance_place(x, y - 1, oJTopDown_Wall);
var wallBottom = instance_place(x, y + 1, oJTopDown_Wall);

if (deltaX < 0 && instance_exists(wallLeft))
{
    correctionTimer++;
    
    if (correctionTimer == 10)
        yOffset = (wallLeft.y + 16) - y;
    
    if (correctionTimer >= 10)
    {
        var neighborAbove = position_meeting(wallLeft.x, wallLeft.y - 1, o48__Obstacle);
        var neighborBelow = position_meeting(wallLeft.x, wallLeft.y + 32, o48__Obstacle);
        var shellNear = instance_place(x - 1, y, o48_Shell);
        
        if (instance_exists(shellNear))
        {
            if (y < (shellNear.y + 8))
            {
                aY++;
                y++;
            }
            else if (y > (shellNear.y + 8))
            {
                aY--;
                y--;
            }
        }
        else if (yOffset > 0 && !neighborAbove)
        {
            if (!ver(instance_place(x, y - 1, oJTopDown_Wall)))
            {
                aY--;
                y--;
            }
        }
        else if (!neighborBelow)
        {
            if (!ver(instance_place(x, y + 1, oJTopDown_Wall)))
            {
                aY++;
                y++;
            }
        }
    }
}
else if (deltaX > 0 && instance_exists(wallRight))
{
    correctionTimer++;
    
    if (correctionTimer == 10)
        yOffset = (wallRight.y + 16) - y;
    
    if (correctionTimer >= 10)
    {
        var neighborAbove = position_meeting(wallRight.x, wallRight.y - 1, o48__Obstacle);
        var neighborBelow = position_meeting(wallRight.x, wallRight.y + 32, o48__Obstacle);
        var shellNear = instance_place(x + 1, y, o48_Shell);
        
        if (instance_exists(shellNear))
        {
            if (y < (shellNear.y + 8))
            {
                aY++;
                y++;
            }
            else if (y > (shellNear.y + 8))
            {
                aY--;
                y--;
            }
        }
        else if (yOffset > 0 && !neighborAbove)
        {
            if (!ver(instance_place(x, y - 1, oJTopDown_Wall)))
            {
                aY--;
                y--;
            }
        }
        else if (!neighborBelow)
        {
            if (!ver(instance_place(x, y + 1, oJTopDown_Wall)))
            {
                aY++;
                y++;
            }
        }
    }
}
else if (deltaY < 0 && instance_exists(wallTop))
{
    correctionTimer++;
    
    if (correctionTimer == 10)
        xOffset = (wallTop.x + 16) - x;
    
    if (correctionTimer >= 10)
    {
        var neighborLeft = position_meeting(wallTop.x - 1, wallTop.y, o48__Obstacle);
        var neighborRight = position_meeting(wallTop.x + 32, wallTop.y, o48__Obstacle);
        var logNear = instance_place(x, y - 1, o48_LogVerticalObstacle);
        var shellNear = instance_place(x, y - 1, o48_Shell);
        
        if (instance_exists(logNear))
        {
            if (x < (logNear.x + 8))
            {
                aX++;
                x++;
            }
            else if (x > (logNear.x + 8))
            {
                aX--;
                x--;
            }
        }
        else if (instance_exists(shellNear))
        {
            if (x < shellNear.x)
            {
                aX++;
                x++;
            }
            else if (x > shellNear.x)
            {
                aX--;
                x--;
            }
        }
        else if (xOffset > 0 && !neighborLeft)
        {
            if (!ver(instance_place(x - 1, y, oJTopDown_Wall)))
            {
                aX--;
                x--;
            }
        }
        else if (!neighborRight)
        {
            if (!ver(instance_place(x + 1, y, oJTopDown_Wall)))
            {
                aX++;
                x++;
            }
        }
    }
}
else if (deltaY > 0 && instance_exists(wallBottom))
{
    correctionTimer++;
    
    if (correctionTimer == 10)
        xOffset = (wallBottom.x + 16) - x;
    
    if (correctionTimer >= 10)
    {
        var neighborLeft = position_meeting(wallBottom.x - 1, wallBottom.y, o48__Obstacle);
        var neighborRight = position_meeting(wallBottom.x + 32, wallBottom.y, o48__Obstacle);
        var logNear = instance_place(x, y + 1, o48_LogVerticalObstacle);
        var shellNear = instance_place(x, y + 1, o48_Shell);
        
        if (instance_exists(logNear))
        {
            if (x < (logNear.x + 8))
            {
                aX++;
                x++;
            }
            else if (x > (logNear.x + 8))
            {
                aX--;
                x--;
            }
        }
        else if (instance_exists(shellNear))
        {
            if (x < shellNear.x)
            {
                aX++;
                x++;
            }
            else if (x > shellNear.x)
            {
                aX--;
                x--;
            }
        }
        else if (xOffset > 0 && !neighborLeft)
        {
            if (!ver(instance_place(x - 1, y, oJTopDown_Wall)))
            {
                aX--;
                x--;
            }
        }
        else if (!neighborRight)
        {
            if (!ver(instance_place(x + 1, y, oJTopDown_Wall)))
            {
                aX++;
                x++;
            }
        }
    }
}
else
{
    correctionTimer = 0;
    yOffset = 0;
}

if (deltaX != 0 && !instance_exists(wallLeft) && !instance_exists(wallRight))
{
    var yRem = y % 4;
    
    if (yRem > 2)
    {
        if (!ver(instance_place(x, y + 1, oJTopDown_Wall)))
        {
            y++;
            aY = y;
        }
    }
    else if (yRem > 0)
    {
        if (!ver(instance_place(x, y - 1, oJTopDown_Wall)))
        {
            y--;
            aY = y;
        }
    }
}
else if (deltaY != 0 && !instance_exists(wallTop) && !instance_exists(wallBottom))
{
    var xRem = x % 4;
    
    if (xRem > 2)
    {
        if (!ver(instance_place(x + 1, y, oJTopDown_Wall)))
        {
            x++;
            aX = x;
        }
    }
    else if (xRem > 0)
    {
        if (!ver(instance_place(x - 1, y, oJTopDown_Wall)))
        {
            x--;
            aX = x;
        }
    }
}

if (disableMovement)
    exit;

if (!instance_exists(o48_Game))
    exit;

var atomX = o48_Game.pX;
var atomY = o48_Game.pY;
var friendly = collision_rectangle(bbox_left, bbox_top - 12, bbox_right, bbox_top + 12, o48__Friendly, false, true);

if (instance_exists(friendly) && !shrunk)
{
    friendly.isFlickering = true;
    
    if (fire2pressed)
    {
        friendly.isFlickering = false;
        scr48_TriggerMessage(-1, 0, friendly);
    }
}
else
{
    with (o48__Friendly)
        scrFlickerInit(id);
}

var ufo = collision_rectangle(bbox_left, bbox_top - 8, bbox_right, bbox_top, o48_UFO, false, true);

if (instance_exists(ufo) && !shrunk)
{
    ufo.isFlickering = true;
    
    if (fire2pressed)
    {
        ufo.isFlickering = false;
        
        with (o48_Game)
        {
            if (!foundAllParts)
            {
                var _metaTrigger = true;
                
                for (var i = 0; i < NUM_RESOURCES; i++)
                {
                    if (resources[i] < 31)
                        _metaTrigger = false;
                }
                
                if (_metaTrigger)
                {
                    with (o48_Spaceman)
                    {
                        deltaX = 0;
                        deltaY = 0;
                        disableMovement = true;
                    }
                    
                    with (o48_Game)
                    {
                        openMessage = true;
                        speaker = -4;
                        scrMessageSet(scrStringManual("game_meta_message_48_2", 0));
                        scrMessageInsertBreaks(MESSAGE_LINE_LENGTH * 8);
                    }
                }
                else if (ufo.sprite_index == s48_UFOGraff)
                {
                    scr48_TriggerMessage("ship_is_bad", 0, -4);
                }
                else
                {
                    scr48_TriggerMessage("ship_is_good", 0, -4);
                }
            }
            else
            {
                endState = END_WIN;
                scr48_TriggerMessage("time_to_leave", 0, -4);
            }
        }
    }
}
else
{
    with (o48_UFO)
        scrFlickerInit(id);
}

var res = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom, o48_Resource, false, true);

if (instance_exists(res))
{
    with (o48_Game)
    {
        if (res.xPos == pX && res.yPos == pY)
        {
            scrSfx(soundResource, 50);
            resources[res.image_index] = min(resources[res.image_index] + 1, RESOURCE_MAX);
            
            with (res)
                instance_destroy();
        }
    }
}

var map = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom, o48_TreasureMap, false, true);

if (instance_exists(map))
{
    with (o48_Game)
    {
        if (map.xPos == pX && map.yPos == pY)
        {
            bgmBuffer = global.BGM;
            muteBGM();
            scrSfx(soundMapCollect, 56);
            parts++;
            scr48_TriggerMessage("picked_up", ITEM_NAMES[NUM_ITEMS], -4);
            
            if (parts == GARDEN_GOAL)
                scrWin(global.GARDEN_WIN);
            
            with (map)
                instance_destroy();
        }
    }
}

var hpUp = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom, o48_HealthUpgrade, false, true);

if (instance_exists(hpUp))
{
    with (o48_Game)
    {
        if (hpUp.xPos == pX && hpUp.yPos == pY)
        {
            bgmBuffer = global.BGM;
            muteBGM();
            scrSfx(soundHealthUpgradeCollect, 55);
            hpMax = min(hpMax + 1, MAX_HP_UPGRADES);
            hp = hpMax;
            scr48_TriggerMessage("energy_container", 0, -4);
            energyFound++;
            
            with (hpUp)
                instance_destroy();
        }
    }
}

var bait = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom, o48_Bait, false, true);

if (instance_exists(bait))
{
    with (o48_Game)
    {
        scrSfx(soundHealthGain, 54);
        hp = min(hp + 3, hpMax);
        scr48_TriggerMessage("ate_ration", 0, -4);
    }
    
    with (bait)
        instance_destroy();
}

var itemGet = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom, o48_Item, false, true);

if (instance_exists(itemGet))
{
    with (o48_Game)
    {
        if (itemGet.dropTimer == 0 && itemGet.xPos == pX && itemGet.yPos == pY && instance_number(o48_Boomerang) == 0)
        {
            scrSfx(soundItemCollect, 55);
            var i = NUM_ITEMS_CARRY - 2;
            
            while (i >= 0)
            {
                if (item[i + 1] == -1)
                {
                    item[i + 1] = item[i];
                    item[i] = -1;
                }
                
                i--;
            }
            
            if (item[0] != -1)
            {
                var itemDrop = instance_create(other.x - 8, other.y - 8, o48_Item);
                itemDrop.x = scrQuantize(itemDrop.x, 8);
                itemDrop.y = scrQuantize(itemDrop.y, 8);
                itemDrop.xPos = pX;
                itemDrop.yPos = pY;
                itemDrop.dropTimer = ITEM_DROP_DELAY;
                itemDrop.image_index = item[0];
                item[0] = -1;
                
                with (itemDrop)
                {
                    while (ver(instance_place(x, y - 16, o48_LogVertical)))
                        y++;
                }
            }
            
            item[0] = itemGet.image_index;
            scr48_TriggerMessage("picked_up", ITEM_NAMES[itemGet.image_index], -4);
            
            with (o48_Game)
                itemsFound[itemGet.image_index] = true;
            
            with (itemGet)
                instance_destroy();
        }
    }
}

var rang = collision_rectangle(bbox_left + 6, bbox_top + 6, bbox_right - 6, bbox_bottom - 6, o48_Boomerang, 0, 1);

if (instance_exists(rang))
{
    with (o48_Game)
    {
        if (rang.returning)
        {
            mute(soundBoomerang);
            var rGet = 0;
            
            for (var i = 0; i < NUM_RESOURCES; i++)
            {
                if (rang.resources[i] > 0)
                {
                    rGet++;
                    resources[i] = min(resources[i] + rang.resources[i], RESOURCE_MAX);
                }
            }
            
            if (rang.meat)
            {
                var collectObj = instance_create(other.x, other.y, o48_Bait);
                collectObj.xPos = pX;
                collectObj.yPos = pY;
                rGet = -1;
            }
            
            if (rang.healthUpgrades)
            {
                var collectObj = instance_create(other.x - 8, other.y - 8, o48_HealthUpgrade);
                collectObj.xPos = pX;
                collectObj.yPos = pY;
                rGet = -1;
            }
            
            if (rang.mapParts)
            {
                var collectObj = instance_create(other.x - 8, other.y - 8, o48_TreasureMap);
                collectObj.xPos = pX;
                collectObj.yPos = pY;
                rGet = -1;
            }
            
            if (rang.itemType != -1)
            {
                var collectObj = instance_create(other.x - 8, other.y - 8, o48_Item);
                collectObj.xPos = pX;
                collectObj.yPos = pY;
                collectObj.image_index = rang.itemType;
                rGet = -1;
            }
            
            if (rGet > 0)
                scrSfx(soundResource, 50);
            
            with (rang)
                instance_destroy();
        }
    }
}

if (!hurtTimer && !shrunk)
{
    var beam = instance_place(x, y, o48_ShrinkBeam);
    
    if (instance_exists(beam))
    {
        if (beam.hasBounced)
        {
            scrSfx(o48_Game.soundShrunkDown, 65);
            shrunk = true;
            shrunkTimer = 0;
            
            with (beam)
            {
                scrFX(s48_EnemyDieSmall, 0.3, x, y);
                instance_destroy();
            }
            
            hurtTimer = 48;
        }
    }
}

if (shrunk)
{
    shrunkTimer++;
    
    if (shrunkTimer >= 300 && !instance_place(x, y - 16, oJTopDown_Wall) && !instance_place(x, y, o48_LogVertical) && !instance_place(x, y - 16, o48_LogVertical) && !instance_place(x, y, o48_Shell) && !instance_place(x, y - 8, o48_Shell))
    {
        shrunk = false;
        hurtTimer = 48;
    }
}

var enemy = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom, o48_EnemyShrunk, false, true);

if (instance_exists(enemy) && o48_Game.bootsOn && !shrunk)
{
    scrFFrame(10);
    enemy.hp = 0;
}

if (!hurtTimer)
{
    var hazard = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom - 4, o48_Hazard, false, true);
    
    if (instance_exists(hazard) && (!o48_Game.bootsOn || shrunk))
    {
        var dmgAmt = 1;
        o48_Game.hp = approach(o48_Game.hp, 0, dmgAmt);
        
        if (o48_Game.hp > 0)
            scrSfx(o48_Game.soundPlayerHurt, 40);
        
        hurtTimer = 24;
    }
}

if (!portalTimer)
{
    with (o48_Hazard)
    {
        if (!portal)
            continue;
        
        if (!instance_exists(linkedPortal))
            continue;
        
        if (collision_rectangle(other.bbox_left, other.bbox_bottom - 15, other.bbox_right, other.bbox_bottom, id, false, false))
        {
            other.portalTimer = 120;
            other.x = linkedPortal.x + 8;
            other.aX = other.x;
            other.y = linkedPortal.y + 8;
            other.aY = other.y;
            var linkX = linkedPortal.xPos;
            var linkY = linkedPortal.yPos;
            o48_Game.pX = linkX;
            o48_Game.pY = linkY;
            
            with (o48_Game)
                scr48_PositionScreen(linkX, linkY);
            
            scrTransition(13, 16, 0, -100, true);
            
            with (o48_Game)
                scrSfx(soundWarp, 70);
            
            muteBGM();
            
            if (o48_Game.pX >= o48_Game.DUNGEON_START_COL)
            {
                o48_Game.inDungeon = true;
                scrBGM(bgm48_dungeon);
            }
            else
            {
                o48_Game.inDungeon = false;
                scrBGM(bgm48_overworld);
            }
            
            scr48_SetVisibility();
            break;
        }
    }
}

if (portalTimer)
    portalTimer--;

if (!hurtTimer)
{
    enemy = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom - 4, o48__Enemy, false, true);
    
    if (instance_exists(enemy))
    {
        with (o48_Game)
        {
            if (enemy.damage > 0 && enemy.xPos == pX && enemy.yPos == pY)
            {
                var dmgAmt = enemy.damage;
                
                if (global.cheatID == 2)
                    dmgAmt = 0.5;
                
                o48_Game.hp = approach(o48_Game.hp, 0, dmgAmt);
                
                if (hp > 0)
                    scrSfx(soundPlayerHurt, 60);
                
                other.hurtTimer = 48;
                scrFFrame(10);
            }
        }
    }
    
    var shot = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom - 4, o48_EnemyShot, false, true);
    
    if (instance_exists(shot))
    {
        if (shot.damage > 0)
        {
            var dmgAmt = shot.damage;
            
            if (global.cheatID == 2)
                dmgAmt = 0.5;
            
            o48_Game.hp = approach(o48_Game.hp, 0, dmgAmt);
            
            if (o48_Game.hp > 0)
                scrSfx(o48_Game.soundPlayerHurt, 60);
            
            hurtTimer = 48;
            scrFFrame(10);
            
            with (shot)
                instance_destroy();
        }
    }
    
    var explosion = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom - 4, o48_Explosion, false, true);
    
    if (instance_exists(explosion))
    {
        var dmgAmt = 2;
        
        if (global.cheatID == 2)
            dmgAmt = 0.5;
        
        o48_Game.hp = approach(o48_Game.hp, 0, dmgAmt);
        hurtTimer = 48;
        scrFFrame(10);
    }
    
    var shards = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom - 4, o48_CrystalShards, false, true);
    
    if (instance_exists(shards))
    {
        if (shards.damage > 0)
        {
            var dmgAmt = shards.damage;
            o48_Game.hp = approach(o48_Game.hp, 0, dmgAmt);
            
            if (o48_Game.hp > 0)
                scrSfx(o48_Game.soundPlayerHurt, 60);
            
            hurtTimer = 48;
            scrFFrame(10);
            
            with (shards)
                instance_destroy();
        }
    }
}

if (disableMovement || shrunk)
    exit;

if (!instance_exists(o48_Game))
    exit;

var currItem = o48_Game.item[0];
var numItems = 0;

for (var i = 0; i < o48_Game.NUM_ITEMS_CARRY; i++)
{
    if (o48_Game.item[i] != -1)
        numItems++;
}

coolDownTimer++;
var shootX = scrQuantize(x, 4);
var shootY = scrQuantize(y, 4);

if (!shrunk)
    shootY -= 8;

if (faceDirection == UP)
    shootY -= 16;

if (faceDirection == DOWN)
    shootY += 4;

if (faceDirection == LEFT)
    shootX -= 12;

if (faceDirection == RIGHT)
    shootX += 12;

var dropX = scrQuantize(x, 4);
var dropY = scrQuantize(y, 4);
canAfford = true;
var ammoType;

if (numItems >= 1)
{
    ammoType = o48_Game.itemAmmo[currItem];
    
    if (ammoType != -1)
    {
        if (o48_Game.resources[ammoType] < 1)
            canAfford = false;
    }
}

if (fire2pressed && numItems == 2)
{
    with (o48_Game)
    {
        scrSfx(soundSwitchItem, 30);
        itemSwitchTimer = 32;
        var tempItem = item[NUM_ITEMS_CARRY - 1];
        var i = NUM_ITEMS_CARRY - 2;
        
        while (i >= 0)
        {
            item[i + 1] = item[i];
            i--;
        }
        
        item[0] = tempItem;
        exit;
    }
}
else if (fire2pressed && numItems < 2)
{
    with (o48_Game)
    {
        scrSfx(soundSwitchItem, 30);
        itemSwitchTimer = 32;
        exit;
    }
}

if (fire2 && numItems >= 1)
{
    dropItemTimer++;
    
    if (dropItemTimer >= 64)
    {
        dropItemTimer = 0;
        
        with (o48_Game)
        {
            scrSfx(soundDropItem, 50);
            var itemDrop = instance_create(other.x - 8, other.y - 8, o48_Item);
            itemDrop.xPos = pX;
            itemDrop.yPos = pY;
            itemDrop.dropTimer = ITEM_DROP_DELAY;
            itemDrop.image_index = item[0];
            item[0] = -1;
            
            for (var i = 1; i <= (NUM_ITEMS_CARRY - 1); i++)
                item[i - 1] = item[i];
            
            item[NUM_ITEMS_CARRY - 1] = -1;
        }
    }
}
else
{
    dropItemTimer = 0;
}

if (fire1 && canAfford && numItems >= 1)
{
    if (currItem == o48_Game.ITEM_SHRINK_RAY && coolDownTimer >= 24)
    {
        with (o48_Game)
            scrSfx(soundShrinkRay, 40);
        
        coolDownTimer = 0;
        shootTimer = 25;
        
        if (ammoType != -1)
            o48_Game.resources[ammoType]--;
        
        var proj = instance_create(shootX, shootY, o48_ShrinkBeam);
        proj.xSpeed += 3 * dcos(45 * (faceDirection - 1));
        proj.ySpeed += 3 * dsin(-45 * (faceDirection - 1));
        var fx = scrFX(s48_ItemUse, 0.3, shootX, shootY);
        
        if (faceDirection == UP)
            fx.depth = depth + 1;
    }
    
    if (currItem == o48_Game.ITEM_NAIL_GUN && coolDownTimer >= 24)
    {
        with (o48_Game)
            scrSfx(soundNailGun, 40);
        
        coolDownTimer = 0;
        shootTimer = 25;
        
        if (ammoType != -1)
            o48_Game.resources[ammoType]--;
        
        var proj = instance_create(shootX, shootY, o48_Nail);
        proj.xSpeed += 2 * dcos(45 * (faceDirection - 1));
        proj.ySpeed += 2 * dsin(-45 * (faceDirection - 1));
        proj.imageRotation = 45 * (faceDirection - 1);
        var fx = scrFX(s48_ItemUse, 0.3, shootX, shootY);
        
        if (faceDirection == UP)
            fx.depth = depth + 1;
    }
    
    if (currItem == o48_Game.ITEM_BOOMERANG && coolDownTimer >= 32 && instance_number(o48_Boomerang) < 1)
    {
        with (o48_Game)
            scrSfxLoop(soundBoomerang, 20);
        
        coolDownTimer = 0;
        useTimer = 25;
        
        if (ammoType != -1)
            o48_Game.resources[ammoType]--;
        
        var proj = instance_create(shootX, shootY, o48_Boomerang);
        proj.xSpeed += 3 * dcos(45 * (faceDirection - 1));
        proj.ySpeed += 3 * dsin(-45 * (faceDirection - 1));
        proj.imageRotation = 45 * (faceDirection - 1);
        proj.soundBoomerang = o48_Game.soundBoomerang;
    }
    
    if (fire1 && (currItem == o48_Game.ITEM_HAZARD_BOOTS || currItem == o48_Game.ITEM_TRANSLATOR))
        scr48_TriggerMessage("is_equipped", o48_Game.ITEM_NAMES[currItem], -4);
    
    if (currItem == o48_Game.ITEM_PULSE_DEVICE && coolDownTimer >= 32)
    {
        with (o48_Game)
            scrSfx(soundPulseDevice, 40);
        
        coolDownTimer = 0;
        useTimer = 25;
        
        if (ammoType != -1)
            o48_Game.resources[ammoType]--;
        
        with (o48__Enemy)
        {
            if (xPos == o48_Game.pX && yPos == o48_Game.pY)
                hp = 0;
        }
        
        with (o48__Friendly)
        {
            if (xPos == o48_Game.pX && yPos == o48_Game.pY)
                killed = true;
        }
        
        with (o48_Gate)
        {
            if (xPos == o48_Game.pX && yPos == o48_Game.pY)
            {
                var fx = scrFX(sprite_index, 0.2, x, y);
                fx.depth = depth;
                instance_destroy();
            }
        }
        
        with (o48_Game)
            flashTimer = 24;
    }
    
    if (currItem == o48_Game.ITEM_BAIT && coolDownTimer >= 32)
    {
        with (o48_Game)
            scrSfx(soundRationPrinter, 40);
        
        coolDownTimer = 0;
        useTimer = 25;
        
        if (ammoType != -1)
            o48_Game.resources[ammoType]--;
        
        if (faceDirection == UP)
            dropY -= 20;
        
        if (faceDirection == DOWN)
            dropY += 20;
        
        if (faceDirection == LEFT)
            dropX -= 20;
        
        if (faceDirection == RIGHT)
            dropX += 20;
        
        if (collision_rectangle(dropX - 8, dropY - 8, dropX + 7, dropY + 7, oJTopDown_Wall, 0, 1))
        {
            dropX = scrQuantize(x, 4);
            dropY = scrQuantize(y, 4);
        }
        
        bait = instance_create(dropX, dropY, o48_Bait);
        scrFX(s48_ItemUse, 0.5, dropX, dropY);
    }
    
    if (currItem == o48_Game.ITEM_BOMB && coolDownTimer >= 32 && instance_number(o48_Bomb) == 0)
    {
        with (o48_Game)
            scrSfx(soundPlantBomb, 55);
        
        coolDownTimer = 0;
        
        if (ammoType != -1)
            o48_Game.resources[ammoType]--;
        
        bait = instance_create(dropX, dropY, o48_Bomb);
        scrFX(s48_ItemUse, 0.5, dropX, dropY);
    }
}
else if (fire1pressed && numItems >= 1)
{
    with (o48_Game)
    {
        scrSfx(soundNoAmmo, 30);
        
        if (ammoType != -1)
            resBlink[ammoType] = 64;
        
        if (currItem == ITEM_NAIL_GUN || currItem == ITEM_SHRINK_RAY)
            other.shootTimer = 25;
        else
            other.useTimer = 25;
    }
}
else if (fire1pressed)
{
    useTimer = 25;
}
