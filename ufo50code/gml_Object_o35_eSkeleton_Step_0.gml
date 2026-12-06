if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();
scr35_EnemyDecideAttack();
scr35_EnemyDecideJumpIn(2, 2, 1);
scr35_EnemyDecideJumpOut(2, hpMax * 0.25, true, false);
var _strike = scr35_EnemyStep(false, false, false, false, false, false, false, false);

if (_strike != -4)
{
    _strike.sprite_index = s35_fxSkelSlash;
    
    if (global.canDoShaders)
        _strike.image_blend = global.palette[8];
}
