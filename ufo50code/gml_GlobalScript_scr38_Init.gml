function scr38_Init()
{
    global.g38_level = 100;
    global.g38_orbs = 0;
    global.g38_livesMax = 8;
    global.g38_lives = global.g38_livesMax;
    global.g38_fuelMax = 800;
    global.g38_fuel = global.g38_fuelMax;
    global.g38_coin = 0;
    global.g38_path = array_create(2, 0);
    global.g38_sagePath = array_create(2, -1);
    global.g38_item = array_create(40, false);
    global.g38_hudItem[0] = 0;
    global.g38_hudItemCount = 0;
    global.g38_lights = false;
    global.g38_magnets = true;
    global.g38_shortcut = false;
    global.g38_shopRand = 0;
    global.g38_bg_back = -1;
    global.g38_bg_mid = -1;
    global.g38_bg_front = -1;
    global.g38_itemBought = array_create(40, 0);
    global.g38_furthestLevel = 0;
    global.g38_mostScrolls = 0;
    global.spawn_jumper = false;
    global.spawn_runner = false;
    global.spawn_teleghost = false;
}
