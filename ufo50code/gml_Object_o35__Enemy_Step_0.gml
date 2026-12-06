if (o35_Game.gameState != UnknownEnum.Value_1 || instance_exists(oTextBox) || (o35_Game.gameState == UnknownEnum.Value_2 && o35_Game.spellPosCount > 1))
    exit;

var _exit = state == UnknownEnum.Value_m99;

with (o35_Player)
{
    if (state < 0)
        _exit = true;
    
    if (mainReplacer)
    {
        _exit = false;
        break;
    }
}

if (deathSoundBuffered)
{
    if (soundDie != -1)
        scrSfx(soundDie, 60, false, false);
    
    deathSoundBuffered = false;
}

if (_exit)
    exit;

if (poisonImmune >= 1)
{
    if (isPoisoned)
    {
        if (poisonImmune == 1)
        {
            poisonImmune = 2;
            scrTextPopup(x, y, scrStringFormat("{}!", scrString("status_immune")), 60);
        }
        
        isPoisoned = 0;
    }
    
    poisonImmune = max(poisonImmune - 0.01, 1);
}

if (burningImmune >= 1)
{
    if (isBurning)
    {
        if (burningImmune == 1)
        {
            burningImmune = 2;
            scrTextPopup(x, y, scrStringFormat("{}!", scrString("status_immune")), 60);
        }
        
        isBurning = 0;
    }
    
    burningImmune = max(burningImmune - 0.01, 1);
}

if (frozenImmune >= 1)
{
    if (isFrozen)
    {
        if (frozenImmune == 1)
        {
            frozenImmune = 2;
            scrTextPopup(x, y, scrStringFormat("{}!", scrString("status_immune")), 60);
        }
        
        isFrozen = 0;
    }
    
    frozenImmune = max(frozenImmune - 0.01, 1);
}

target = instance_nearest(x, y, o35_Player);

if (o35_Game.isInvisible || target.state < 0)
    target = -4;

if (hp <= 0)
    exit;

if (isSilenced > 0)
    isSilenced = max(0, isSilenced - 0.1);

if (isShielded > 0)
    isShielded = max(0, isShielded - 0.1);

if (isHasted > 0)
    isHasted = max(0, isHasted - 0.1);

if (isStone > 0)
    isStone = max(0, isStone - 0.1);

if (isSlowed > 0)
    isSlowed = max(isSlowed - 0.5, 0);

if (isPoisoned > 0)
{
    if (scrIRandom(10) <= 2 && hp > 1)
        hp = max(hp - (1 + (poisonImmune == -1)), 1);
    
    isPoisoned = max(0, isPoisoned - 0.1);
}

if (isWhirled > 0)
{
    state = UnknownEnum.Value_5;
    animCount = 30;
    attackCount = 30;
    sprite_index = spriteHurt;
    img = 3;
    isWhirled--;
    y = approach(y, 152 - (16 * !inForeground) - (isWhirled * 5), 6);
    z = 152 - (16 * !inForeground) - y;
}

if (isFrozen > 0)
{
    state = UnknownEnum.Value_5;
    animCount = 3;
    sprite_index = spriteHurt;
    img = 4;
    attackCount = 10;
    
    if (frozenImmune >= 0 || scrChoose(0, 0, 1))
        isFrozen--;
    
    if (isBurning)
    {
        isBurning = 0;
        isFrozen = 0;
    }
}

if (isBurning > 0)
{
    if ((isBurning % 1) > ((isBurning + 0.02) % 1))
        hp = max(hp - (scrIRandomRange(5, 8) + (3 * (burningImmune == -1))), 0);
    
    isBurning = max(0, isBurning - 0.02);
    
    if (isFrozen)
    {
        isBurning = 0;
        isFrozen = 0;
    }
}

if (isFlashing > 0)
    isFlashing = max(0, isFlashing - 1);

if (inForeground)
{
    if (state == UnknownEnum.Value_3)
        depth = 5;
    else if (state == UnknownEnum.Value_6)
        depth = 8;
    else
        depth = 10;
}
else
{
    depth = 20;
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_5 = 5,
    Value_6
}
