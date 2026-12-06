var i = 0;
var p = -4;
vx = camera_get_view_x(view_get_camera(0));
vy = camera_get_view_y(view_get_camera(0));
draw_set_color(c_black);
draw_rectangle(vx, vy, vx + 384, vy + 216, false);
draw_set_color(c_white);

for (i = 0; i < o12__Game.numPlayers; i++)
{
    p = o12__Game.party[i];
    draw_text(vx + 8, vy + 8 + (i * 8), p.name);
    draw_text(vx + 8 + 48, vy + 8 + (i * 8), "(LV " + string(p.level) + ")");
}

draw_text(vx + 8, vy + 8 + 48, o12__Game.MONEY_SYMBOL + string(o12__Game.teeth));
draw_text(vx + 8, vy + 8 + 48 + 16, "STORY " + string(o12__Game.story));

if (o12__Game.story == 0)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "START");

if (o12__Game.story == 1)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "!BIG ALP");

if (o12__Game.story == 2)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "BRIDGE FIXED");

if (o12__Game.story == 3)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "ROCKY PASS");

if (o12__Game.story == 4)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "[UNUSED]");

if (o12__Game.story == 5)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "M. MIRROR");

if (o12__Game.story == 6)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "[UNUSED]");

if (o12__Game.story == 7)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "[UNUSED]");

if (o12__Game.story == 8)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "MISSION");

if (o12__Game.story == 9)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "!SHAPESHIFT");

if (o12__Game.story == 10)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "RUSTY KEY");

if (o12__Game.story == 11)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "M.MINE OPEN");

if (o12__Game.story == 12)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "DETONATOR");

if (o12__Game.story == 13)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "M. PASS OPEN");

if (o12__Game.story == 14)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "DEVIL HORN");

if (o12__Game.story == 15)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "!SCORIA WORM");

if (o12__Game.story == 16)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "!MESCALITA");

if (o12__Game.story == 17)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "MONOLITH");

if (o12__Game.story == 18)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "!PESTILENCE");

if (o12__Game.story == 19)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "!WAR");

if (o12__Game.story == 20)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "!FAMINE");

if (o12__Game.story == 21)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "LEO DEAD");

if (o12__Game.story == 22)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "!DEATH");

if (o12__Game.story == 23)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "HAMMER");

if (o12__Game.story == 24)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "OBELISKS");

if (o12__Game.story == 25)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8, "MALUS");

draw_text(vx + 8, vy + 8 + 48 + 16 + 8 + 16, "AREA " + string(o12__Game.area));

if (o12__Game.area == 1)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8 + 16 + 8, "PLEASANT");

if (o12__Game.area == 2)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8 + 16 + 8, "SANTONIO");

if (o12__Game.area == 3)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8 + 16 + 8, "HESTON");

if (o12__Game.area == 4)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8 + 16 + 8, "AUSTER");

if (o12__Game.area == 5)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8 + 16 + 8, "FORT JASON");

if (o12__Game.area == 6)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8 + 16 + 8, "RIO VALLE");

if (o12__Game.area == 7)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8 + 16 + 8, "EL PASAJE");

if (o12__Game.area == 8)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8 + 16 + 8, "LAWBUCK");

if (o12__Game.area == 9)
    draw_text(vx + 8, vy + 8 + 48 + 16 + 8 + 16 + 8, "AGARTHA");

draw_text(((vx + 128) - 8) + (selCol * 128), vy + 8 + (selRow * 8), "-");
i = 0;
draw_text(vx + 128, vy + 8 + (i * 8), "WARP NEXT TOWN");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "RAISE LEVELS");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "ADD 1000 $");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "ADD TOOLBOX");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "ADD LETTER");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "ADD M. MIRROR");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "ADD RUSTY KEY");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "ADD DETONATOR");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "ADD DEVIL HORN");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "ADD HORSESHOE");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "ADD HAMMER");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "ADD SCALE");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "UMBRA SKILLS 1");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "UMBRA SKILLS 2");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "LEE SKILLS");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "STORY +");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "PERKS +");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "OPEN TRAINS");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "GIVE HORSES");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "SAVE 1: BRIDGE");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "SAVE 2: FORT");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "SAVE 3: SERP");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "SAVE 4: LAWBUK");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "SAVE 5: HORSES");
i++;
draw_text(vx + 128, vy + 8 + (i * 8), "SAVE 6: FINAL");
i++;
i = 0;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD MEDKIT");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD ANTIDOTE");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD HOLYWATER");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD P.PEAR");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD LASSO");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD BEDROLLS");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD FEATHER");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD SALT");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD DOGTREAT A");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD DOGTREAT D");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD DOGTREAT E");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD k MINE");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD k FOCUS");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD a HELLFANG");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD c CALAMITY");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD d INFERNO");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD e TOOTHPIK");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD j EAGLE");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD f RESIST");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD f SHAMAN");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD f FOCUS");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD g DEMON");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD h ROYAL");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD i MOCASIN");
i++;
draw_text(vx + 128 + 128, vy + 8 + (i * 8), "ADD ABYSSIDIAN");
i++;
