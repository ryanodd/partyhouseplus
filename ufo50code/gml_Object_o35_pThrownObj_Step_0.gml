if (!instance_exists(o35_Player))
{
    instance_destroy();
    exit;
}
else if (instance_exists(oTextBox) || o35_Game.gameState != 1)
{
    exit;
}

if (hitStop != 0)
{
    hitStop = -approach(hitStop, 0, 1);
    exit;
}

vspd = approach(vspd, 6, gravPow);
var _bounceBottomY = lerp(152, 224, bounceDirection);

if (slideNear)
    _bounceBottomY = lerp(152, 200, bounceDirection);

if (image_index != 3 || bounceDirection == 0)
{
    image_index = round(atDepth * 2);
    image_angle += (hspd * 2);
}
else
{
    image_angle = 0;
}

if (y > _bounceBottomY)
{
    if (bounceOffBottom <= 0 && bounceDirection == 1)
    {
        instance_destroy();
        exit;
    }
    else if (vspd > 0)
    {
        if (slideNear)
        {
            vspd = min(vspd * -0.5, -1);
            y = min(y, _bounceBottomY);
            
            if (atDepth == 0)
            {
                if (abs(hspd) <= 1)
                {
                    hspd = sign(hspd);
                    image_index = 3;
                    image_angle = 0;
                }
                else
                {
                    hspd *= 0.9;
                }
            }
        }
        else
        {
            vspd = -vspd;
            hitTime = 20;
        }
        
        bounceDirection = 1;
        bounceOffBottom--;
    }
}

if (y < 16)
{
    vspd *= -(0.5 + (0.5 * (gravPow == 0)));
    y = 16;
}

if (x < 112)
{
    hspd *= -0.8;
    x = 112;
}

if (x > 272)
{
    hspd *= -0.8;
    x = 272;
}

x += hspd;
y += vspd;

if (bounceDirection == 0)
{
    atDepth = approach(atDepth, 1, 0.06);
    mask_index = s35_Hitbox;
}
else
{
    atDepth = approach(atDepth, 0, 0.06);
    mask_index = s35_Hitbox32;
}

var _collide = -4;

switch (atDepth)
{
    case 1:
        if (hitTime-- > 10)
            visible = !visible;
        else
            visible = true;
        
        _collide = -4;
        
        with (o35__Enemy)
        {
            if (_collide == -4)
            {
                if (hp > 0 && place_meeting(x, y, other.id) && inForeground)
                    _collide = id;
            }
            else if (hp > 0 && place_meeting(x, y, other.id) && inForeground && point_distance(other.x, other.y, x, y) < point_distance(other.x, other.y, _collide.x, _collide.y))
            {
                _collide = id;
            }
        }
        
        if (hitTime <= 0 && _collide != -4)
        {
            hitStop = 40;
            var _didHit = false;
            
            with (_collide)
            {
                var hprev = hp;
                var _bonus = 0;
                
                if (armored)
                {
                    if (other.bonusVsArmor > 0)
                        other.attackPow += other.bonusVsArmor;
                    else if (other.bonusVsArmor < 0)
                        other.attackPow = max(other.attackPow - other.bonusVsArmor, 1);
                }
                else if (other.bonusVsArmor < 0)
                {
                    other.attackPow += abs(other.bonusVsArmor);
                }
                else if (other.bonusVsArmor > 0)
                {
                    other.attackPow = max(other.attackPow - other.bonusVsArmor, 1);
                }
                
                if (other.ignoreDef)
                    scr35_EnemyHit(id, other.id, other.attackPow);
                else
                    scr35_EnemyHit(id, other.id, max(other.attackPow - scrIRandomRange(ceil(defense * 0.25), defense), 1));
                
                if (hp < hprev)
                {
                    o35_Game.mp = min(o35_Game.mp + 1, o35_Game.mpMax);
                    
                    if (other.isCritical && !(other.critVsArmor == -1 && armored) && !(other.critVsArmor == 1 && !armored))
                    {
                        if (hp > 0)
                        {
                            with (o35_Game)
                                scrSfx(soundEnemyDamageCrit, 51);
                        }
                        
                        with (scrTextPopup(x, y, scrString("strike_crit"), 60))
                            depth = -1000;
                        
                        other.isCritical = false;
                        
                        if (other.canStun)
                        {
                            if (hp > 0)
                            {
                                with (o35_Game)
                                    scrSfx(soundEnemyDamageStun, 51);
                            }
                            
                            state = UnknownEnum.Value_5;
                            stunCount = stunCountLong * 3;
                            animCount = stunCountLong * 3;
                            
                            with (scrTextPopup(x, y, scrString("strike_stun"), 60))
                            {
                                depth = -1000;
                                y += 10;
                            }
                            
                            other.canStun = false;
                        }
                    }
                    
                    _didHit = true;
                }
            }
            
            if (_didHit)
            {
                vspd = -2;
                hspd = lengthdir_x(5, point_direction(_collide.x, _collide.y, x, y));
                
                if (alternateDirection == 1)
                    bounceDirection = 1;
                else
                    hitTime = 20;
                
                if (slideNear)
                {
                    o35_Game.bugLife -= 2;
                    
                    if (o35_Game.bugLife <= 0)
                    {
                        instance_destroy();
                        scr35_PlayerHasItem(UnknownEnum.Value_52, -1, 1);
                    }
                }
                else if (bounceCount++ > bounceCountMax)
                {
                    instance_destroy();
                    
                    with (instance_create(x, y, oFX_TimedSprite))
                    {
                        sprite_index = other.sprite_index;
                        image_index = other.image_index;
                        image_angle = round(other.image_angle / 90) * 90;
                        image_speed = 0;
                        alarm[0] = 60;
                        flicker = true;
                    }
                }
            }
        }
        
        break;
    
    case 0:
        if (bounceOffBottom <= 0 && image_index == 0 && vspd > 0)
            visible = !visible;
        else
            visible = true;
        
        _collide = instance_place(x, y, o35_pHit);
        
        if (_collide == -4)
        {
            _collide = instance_place(x, y, o35_Player);
            
            if (_collide != -4 && !(_collide.state == 1 || (_collide.dodge && !slideNear)))
                _collide = -4;
        }
        
        if (_collide != -4)
        {
            hitStop = 10;
            
            if (y < 108 || vspd > 1 || slideNear)
            {
                x = mean(x, _collide.x);
                y = mean(y, _collide.y);
                
                if (_collide.object_index == o35_Player)
                    vspd = -(8 + (3 * (_collide.img == 2)));
                else
                    vspd = -8;
                
                hspd = x - _collide.x;
                bounceDirection = 0;
                visible = true;
            }
            
            hitTime = 10;
            bounceCount++;
        }
        
        break;
}

enum UnknownEnum
{
    Value_5 = 5,
    Value_52 = 52
}
