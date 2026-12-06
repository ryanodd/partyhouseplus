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
var _lord = -4;
var _orbitTime = 0;
var _count = 0;
var _chand = 0;

if (instance_exists(o35_eAbyssLord))
{
    _lord = o35_eAbyssLord;
    _orbitTime = _lord.generalTimer;
    
    with (o35_eAbyssLordHand)
    {
        if (id < other.id)
            _chand++;
        
        _count++;
    }
    
    if (state == UnknownEnum.Value_0 || state == UnknownEnum.Value_1 || state == UnknownEnum.Value_2)
        orbitTimeActual -= (angle_difference(orbitTimeActual, _orbitTime + ((360 / _count) * _chand)) * 0.2);
}

if (state == UnknownEnum.Value_m1 && _lord != -4)
{
    sprite_index = spriteIntro;
    depth = _lord.depth - 2;
    
    if (((_orbitTime + ((360 / _count) * _chand)) % 360) > 270)
    {
        sprite_index = spriteIdle;
        image_speed = 0.2;
        state = UnknownEnum.Value_0;
        attackCount = 60;
    }
    else
    {
        orbitTimeActual = 270;
    }
}

if ((state == UnknownEnum.Value_0 || state == UnknownEnum.Value_1 || state == UnknownEnum.Value_2 || state == UnknownEnum.Value_m1) || (state == UnknownEnum.Value_3 && attackCurr == 1))
{
    if (_lord != -4)
    {
        x = clamp(lerp(x, clamp(_lord.x, 144, 240) + lengthdir_x(64, orbitTimeActual), 0.1), 96, 288);
        y = lerp(y, ((_lord.y + lengthdir_y(32 + (32 * (_lord.fightMode == 4)), orbitTimeActual)) - 16) + lengthdir_y(8, current_time * 0.6), 0.1);
        z = 152 - y;
        moveCount++;
    }
}

var _handsCurrentlyAttacking = 0;

with (o35_eAbyssLordHand)
{
    if (id != other.id && state == 3 && attackCurr == 0 && other.attackCurr == 0)
        _handsCurrentlyAttacking++;
}

if (instance_exists(_lord) && _handsCurrentlyAttacking < _lord.fightMode)
{
    if (!scr35_EnemyDecideAttack() && lengthdir_y(32, orbitTimeActual) < 0)
        attackCount = max(attackCount, 10);
}

var _proj = scr35_EnemyStep(false, true, false, false, false, false, false, false);

if (_proj != -4 && attackCurr == 1)
{
    var _targ = target;
    
    with (_proj)
    {
        moveType = 1;
        doDestroy = false;
        alarm[0] = 5;
        alarm[1] = 30;
        visible = false;
        depth = -5;
        image_xscale = scrChoose(1, -1);
        y = 215;
        xVel = 0;
        xAcc = 0;
        xForce = 0;
        yVel = 0;
        yAcc = 0;
        yForce = 0;
        isHoming = true;
        mask_index = s35_Hitbox;
        attackPow = 10;
    }
    
    scrFX(sFX_Pow, 0.5, x, y - 16);
}

if (_lord != -4)
{
    if (state == UnknownEnum.Value_3 || state == UnknownEnum.Value_4 || state == UnknownEnum.Value_m1 || _lord.fightMode == 4)
        depth = _lord.depth - 2;
    else if (lengthdir_y(32, orbitTimeActual) > 0)
        depth = _lord.depth - 2;
    else if (lengthdir_y(32, orbitTimeActual) < 0)
        depth = _lord.depth + 2;
}

if (isVanishing == 10)
    o35_Game.mp = min(o35_Game.mp + 10, o35_Game.mpMax);

enum UnknownEnum
{
    Value_m1 = -1,
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4
}
