event_inherited();

if (faceLeft)
    xscale = -1;
else
    xscale = 1;

var _hit = -4;

if (attacking)
{
    if (sprite_index == s45_pAsimovKickJump || sprite_index == s45_pAsimovPunchCrouch || floor(image_index) >= 1)
    {
        var _attackXOff = 14;
        
        if (sprite_index == s45_pAsimovKickStand)
            _attackXOff = 18;
        
        if (sprite_index == s45_pAsimovPunchCrouch)
            _attackXOff = 18;
        
        var _attackYOff = -8;
        
        if (sprite_index == s45_pAsimovKickJump)
        {
            _attackYOff = 0;
            attackIndex++;
        }
        
        if (sprite_index == s45_pAsimovPunchCrouch)
            _attackYOff = 16;
        
        _hit = instance_create(x + (_attackXOff * xscale), y + _attackYOff, o45__PlayerHit);
        _hit.canPickup = sprite_index == s45_pAsimovPunchCrouch;
        var _makeEffect = false;
        var _effectDuration = 7;
        var _effectSprite = s45_pAsimovPunchEffect;
        
        if (sprite_index == s45_pAsimovPunchCrouch && !attackingPrev)
        {
            _makeEffect = true;
            _attackYOff += 7;
            _attackXOff += (0 * xscale);
            _effectDuration = 10;
            _effectSprite = s45_pAsimovPunchCrouchEffect;
        }
        else if (!(sprite_index == s45_pAsimovKickJump || sprite_index == s45_pAsimovPunchCrouch || sprite_index == s45_pAsimovOwlPunch) && floor((image_index - image_speed) < 1))
        {
            _makeEffect = true;
            _attackYOff -= 3;
            _attackXOff += (0 * xscale);
        }
        
        if (_makeEffect && !place_meeting(x, y, o45_aBarrel))
        {
            var _hitFx = instance_create(x + (_attackXOff * xscale), y + _attackYOff, o45__PlayerHit);
            _hitFx.sprite_index = _effectSprite;
            _hitFx.image_xscale = xscale;
            _hitFx.image_speed = 2;
            _hitFx.hspeed = xscale * 6;
            _hitFx.friction = 0.7;
            _hitFx.visible = true;
            _hitFx.alarm[0] = _effectDuration;
            _hitFx.attackIndex = attackIndex;
        }
    }
}

with (_hit)
{
    attackIndex = other.attackIndex;
    event_user(EVENT_COLLISIONS);
    alarm[0] = 1;
}

attackingPrev = attacking;
