scrRandomize(39);
scrInputClear();
boss = -4;
bossCount = 0;
state = 0;
roomPrev = rm10_SubHunt;
baseState = 0;
itemSelect = 0;
base_init = false;
base_delay_frame = false;
_rowSize = 5;
_itemCount = _rowSize * 2;
_spr = array_create(_itemCount);
_name = array_create(_itemCount);
_desc = array_create(_itemCount);
startBase = 0;
instance_control_area1 = [o10_Garbage, o10_eSquiddy, o10_eAnemoneD, o10_eHermitCrab, o10_eFish, o10_eCuttleFish, o10_eStarfish, o10_eSeahorse, o10_eSwordFish, o10_eClownFish];
instance_control_area2 = [o10_Garbage, o10_eSquiddy, o10_eAnemoneD, o10_eHermitCrab, o10_eFish, o10_eCuttleFish, o10_eStarfish, o10_eSeahorse, o10_ePuffer, o10_Manta, o10_eJelly, o10_eClownFish];
instance_control_area3 = [o10_Garbage, o10_eAnemoneD, o10_eFish, o10_eHermitCrab, o10_eJelly, o10_eAngler, o10_eBobbit, o10_SpiderCrab, o10_eWorm, o10_SteamJet];
proximity_list = ds_list_create();
t = 0;
blocksBusted[0] = 0;
blocksBusted[1] = 0;
blocksBusted[2] = 0;
numFuel = 20;
numTorpedo = 10;
powFuel = array_create(numFuel, 0);
powTorpedo = array_create(numTorpedo, 0);
itemCapacity = 2;
has_missileSys = false;
has_radarSys = false;
has_busterSys = false;
has_chargeSys = false;
has_fuelSys = false;
has_boostSys = false;
has_armorSys = false;
has_lightSys = false;
has_drillSys = false;
has_aimSys = false;
missileSys = false;
radarSys = false;
busterSys = false;
chargeSys = false;
fuelSys = false;
boostSys = false;
armorSys = false;
lightSys = false;
drillSys = false;
aimSys = false;
currArmor = 0;
eggTempArea = [];
eggStored = 0;
collectedEggs = 0;
returnTrips = 0;
itemEquip = array_create(4, -1);
carryCurr = 0;
carry = [];
itemsCollected = array_create(300, 0);
fuelMax = 1000;
currFuel = 1000;
fuelTanksMax = 4;
fuelTanks = fuelTanksMax;
fuelTanksLerp = fuelTanksMax;
torpRange = 0;
px = 0;
currFuelLerp = currFuel;
sharkHP_max = 500;
octoHP_max = 500;
morayHP_max = 600;
nautilusHP_max = 800;
vampireHP_max = 1000;
alienHP_max = 1400;
nautilusHP = nautilusHP_max;
octoHP = octoHP_max;
morayHP = morayHP_max;
sharkHP = sharkHP_max;
vampireHP = vampireHP_max;
alienHP = alienHP_max;
bossWins = 0;
story_text = array_create(15, "");
item_name = array_create(17, "");
item_description = array_create(17, "");
item_sub_description = array_create(17, "");
story_text[UnknownEnum.Value_1] = scrString("story_textBox_intro");
story_text[UnknownEnum.Value_2] = scrString("story_a_2");
story_text[UnknownEnum.Value_3] = scrString("story_a_3");
story_text[UnknownEnum.Value_4] = scrString("story_textBox_buster");
story_text[UnknownEnum.Value_5] = scrString("story_textBox_missile");
story_text[UnknownEnum.Value_6] = scrString("story_textBox_drill");
story_text[UnknownEnum.Value_7] = scrString("story_textBox_dcharge");
story_text[UnknownEnum.Value_8] = scrString("story_b_2");
story_text[UnknownEnum.Value_9] = scrString("story_c_2");
story_text[UnknownEnum.Value_10] = scrString("story_d_2");
story_text[UnknownEnum.Value_11] = scrString("story_e_2");
story_text[UnknownEnum.Value_12] = scrString("story_f_2");
story_text[UnknownEnum.Value_14] = scrString("story_textBox_default");
item_name[UnknownEnum.Value_3] = scrString("itemname_missilesys");
item_name[UnknownEnum.Value_4] = scrString("itemname_radarsys");
item_name[UnknownEnum.Value_5] = scrString("itemname_bustersys");
item_name[UnknownEnum.Value_6] = scrString("itemname_chargesys");
item_name[UnknownEnum.Value_7] = scrString("itemname_fuelsys");
item_name[UnknownEnum.Value_8] = scrString("itemname_armorsys");
item_name[UnknownEnum.Value_9] = scrString("itemname_powerdash");
item_name[UnknownEnum.Value_10] = scrString("itemname_lightsys");
item_name[UnknownEnum.Value_11] = scrString("itemname_drillsys");
item_name[UnknownEnum.Value_12] = scrString("itemname_aimsys");
item_description[UnknownEnum.Value_3] = scrString("describe_missile");
item_description[UnknownEnum.Value_4] = scrString("describe_radar");
item_description[UnknownEnum.Value_5] = scrString("describe_buster");
item_description[UnknownEnum.Value_6] = scrString("describe_charge");
item_description[UnknownEnum.Value_7] = scrString("describe_fuel");
item_description[UnknownEnum.Value_8] = scrString("describe_armor");
item_description[UnknownEnum.Value_9] = scrString("describe_powerd");
item_description[UnknownEnum.Value_10] = scrString("describe_light");
item_description[UnknownEnum.Value_11] = scrString("describe_drill");
item_description[UnknownEnum.Value_12] = scrString("describe_aim");
item_sub_description[UnknownEnum.Value_3] = scrString("itemsub_missilesys");
item_sub_description[UnknownEnum.Value_4] = scrString("itemsub_radarsys");
item_sub_description[UnknownEnum.Value_5] = scrString("itemsub_bustersys");
item_sub_description[UnknownEnum.Value_6] = scrString("itemsub_chargesys");
item_sub_description[UnknownEnum.Value_7] = scrString("itemsub_fuelsys");
item_sub_description[UnknownEnum.Value_8] = scrString("itemsub_armorsys");
item_sub_description[UnknownEnum.Value_9] = scrString("itemsub_powerdash");
item_sub_description[UnknownEnum.Value_10] = scrString("itemsub_lightsys");
item_sub_description[UnknownEnum.Value_11] = scrString("itemsub_drillsys");
item_sub_description[UnknownEnum.Value_12] = scrString("itemsub_aimsys");
str_equipment_done = scrString("equipment_done");
str_equipment_equipped = scrString("equipment_equipped");
str_game_win = scrString("game_win");
str_equipment_choose = "";
base_text_main = ["", "", ""];
deathEnding = false;
skipFrame = false;
dialog_queue = ds_queue_create();
dialog_curr[0] = "";
dialog_curr[1] = "";
dialog_time = 0;
dialog_duration = 10;
dialog_face = 0;
storyCurr = UnknownEnum.Value_1;
storyCurrSub = 0;
storyDone = 0;
view_xprevious = camera_get_view_x(view_get_camera(0));
view_yprevious = camera_get_view_y(view_get_camera(0));
saveGameExists = false;
scrLoadGame();

if (!saveGameExists)
    state = -100;

fuelTanks = fuelTanksMax;
fuelTanksLerp = fuelTanksMax;
spawnBosses = true;
gameOverTime = 0;
gameOverTimeMax = 180;
postBossTransition = false;
postDeathTransition = true;
postStoryTransition = 1;
scr10_AttractMode();

if (global.cheatID > 0)
{
    postStoryTransition = 0;
    state = 0;
}

var n = 0;
BGM_STATE_OFF = n++;
BGM_STATE_CUTSCENE = n++;
BGM_STATE_SURFACE = n++;
BGM_STATE_EXPLORE = n++;
BGM_STATE_BOSS = n++;
BGM_STATE_AFTERMATH = n++;
BGM_STATE_TRANSITION = n++;
bgmState = BGM_STATE_OFF;
bgmTrig = false;
tBgm = 999;
bgmSurface[0] = bgm10_surfaceA;
bgmSurface[1] = bgm10_surfaceB;
surfaceWaveCycle = 0;
drSoundTrig = 0;

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_11,
    Value_12,
    Value_14 = 14
}
