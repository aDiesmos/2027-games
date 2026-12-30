import funkin.options.OptionsMenu;
import funkin.editors.EditorPicker;
import openfl.Assets;
import lime.system.System;

static var introPlayed:Bool = false;

var curSelected:Int = 0;
var canMove:Bool;

var inIntro:Bool = true;
var introStep:Int = 0;

var introTimer:FlxTimer;
var introCam:FlxCamera = new FlxCamera();

var introTxt:FunkinText = new FunkinText(0, 0, FlxG.width, "SNS\nBut\nEVIL", 100);

var introSprites:Array<String> = ["saturday", "morning", "alive"];
var introSpriteGrp:FlxTypedGroup = new FlxTypedGroup();

var introTimeline:Array<Void -> Void> = [
	() -> { //0
		introTimer = null;
		introStep ++;
		FlxTween.tween(introTxt, {alpha: 1}, 1, {ease: FlxEase.cubeInOut});
		introTimer = new FlxTimer().start(2.2, () -> {introTimeline[introStep]();});
	},
	() -> { //1
		introTimer = null;
		introStep ++;
		introTxt.alpha = 0;
		introTimer = new FlxTimer().start(0.8, () -> {introTimeline[introStep]();});
	},
	() -> { //2
		introTimer = null;
		introStep ++;
		introSpriteGrp.members[0].alpha = 1;
		introTimer = new FlxTimer().start(2.0, () -> {introTimeline[introStep]();});
	},
	() -> { //3
		introTimer = null;
		introStep ++;
		introSpriteGrp.members[1].alpha = 1;
		introTimer = new FlxTimer().start(0.8, () -> {introTimeline[introStep]();});
	},
	() -> { //4
		introTimer = null;
		introStep ++;
		introSpriteGrp.members[2].alpha = 1;
		introTimer = new FlxTimer().start(2.0, () -> {introTimeline[introStep]();});
	},
	() -> { //5
		introTimer = null;
		introStep ++;
		introSpriteGrp.members[0].alpha = 0;
		introTimer = new FlxTimer().start(0.8, () -> {introTimeline[introStep]();});
	},
	() -> { //6
		introTimer = null;
		introStep ++;
		introSpriteGrp.members[1].alpha = 0;
		introTimer = new FlxTimer().start(2.0, () -> {introTimeline[introStep]();});
	},
	() -> { //7
		introTimer = null;
		introStep ++;
		introSpriteGrp.members[2].alpha = 0;
		introTimer = new FlxTimer().start(0.8, () -> {introTimeline[introStep]();});
	},
	() -> { //8
		introTimer = null;
		introStep = -1;

		inIntro = false;

		FlxG.cameras.remove(introCam);
		FlxG.camera.flash(FlxColor.WHITE, 0.8);
		FlxTween.tween(FlxG.camera, {zoom: 1}, 0.8, {ease: FlxEase.cubeInOut});
		introTimer = new FlxTimer().start(0.1, () -> {
			canMove = true;
			introTimer = null;
		});
	},
];

var options:Array<String> = ["storymode", "freeplay", "credits", "seetings"];

var weekData:Array<Dynamic> = [
    {"name": "Saturday Morning Alive", "songs": [{"name": "Unhappy"}, {"name": "happy"}, {"name": "really-happy"}]}
];

var bg:FunkinSprite = new FunkinSprite().loadGraphic(Paths.image("menus/main/bgmenu"));

var arm:FunkinSprite = new FunkinSprite(256 - 40, 525).loadGraphic(Paths.image("menus/main/armmickey"));
var armLerp:Int;
var mickey:FunkinSprite = new FunkinSprite(225 - 35, 286).loadGraphic(Paths.image("menus/main/mickeyhello"));

var optionGrp:FlxTypedGroup<FunkinSprite> = new FlxTypedGroup();

function create() {
	if (!introPlayed) {
		introPlayed = true;
		introThing();
	}
	else {
		inIntro = false;
		canMove = true;
	}


	if (!Assets.exists(Paths.image("DONOTDELETE"))) {
		System.exit(0);
	}
		

	FlxG.sound.playMusic(Paths.music("freakyMenu"), 1.0, true);

	bg.scale.set(2, 2);
	bg.screenCenter();
	add(bg);

	arm.scale.set(1.6, 1.6);
	add(arm);

	mickey.scale.set(1.6, 1.6);
	add(mickey);

	add(optionGrp);

	for (i in 0...options.length) {
		var option = new FunkinSprite();
		option.loadGraphic(Paths.image("menus/main/" + options[i]));
		option.scale.set(1.75, 1.75);
		option.x = 850;
		option.y = (50 + (i * 190));
		option.ID = i;
		optionGrp.add(option);
	}

	changeSelection(0);
}

function introThing() {
	canMove = false;

	FlxG.camera.zoom = 1.5;
	FlxG.cameras.add(introCam, false);

	introTxt.font = Paths.font("Arial.ttf");
	introTxt.cameras = [introCam];
	introTxt.alignment = "center";
	introTxt.screenCenter();
	introTxt.alpha = 0;
	add(introTxt);

	add(introSpriteGrp);

	for (i in 0...introSprites.length) {
		var introSpr = new FunkinSprite();
		introSpr.loadGraphic(Paths.image("menus/main/intro/" + introSprites[i]));
		introSpr.screenCenter(FlxAxes.X);
		introSpr.y = 40 + (i * 200);
		introSpr.cameras = [introCam];
		introSpr.alpha = 0;
		introSpriteGrp.add(introSpr);
	}

	introTimeline[0]();
}

function update(elapsed:Float) {

	if (inIntro) {
		if (FlxG.keys.justPressed.SPACE || FlxG.keys.justPressed.ENTER)
			skipIntro();
	}


	if (!canMove) return;

	if (FlxG.keys.justPressed.UP || FlxG.keys.justPressed.DOWN) {
		var move:Int = FlxG.keys.justPressed.UP ? -1 : 1;
		changeSelection(FlxMath.wrap(curSelected + move, 0, options.length - 1));
	}

	optionGrp.forEach(function(opt:FunkinSprite) {
		opt.scale.x = opt.scale.y = CoolUtil.fpsLerp(opt.scale.x, opt.ID == curSelected ? 2 : 1.75, 0.5);
	});

	if (FlxG.keys.justPressed.ENTER) {
		makeSelection();
	}

	if (arm.angle == armLerp) return;

	arm.angle = CoolUtil.fpsLerp(arm.angle, armLerp, 0.35);
}

function skipIntro() {
	if (!inIntro) return;

	if (introTimer != null) {
		introTimer.cancel();
		introTimer = null;
	}

	introStep = 8;
	introTimeline[8]();
}

function changeSelection(change:Int) {
	if (change != curSelected) CoolUtil.playMenuSFX(0);
	curSelected = change;

	armLerp = switch(curSelected) {
		case 0: -50;
		case 1: -35;
		case 2: -15;
		case 3: 10;
	}
}

function makeSelection() {
	canMove = false;

	CoolUtil.playMenuSFX(1);
	FlxG.camera.stopFlash();
	FlxG.camera.flash(FlxColor.WHITE, 2, function() {
		switch(curSelected) {
			case 0:
				PlayState.loadWeek(weekData[0], "hard");
				FlxG.switchState(new PlayState());
			case 1:
				FlxG.switchState(new ModState("SewerSlideFreeplay"));
			case 2:
				FlxG.switchState(new ModState("SewerSlideCred"));
			case 3:
				FlxG.switchState(new OptionsMenu());
		}
	});
}