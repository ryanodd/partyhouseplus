event_inherited();
activeState = STATE_ACTIVE;
t = 30;
tTimeout = 0;
sine = scrIRandomRange(0, 359);
ysin = 0;
sine2 = scrChoose(90, 270);
xsin = 0;
spdPulse = 1.25;

if (global.g24_deaths >= 3)
{
    spdPulse = 2;
    scoreValue *= 2;
    sprite_index = s24_eBugFrenzy;
}

image_speed = 0.25;
