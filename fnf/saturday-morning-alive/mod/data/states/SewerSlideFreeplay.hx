var curSelected:Int = 0;
var entered:Bool = false;

var songs:Array<String> = CoolUtil.coolTextFile(Paths.txt("config/freeplaySonglist"));

var bg:FunkinSprite = new FunkinSprite(-20).loadGraphic(Paths.image("menus/freeplay/bg"));
var mouseGuy:FunkinSprite = new FunkinSprite(-32, 75);

var bgtwo:FunkinSprite = new FunkinSprite(615, -20).loadGraphic(Paths.image("menus/freeplay/bgtwo"));
var line:FunkinSprite = new FunkinSprite(615, -20).loadGraphic(Paths.image("menus/freeplay/linething"));

var selectorThing:FunkinSprite = new FunkinSprite(900, 20).loadGraphic(Paths.image("menus//freeplay/selector"));
var port:FunkinSprite = new FunkinSprite(0, 0).loadGraphic(Paths.image("menus//freeplay/port/thumbnail_" + songs[curSelected]));

var name:FunkinSprite = new FunkinSprite(760, 375);

var head:FunkinSprite = new FunkinSprite(1100, 575);

function create() {
	FlxG.sound.playMusic(Paths.music("menuFreeplay"), 1.0, true);
	add(bg);


	mouseGuy.frames = Paths.getFrames("menus/freeplay/bannermouse_in_freeplay");
	mouseGuy.animation.addByPrefix("idle", "banner-rat-idle");
	mouseGuy.animation.addByPrefix("play", "banner-rat-play", 24, false);
	mouseGuy.animation.play("idle");
	add(mouseGuy);


	add(bgtwo);
	add(line);


	selectorThing.scale.set(0.95, 0.95);
	add(selectorThing);


	port.x = selectorThing.getMidpoint().x - 126;
	port.y = selectorThing.getMidpoint().y - 150;
	port.scale.set(1.1, 1.1);
	add(port);


	name.frames = Paths.getFrames("menus/freeplay/names");
	name.animation.addByPrefix("Unhappy", "evil_unhappy");
	name.animation.addByPrefix("happy", "evil_happy");
	name.animation.addByPrefix("really-happy", "evil_really_happy");
	name.animation.addByPrefix("smile", "evil_smile");
	name.animation.addByPrefix("whispers", "evil_whispers");
	name.animation.play(songs[curSelected]);
	name.scale.set(0.9, 0.9);
	add(name);

	head.frames = Paths.getFrames("menus/freeplay/bannermouse_headbump");
	head.animation.addByPrefix("idle", "bannermouse_headbump");
	head.animation.play("idle");
	add(head);
}

function update() {
	if (entered) return;


	if (FlxG.keys.justPressed.LEFT || FlxG.keys.justPressed.RIGHT)
		changeSelection(FlxG.keys.justPressed.LEFT ? -1 : 1, 0);


	if (FlxG.keys.justPressed.ENTER) {
		entered = true;
		FlxG.sound.play(Paths.sound("freeplaySelect"));
		mouseGuy.y -= 23;
		mouseGuy.animation.play("play", true);
		new FlxTimer().start(2.35, animFinish);
	}


	if (controls.BACK)
		FlxG.switchState(new MainMenuState());

}

function animFinish() {
	// impact frame lmao
	bg.makeGraphic(904, 794, FlxColor.WHITE);


	for (i in [mouseGuy, bgtwo, line, selectorThing, port, name, head])
		i.color = FlxColor.BLACK;

	
	FlxG.camera.flash(FlxColor.WHITE, 2);
	FlxG.camera.fade(FlxColor.BLACK, 2.35, false, function() {
		PlayState.loadSong(songs[curSelected], "hard");
		FlxG.switchState(new PlayState());
	});
}

function changeSelection(change:Int, option:Int) {
	CoolUtil.playMenuSFX(0);

		curSelected += change;

		if (curSelected < 0)
			curSelected = songs.length - 1;
		else if (curSelected > songs.length - 1)
			curSelected = 0;

		name.animation.play(songs[curSelected], true);
		port.loadGraphic(Paths.image("menus/freeplay/port/thumbnail_" + songs[curSelected]));

}