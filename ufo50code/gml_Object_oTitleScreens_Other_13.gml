if (global.paused)
    exit;

scrGameInit();
global.timeStampGame = scrCurrentTime();
global.timeStampSpeedRun = scrCurrentTime();
global.playbackOver = false;
muteBGM();
room_goto(global.mGameRoom[global.currGame]);
