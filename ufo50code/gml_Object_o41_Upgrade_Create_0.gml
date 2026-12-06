event_inherited();
hasStinger = true;
subType = scrIRandomRange(0, UP_NUM_VISIBLE_UPGRADES - 1);
level = 1;
image_index = UP_IMAGES[subType] + global.mmUpgrades[subType];
event_user(0);
