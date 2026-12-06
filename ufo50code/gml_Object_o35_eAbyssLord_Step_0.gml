if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();

if (currentDialog < 1)
{
    muteBGM();
    var _str1 = string_line_breaks(scrString("boss_dialog_1"), 26, 3);
    var _str2 = string_line_breaks(scrString("boss_dialog_2"), 26, 3);
    var _str3 = string_line_breaks(scrString("boss_dialog_3"), 26, 3);
    var _h = max(scrDrawTextBoxGetHeight(_str1, 32, 16, 3), scrDrawTextBoxGetHeight(_str2, 32, 16, 3), scrDrawTextBoxGetHeight(_str3, 32, 16, 3));
    scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, _h, -10, _str1[0], _str1[1], _str1[2], _str2[0], _str2[1], _str2[2], _str3[0], _str3[1], _str3[2]);
    currentDialog = 1;
    exit;
}

if (!bgmTrig)
{
    scrBGM(bgm35_boss);
    bgmTrig = true;
}

scr35_EnemyDecideAttack();
scr35_EnemyStep(true, true, true, false, false, false, false, false);

if ((hp <= 1 || state == UnknownEnum.Value_m99) && fightMode < 4)
{
    inForeground = true;
    hp = 1;
    state = scrChoose(UnknownEnum.Value_1, UnknownEnum.Value_2);
    sprite_index = spriteIdle;
    x = approach(x, 192, 1);
    y = approach(y, 116, 1);
    
    if (x == 192 && y == 116)
    {
        if (moveCount-- > 0)
            exit;
        
        if (ds_map_find_value(o35_Game.myInventory, "WEAPON") == UnknownEnum.Value_12)
            o35_Game.trueEnding = true;
        
        if (o35_Game.trueEnding)
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "boss_dialog_4_TRUE");
        else
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "boss_dialog_4");
        
        hp = hpMax;
        fightMode = 4;
        attackTypes = 5;
        poisonImmune = 1;
        burningImmune = 1;
        frozenImmune = 1;
        
        with (o35__Enemy)
        {
            if (id != other.id)
                hp = 0;
        }
    }
    else
    {
        moveCount = 120;
    }
    
    exit;
}

with (o35_eProjectile)
{
    if (sprite_index == s35_AbyssLordFireColumnWider && alarm[0] >= 59)
        alarm[0] = 40;
}

if (state == UnknownEnum.Value_m2)
{
    if (animCount-- <= 0)
        state = scrChoose(UnknownEnum.Value_1, UnknownEnum.Value_2);
}
else if (state == UnknownEnum.Value_0)
{
    state = scrChoose(UnknownEnum.Value_1, UnknownEnum.Value_2);
}
else if (state == UnknownEnum.Value_3)
{
    event_user(0);
}
else if (state == UnknownEnum.Value_1 || state == UnknownEnum.Value_2)
{
    event_user(1);
}
else if (state == UnknownEnum.Value_4 && fightMode != 0)
{
    y -= 0.5;
    z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
    
    if (fightMode == 4)
    {
        with (instance_create(x + scrIRandomRange(-64, 64), y + scrIRandomRange(-64, 64), oFX_TimedSprite))
        {
            move_snap(16, 16);
            x += 8;
            y += 8;
            sprite_index = s35_eAbyssLordEye2;
            image_index = scrChoose(0, 1, 2);
            image_speed = 0.3;
            image_xscale = scrChoose(-1, 1);
            alarm[0] = 30 + scrIRandom(64);
            depth = other.depth + 5;
            animLoop = false;
        }
    }
}

if (state != UnknownEnum.Value_4 && fightMode == 3)
    spriteHurt = scrChoose(s35_eAbyssLordRubyHurt, s35_eAbyssLordEmeraldHurt, s35_eAbyssLordSapphireHurt);

if (fightMode == 0)
{
    if (attackCurr > 1)
        attackCurr = 0;
}
else if (fightMode == 1)
{
    attackCurr = 0;
    
    if (instance_number(o35_eAbyssLordHand) < (5 - instance_number(o35_eAbyssLordGem)))
        attackCurr = 2;
}
else if (fightMode == 2)
{
    attackCurr = 0;
}
else if (fightMode == 3)
{
    if (attackCurr > 2)
        attackCurr = 0;
}
else if (fightMode == 4)
{
    if (attackCurr == 0)
        attackCurr = 1;
}

if (instance_number(o35__Enemy) >= 5 && attackCurr == 2)
    attackCurr += 1;

if ((generalTimer++ % 8) == 2 && fightMode < 3)
{
    var _my_frame = image_index;
    
    switch (state)
    {
        case 3:
        case 4:
        case 5:
        case -99:
            _my_frame = img;
            break;
        
        case 0:
            _my_frame = 0;
            break;
        
        default:
            _my_frame = -1;
            break;
    }
    
    with (instance_create(x, y, oFX_TimedSprite))
    {
        sprite_index = other.sprite_index;
        image_index = _my_frame;
        image_speed = 0;
        depth = other.depth + 5;
        flicker = true;
        
        if (other.fightMode == 0)
            matte = global.palette[15];
        else if (other.fightMode == 1)
            matte = global.palette[11];
        else if (other.fightMode == 2)
            matte = global.palette[21];
        else
            matte = global.palette[3];
        
        alarm[0] = 18;
    }
}
else if (((generalTimer % 30) == 2 || (generalTimer % 150) == 6) && fightMode == 4)
{
    repeat (scrIRandomRange(1, 2))
    {
        with (instance_create(x + scrIRandomRange(-64, 64), y + scrIRandomRange(-64, 64), oFX_TimedSprite))
        {
            move_snap(16, 16);
            x += 8;
            y += 8;
            sprite_index = s35_eAbyssLordEye1;
            image_speed = 0.2 + scrRandom(0.3);
            image_xscale = lerp(1, -1, x > other.x);
            alarm[0] = 30 + scrIRandom(24);
            depth = other.depth + 5;
            animLoop = false;
        }
    }
}

if (state == UnknownEnum.Value_m99)
{
    if (isVanishing == 5)
        scrSfx(sfx_explosion08, 80);
    
    if ((isVanishing % 10) == 0)
        instance_create(x + scrIRandomRange(-64, 64), y + scrIRandomRange(-64, 64), oFX_ExplosionBig);
    
    if ((isVanishing % 5) == 0)
        instance_create(x + scrIRandomRange(-64, 64), y + scrIRandomRange(-64, 64), oFX_ExplosionSmall);
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_m2 = -2,
    Value_0 = 0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_12 = 12
}
