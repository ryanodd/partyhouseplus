if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

with (o35_eAbyssLord)
{
    if (hp == 0)
        other.hp = 0;
}

event_inherited();
scr35_EnemyStep(true, true, true, false, false, false, false, false);
var _lord = -4;
var _orbitTime = 0;
var _count = 0;
var _chand = 0;

if (instance_exists(o35_eAbyssLord))
{
    _lord = o35_eAbyssLord;
    _orbitTime = o35_eAbyssLord.generalTimer;
    
    with (o35_eAbyssLordGem)
    {
        if (id < other.id)
            _chand++;
        
        _count++;
    }
    
    orbitTimeActual = _orbitTime + ((360 / _count) * _chand);
    
    if (state != 4)
    {
        moveCount--;
        x = lerp(x, 192 - lengthdir_x(64, orbitTimeActual), 0.1);
        y = lerp(y, 24 + lengthdir_y(8, orbitTimeActual) + ((gemIndex == (_lord.fightMode + 1)) * state * 64), 0.1);
    }
}

z = 152 - y;

if (state != UnknownEnum.Value_m99)
{
    if (state == UnknownEnum.Value_4)
        stunCount = stunCountLong;
    else if (moveCount <= 0)
        moveCount = 1500;
    else if (moveCount < 1400)
        state = (moveCount div 200) % 3;
    else
        state = UnknownEnum.Value_1;
}

if ((generalTimer++ % 8) == 2)
{
    with (instance_create(x, y, oFX_TimedSprite))
    {
        sprite_index = other.sprite_index;
        image_index = 0;
        image_speed = 0;
        depth = other.depth + 1;
        flicker = true;
        
        if (other.gemIndex == 1)
            matte = global.palette[15];
        else if (other.gemIndex == 2)
            matte = global.palette[11];
        else if (other.gemIndex == 3)
            matte = global.palette[21];
        
        alarm[0] = 18;
    }
}

if (_lord != -4)
{
    if ((moveCount % 120) == 0)
        _lord.hp = min(_lord.hp + 1, _lord.hpMax);
    
    if (lengthdir_y(32, orbitTimeActual) > 0)
        depth = 2;
    else if (lengthdir_y(32, orbitTimeActual) < 0)
        depth = 1;
    
    if (isVanishing == 5)
    {
        moveCount = 1500;
        _lord.fightMode = 3;
        
        with (o35_eAbyssLordGem)
        {
            if (hp > 0)
            {
                _lord.fightMode = gemIndex - 1;
                
                if (scrChoose(true, false))
                    break;
            }
        }
        
        if (_lord.fightMode == 3)
            ds_list_set(_lord.attackTraits, 0, array_create(0));
        
        with (o35_eAbyssLordHand)
            hp = 0;
        
        with (o35__Enemy)
        {
            if (object_index != o35_eAbyssLord && object_index != o35_eAbyssLordGem)
                hp = 0;
        }
        
        with (o35_eProjectile)
            instance_destroy();
        
        with (o35_eAbyssLord)
        {
            if (fightMode == 4)
                break;
            
            sprite_index = spriteIdle;
            state = UnknownEnum.Value_m2;
            animCount = 120;
            xstart = x;
            ystart = y;
            
            if (other.gemIndex == 1)
                burningImmune = 0;
            
            if (other.gemIndex == 2)
                poisonImmune = 0;
            
            if (other.gemIndex == 3)
                frozenImmune = 0;
        }
        
        instance_destroy();
        
        for (var i = 0; i < 8; i++)
        {
            with (instance_create(x, y, oFX_TimedSprite))
            {
                sprite_index = sFX_WhiteBall;
                speed = 1;
                direction = i * 45;
                alarm[0] = 60;
                depth = -20;
                image_speed = 0.5;
            }
            
            o35_Game.gameState = -1;
            o35_Game.pauseCount = 80;
        }
    }
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_m2 = -2,
    Value_1 = 1,
    Value_4 = 4
}
