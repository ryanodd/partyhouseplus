exit;
muteBGM();
wave++;
subwave = 0;
nextSubWave = true;
time = 0;

if (instance_exists(o17_BG))
{
    o17_BG.wave = wave;
    o17_BG.transition = true;
}

miscCount = 0;
dispWaveX = -128;
state = 0;
