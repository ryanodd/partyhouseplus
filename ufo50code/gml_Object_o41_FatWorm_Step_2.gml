event_inherited();

if (!verify(o41_Game))
    exit;

if (talking && !isAsleep)
{
    talkTimer++;
    image_index = (floor(talkTimer / 16) % 2) + 1;
}
else if (talking && isAsleep)
{
    image_index = 0;
    image_speed = 0;
}
else if (talkTimer > 0 && !isAsleep)
{
    passiveText = scrStringExt("cut_fatworm_p", "*", DIALOGUE_LENGTH, 0);
    isAsleep = true;
}
