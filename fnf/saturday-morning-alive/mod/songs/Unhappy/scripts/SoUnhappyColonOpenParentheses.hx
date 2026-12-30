// Shortcuts to the characters so I don't have to type allat out XD
var opps:Array<Character> = strumLines.members[0].characters;
var players:Array<Character> = strumLines.members[1].characters;

var fadeThing:FunkinSprite = new FunkinSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);

function postCreate() {
	fadeThing.camera = camHUD;
	fadeThing.alpha = 1;
	insert(99, fadeThing);
}

function onSongStart() {
	FlxTween.tween(fadeThing, {alpha: 0.25}, stepThing(16), {ease: FlxEase.cubeInOut});
}

function beatHit(curBeat:Int) {
	switch(curBeat) {
		case 136:
			FlxTween.tween(fadeThing, {alpha: 0}, stepThing(8), {ease: FlxEase.cubeInOut});
		case 232:
			for (i in [gf, stage.stageSprites["sprite_3"]])
				FlxTween.tween(i, {alpha: 0.25}, stepThing(16), {ease: FlxEase.cubeInOut});
		case 264:
			for (i in [gf, stage.stageSprites["sprite_3"]])
				FlxTween.tween(i, {alpha: 1}, stepThing(16), {ease: FlxEase.cubeInOut});
		case 312:
			for (i in [gf, stage.stageSprites["sprite_3"]])
				FlxTween.tween(i, {alpha: 0}, stepThing(32), {ease: FlxEase.cubeInOut});
		case 332:
			FlxTween.tween(fadeThing, {alpha: 0.25}, stepThing(16), {ease: FlxEase.cubeInOut});

			for (i in [gf, stage.stageSprites["sprite_3"]])
				FlxTween.tween(i, {alpha: 1}, stepThing(16), {ease: FlxEase.cubeInOut});
		case 364:
			FlxTween.tween(fadeThing, {alpha: 0}, stepThing(8), {ease: FlxEase.quintInOut});
		case 396:
			FlxTween.tween(fadeThing, {alpha: 1}, stepThing(32), {ease: FlxEase.quintInOut});
	}
}

function stepThing(steps:Int):Float {
	return (steps * (Conductor.stepCrochet / 1000));
}