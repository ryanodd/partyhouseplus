if (frozen)
    exit;

if (timer == 1 && stopTime >= 2)
    scr13_FreezeFrame(32, -4, blackScreen);
else if (stopTime >= 1)
    scr13_FreezeFrame(2, id, blackScreen);

timer++;
var x1 = x - (12 * dcos(direction));
var x2 = x + (3 * dcos(direction));
var y1 = y + (12 * dsin(direction));
var y2 = y - (3 * dsin(direction));
var character = collision_line(x1, y1, x2, y2, o13__Character, false, true);

if (!verify(character) && (direction % 90) == 45)
    character = collision_line(x1, y1 + 2, x2, y2 + 2, o13__Character, false, true);

if (!verify(character) && (direction % 90) == 45)
    character = collision_line(x1, y1 - 2, x2, y2 - 2, o13__Character, false, true);

if (verify(character) && character.id != owner)
{
    if (character.objIndex != -4 && y < (character.bbox_top + 16))
    {
        if (character.objTriggerable)
        {
            with (character)
                scr13_ObjectTrigger(objIndex, other.owner, 0);
        }
        else
        {
            character.objHP -= 3;
        }
    }
    else
    {
        var launchDir = 1;
        
        if (direction == 0 || direction == 45 || direction == 315)
            launchDir = 1;
        else if (direction == 135 || direction == 180 || direction == 225)
            launchDir = -1;
        
        with (character)
            scr13_TakeDamage(1, 3 * launchDir, -5);
    }
    
    hp = 0;
}

var wall = collision_line(x1, y1, x2, y2, o13__Destructible, false, true);

if (verify(wall) && hp > 0)
{
    wall.hp -= 25;
    
    if (verify(owner))
    {
        if (owner.object_index == o13_GatlingGun)
            wall.hp -= 64;
    }
    
    if (!wall.invincible)
        wall.isFlickering = true;
    else
        wall.tInvincibleHit = 5;
    
    if (!explosive)
        wall.invincibleTimer = 24;
    
    if ((direction % 90) == 45)
    {
        var floorLeft = collision_rectangle(wall.bbox_left - 16, wall.bbox_top, wall.bbox_right - 16, wall.bbox_bottom, o13_Floor, 0, 1);
        var floorRight = collision_rectangle(wall.bbox_left + 16, wall.bbox_top, wall.bbox_right + 16, wall.bbox_bottom, o13_Floor, 0, 1);
        
        if (verify(floorLeft) && verify(floorRight))
        {
            var distLeft = point_distance(x2, y2, floorLeft.x + 8, floorLeft.y + 8);
            var distRight = point_distance(x2, y2, floorRight.x + 8, floorRight.y + 8);
            
            if (distLeft < distRight)
                floorRight = -4;
            else if (distLeft > distRight)
                floorLeft = -4;
        }
        
        if (verify(floorLeft))
        {
            floorLeft.hp -= 100;
            floorLeft.isFlickering = true;
            floorLeft.invincibleTimer = 24;
        }
        
        if (verify(floorRight))
        {
            floorRight.hp -= 100;
            floorRight.isFlickering = true;
            floorRight.invincibleTimer = 24;
        }
    }
    
    hp = 0;
}

var pickup = collision_line(x1, y1, x2, y2, o13__Pickup, false, true);

if (verify(pickup) && hp > 0)
{
    if (pickup.id != owner)
    {
        if (pickup.objTriggerable)
        {
            with (pickup)
                scr13_ObjectTrigger(objIndex, other.owner, 0);
        }
        else
        {
            pickup.objHP -= 3;
        }
        
        if (!pickup.invincible)
            pickup.isFlickering = true;
        else
            pickup.tInvincibleHit = 5;
        
        hp = 0;
    }
}

var hitSwitch = collision_line(x1, y1, x2, y2, o13_SwitchWall, false, true);

if (verify(hitSwitch))
{
    with (hitSwitch)
        scr13_ObjectTrigger(o13_Switch, other.owner, 0);
    
    hp = 0;
}

var thrown = collision_line(x1, y1, x2, y2, o13__Thrown, false, true);

if (verify(thrown))
{
    if (thrown.id != owner && thrown.objHP > 0)
    {
        if (thrown.objTriggerable)
            thrown.objTrigger = owner;
        else
            thrown.objHP -= 3;
        
        hp = 0;
    }
}

var cow = collision_line(x1, y1, x2, y2, o13_Cow, false, true);

if (verify(cow) && hp > 0)
    hp = 0;

if ((timer * speed) > (AUTO_FIRE_RANGE + 16))
{
    if (verify(owner))
        scr13_SpookCows(owner.x, owner.y);
    else
        scr13_SpookCows(x, y);
    
    if (verify(owner))
        scr13_AlertOfficers(owner, owner.x, owner.y, OFFICER_HEARING_RANGE);
    else
        scr13_AlertOfficers(-4, x, y, OFFICER_HEARING_RANGE);
    
    instance_destroy();
    exit;
}

if (hp <= 0)
{
    if (verify(owner))
        scr13_SpookCows(owner.x, owner.y);
    else
        scr13_SpookCows(x, y);
    
    if (verify(owner))
        scr13_AlertOfficers(owner, owner.x, owner.y, OFFICER_HEARING_RANGE);
    else
        scr13_AlertOfficers(-4, x, y, OFFICER_HEARING_RANGE);
    
    if (explosive)
    {
        with (o13_Game)
            scrSfx(soundExplosionSmall, 80);
        
        x -= 8;
        y -= 8;
        
        if (hspeed > 0)
            x = ceil(x / 16) * 16;
        else
            x = floor(x / 16) * 16;
        
        if (vspeed > 0)
            y = ceil(y / 16) * 16;
        else
            y = floor(y / 16) * 16;
        
        for (var i = -16; i <= 16; i += 16)
        {
            for (var j = -16; j <= 16; j += 16)
            {
                var explosion = instance_create(x + i, y + j, o13_Explosion);
                
                if (i > 0)
                    explosion.blastDir = RIGHT;
                else if (i < 0)
                    explosion.blastDir = LEFT;
                else
                    explosion.blastDir = scrChoose(LEFT, RIGHT);
            }
        }
        
        o13_Game.screenShake = 16;
    }
    
    scrFX(s13_GunFire, 1/3, x, y);
    instance_destroy();
}
