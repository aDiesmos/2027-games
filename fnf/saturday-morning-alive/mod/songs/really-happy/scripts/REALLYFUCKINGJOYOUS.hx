var pluh:FlxSprite = new FlxSprite();

var fadeThing:FunkinSprite = new FunkinSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);

function create() {
	stage.stageSprites["sprite_3"].alpha = 0;
	gf.alpha = 0;

	pluh.frames = Paths.getFrames("pluh");
	pluh.animation.addByPrefix("idle", "ezgif-frame-001");
	pluh.animation.addByPrefix("pluh", "ezgif", 24, false);
	pluh.animation.play("idle");
	pluh.scale.set(0.67, 0.67);
	pluh.screenCenter();
	pluh.alpha = 0;
	pluh.camera = camHUD;
	insert(0, pluh);

	fadeThing.camera = camHUD;
	insert(0, fadeThing);
}

function onSongStart() {
	FlxTween.	tween(fadeThing, {alpha: 0}, stepThing(16), {ease: FlxEase.quintInOut});
}

function stepHit(curStep:Int) {
	switch(curStep) {
		case 128:
			for (i in [gf, stage.stageSprites["sprite_3"]])
				i.alpha = 1;


		case 760:
			FlxTween.tween(pluh, {alpha: 1}, 0.25, {ease: FlxEase.quintInOut});
			pluh.animation.play("pluh", true);
		case 768:
			pluh.alpha = 0;
			pluh.animation.play("idle", true);
		case 900:
			for (i in [gf, stage.stageSprites["sprite_3"]])
				i.alpha = 0.5;
		case 1016:
			FlxTween.tween(pluh, {alpha: 1}, 0.25, {ease: FlxEase.quintInOut});
			pluh.animation.play("pluh", true);
		case 1024:
			pluh.alpha = 0;
			pluh.animation.play("idle", true);

			for (i in [gf, stage.stageSprites["sprite_3"]])
				i.alpha = 1;
		case 1288:
			for (i in [gf, stage.stageSprites["sprite_3"]])
				i.alpha = 0.25;
		case 1344:
			for (i in [gf, stage.stageSprites["sprite_3"]])
				FlxTween.tween(i, {alpha: 0}, stepThing(16), {ease: FlxEase.cubeInOut});
		case 1408:
			for (i in [gf, stage.stageSprites["sprite_3"]])
				i.alpha = 1;
		case 1648:
			FlxTween.	tween(fadeThing, {alpha: 1}, stepThing(16), {ease: FlxEase.quintInOut});
		case 1672:
			fadeThing.alpha = 0;
		case 1792:
			for (i in [gf, stage.stageSprites["sprite_3"]])
				FlxTween.tween(i, {alpha: 0}, stepThing(8), {ease: FlxEase.cubeInOut});
		case 1912:
			FlxTween.tween(pluh, {alpha: 1}, 0.25, {ease: FlxEase.quintInOut});
			pluh.animation.play("pluh", true);
		case 1920:
			pluh.alpha = 0;
			pluh.animation.play("idle", true);

			for (i in [gf, stage.stageSprites["sprite_3"]])
				i.alpha = 1;
		case 2044:
			fadeThing.alpha = 1;
		case 2048:
			fadeThing.alpha = 0;
		case 2192:
			for (i in [camGame, camHUD])
				FlxTween.	tween(i, {alpha: 0}, stepThing(32), {ease: FlxEase.quintInOut});
	}
}

function stepThing(steps:Int):Float {
	return (steps * (Conductor.stepCrochet / 1000));
}