scr48_InitConstants();
scr48_InitVariables();
scrRandomize(3940);
randSeed = 1;
set_view(0, 0);
border = instance_create(0, 0, o48_BorderShadow);

with (border)
    depth = other.BG_DEPTH - 1;

scrMessageSet("");
firstPlay = false;
scrInputClear();
scrLoadGame();
bgmBuffer = -4;
inDungeon = false;
soundUFODrop = sfx_hover_loop00;
soundUFOLand = sfx_land02;
soundUFOTakeoff = sfx_takeoff00;
soundUFORecharge = sfx_powerup00;
soundPlayerHurt = sfx_damage04;
soundGameOver = sfx_die08;
soundNavi = sfx_navi01;
soundTradeSuccess = sfx_select09;
soundTradeFail = sfx_nope03;
soundText = sfx_text_loop00c;
soundResource = sfx_collect03;
soundSwitchItem = sfx_switch02;
soundDropItem = sfx_jump02;
soundShrinkRay = sfx_shot10;
soundShrunkDown = sfx_magic04;
soundPlantBomb = sfx_crack01e;
soundExplode = sfx_explosion02;
soundBoomerang = sfx_spin_loop00;
soundNailGun = sfx_shot08;
soundPulseDevice = sfx_special03;
soundRationPrinter = sfx_bonk00;
soundNoAmmo = sfx_nope02;
soundEnemyShot = sfx_shot00;
soundEnemyHit = sfx_damage01;
soundEnemyDie = sfx_die02;
soundItemCollect = sfx_special04b;
soundHealthUpgradeCollect = sfx_special04c;
soundMapCollect = sfx_special04a;
soundHealthGain = sfx_special04d;
soundCrystalsShatter = sfx_select03;
soundTransition = sfx_transition02;
soundDeflect = sfx_deflect00;
soundWarp = sfx_warp00;
soundFlyArrive = sfx_buzz00;
scr48_AttractMode();

if (global.cheatID == 1)
{
    state = STATE_SEED_SELECTION;
    prevState = state;
    futureState = state;
}
