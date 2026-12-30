import hxcodec.flixel.FlxVideo;
import flixel.FlxCamera;
import flixel.FlxG;

var daVid:FlxVideo;
var daCam:FlxCamera;

function onCreate(){
    daVid = new FlxVideo();

    daVid.onEndReached.add(endVideo);
}


function onStepHit(){
    if(curStep == 2365){
        
        daVid.play(Paths.video('cutscene'));
    }
}

function endVideo(){
    daVid.stop();
    daVid.dispose();
    daVid = null;
}

function onPause(){
    if(daVid != null){
        daVid.pause();
    }
    
}

function onResume(){
    if(daVid != null){
        daVid.resume();
    }
}