var opps:Array<Character> = strumLines.members[0].characters;
var players:Array<Character> = strumLines.members[1].characters;

var fadeThing:FunkinSprite = new FunkinSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);

function postCreate() {
	for (i in 0...opps.length)
    	opps[i].visible = (i == 0);
    for (i in 0...players.length)
    	players[i].visible = (i == 0);
    gf.visible = false;    // bye bye gf :(

	fadeThing.camera = camHUD;
	fadeThing.alpha = 1;
	insert(99, fadeThing);
}

function onSongStart() {
	FlxTween.tween(fadeThing, {alpha: 0.25}, stepThing(128), {ease: FlxEase.cubeInOut});
}

function beatHit(curBeat:Int) {
	switch(curBeat) {
		case 164:	
			phaseTransition();
		case 388:
			for (i in [stage.stageSprites["sprite_4"]])
				FlxTween.tween(i, {alpha: 0.25}, stepThing(16), {ease: FlxEase.quintInOut});
		case 420:	//haha 420
			for (i in [stage.stageSprites["sprite_4"]])
				i.alpha = 1;
		case 612:
			for (i in [stage.stageSprites["sprite_4"]])
				i.alpha = 0.15;
		case 740:
			for (i in [opps[1], players[1], stage.stageSprites["sprite_4"]])
				i.alpha = 0;
		case 748:
			for (i in [opps[1], players[1], stage.stageSprites["sprite_4"]])
				i.alpha = 1;
		case 844:
			FlxTween.tween(fadeThing, {alpha: 1}, stepThing(128), {ease: FlxEase.cubeInOut});
	}
}

function phaseTransition() {
	FlxTween.tween(fadeThing, {alpha: 0}, stepThing(16), {ease: FlxEase.cubeInOut});
	stage.stageSprites["sprite_3"].alpha = 0;

	for (i in 0...opps.length)
    	opps[i].visible = (i == 1);
    for (i in 0...players.length)
    	players[i].visible = (i == 1);

	opps[1].x -= 135;
}

function stepThing(steps:Int):Float {
	return (steps * (Conductor.stepCrochet / 1000));
}