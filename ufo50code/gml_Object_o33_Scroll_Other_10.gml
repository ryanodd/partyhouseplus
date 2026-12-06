if (!instance_exists(o33_Game))
    exit;

do
    v1 = scrIRandomRange(0, o33_Game.NUM_UPGRADES - 1);
until (o33_Game.lvlUpgradeOn[v1]);

do
    v2 = scrIRandomRange(0, o33_Game.NUM_UPGRADES - 1);
until (o33_Game.lvlUpgradeOn[v2] && v2 != v1);

do
    v3 = scrIRandomRange(0, o33_Game.NUM_UPGRADES - 1);
until (o33_Game.lvlUpgradeOn[v3] && v3 != v1 && v3 != v2);
