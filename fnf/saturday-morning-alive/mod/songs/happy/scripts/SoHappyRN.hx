var opps:Array<Character> = strumLines.members[0].characters;
var players:Array<Character> = strumLines.members[1].characters;

var fadeThing:FunkinSprite = new FunkinSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);

var bounceAmt:Int = 1;
var bounce:Bool = false;

function create() {
	opps[1].visible = opps[2].visible = false;
}

function postCreate() {
	fadeThing.camera = camHUD;
	fadeThing.alpha = 1;
	insert(99, fadeThing);
}

function postUpdate(elapsed:Float) {
    if (camHUD.angle == 0 && camGame.angle == 0) return;

    camHUD.angle = CoolUtil.fpsLerp(camHUD.angle, 0, 0.05);
    camGame.angle = CoolUtil.fpsLerp(camGame.angle, 0, 0.05);
}

function beatHit(curBeat:Int) {
	if (bounce) {
		camHUD.angle += (curBeat % 2 == 0) ? bounceAmt : -bounceAmt;
		camGame.angle += (curBeat % 2 == 0) ? -bounceAmt : bounceAmt;
    }

	switch(curBeat) {
		case 104:
			for (i in 0...opps.length)
    			opps[i].visible = (i == 1);

    		iconP2.setIcon(opps[1].getIcon());
    		healthBar.createFilledBar(FlxColor.fromString(opps[1].xml.get("color")), FlxColor.fromString(players[0].xml.get("color")));
			healthBar.updateBar();
    	case 200:
    		for (i in [gf, stage.stageSprites["sprite_3"]])
    			FlxTween.tween(i, {alpha: 0.25}, stepThing(8), {ease: FlxEase.quintInOut});
    	case 232:
    		for (i in [gf, stage.stageSprites["sprite_3"]])
    			FlxTween.tween(i, {alpha: 1}, stepThing(8), {ease: FlxEase.quintInOut});
		case 344: 
			for (i in 0...opps.length)
    			opps[i].visible = (i == 2);
    		
    		iconP2.setIcon(opps[2].getIcon());
    		healthBar.createFilledBar(FlxColor.fromString(opps[2].xml.get("color")), FlxColor.fromString(players[0].xml.get("color")));
			healthBar.updateBar();
    	case 408:
    		FlxTween.tween(fadeThing, {alpha: 1}, stepThing(128), {ease: FlxEase.quintInOut});
	}
}
function fadeEvent(steps:Int) {
	FlxTween.tween(fadeThing, {alpha: 0}, stepThing(steps), {ease: FlxEase.quintInOut});
}

function bouncyTime() bounce = !bounce;

function stepThing(stepStuff:Int):Float {
	return (stepStuff * (Conductor.stepCrochet / 1000));
}