function onCreatePost()
    

    makeLuaSprite('bg','bg/house', -500, -250)
    addLuaSprite('bg', false)
    setProperty('bg.alpha',1.0)
    scaleObject('bg', 1.3, 1.3)

    makeLuaSprite('bgspider','bg/spider', -500, -250)
    addLuaSprite('bgspider', false)
    setProperty('bgspider.alpha',1.0)
    scaleObject('bgspider', 1.3, 1.3)

    
    makeAnimatedLuaSprite('error','bg/error', -700, -300)
    addAnimationByPrefix('error','anim','idle' ,24,true)
    scaleObject('error', 4.5, 4.5);
    setProperty('error.alpha',0)
    addLuaSprite('error', false);

    makeLuaSprite('john_doe','bg/john_doe2', -1200, 50)
    addLuaSprite('john_doe', true)
    setProperty('john_doe.alpha',1.0)
    scaleObject('john_doe', 1.3, 1.3)
    setBlendMode("john_doe",'MULTIPLY')


    makeLuaSprite('BG', '', 0, 0);
    makeGraphic('BG',1330,720,'000000')
    addLuaSprite('BG', false);
    setLuaSpriteScrollFactor('BG',0,0)
    setProperty('BG.scale.x',5)
    setProperty('BG.scale.y',5)
    setProperty('BG.alpha',0)

    makeLuaSprite('overlay2', 'bg/overe', -150, -70)
    addLuaSprite('overlay2', true)
    setProperty('overlay2.alpha',0.5)
    setObjectCamera('overlay2', 'camGame');
    scaleObject('overlay2', 1.2, 1.2)
    setScrollFactor("overlay2", 0.1, 0.1)

    makeLuaSprite('overlay21', 'bg/overe', -150, -60)
    addLuaSprite('overlay21', true)
    setProperty('overlay21.alpha',0.5)
    setObjectCamera('overlay21', 'camGame');
    scaleObject('overlay21', 1.2, 1.2)
    setScrollFactor("overlay21", 0.1, 0.1)
    setProperty("overlay21.flipY", false)

    makeLuaSprite('BGWhitePreFix', '', 0, 0);
    makeGraphic('BGWhitePreFix',1330,720,'000000')
    addLuaSprite('BGWhitePreFix', true);
    setLuaSpriteScrollFactor('BGWhitePreFix',0,0)
    setProperty('BGWhitePreFix.scale.x',5)
    setProperty('BGWhitePreFix.scale.y',5)
    setProperty('BGWhitePreFix.alpha',0)

    makeAnimatedLuaSprite('error2','bg/error', -700, -300)
    addAnimationByPrefix('error2','anim','idle' ,24,true)
    scaleObject('error2', 4.5, 4.5);
    setProperty('error2.alpha',0)
    addLuaSprite('error2', true);


    addLuaScript("data/j0hn_d03/script/j2")
    addLuaScript("data/j0hn_d03/script/j_fir2") --40
    addLuaScript("data/j0hn_d03/script/yourface_bf") -- -180
    addLuaScript("data/j0hn_d03/script/final_bf")

    makeAnimatedLuaSprite('cutc1','bg/cut', -330, -60)
    addAnimationByPrefix('cutc1','c1','c1' ,24,false)
    setProperty('cutc1.alpha',0)
    scaleObject('cutc1', 0.6, 0.6)
    addLuaSprite('cutc1', true);

    makeAnimatedLuaSprite('cutc2','bg/cut', -280, -180)
    addAnimationByPrefix('cutc2','c2','c2' ,24,false)
    setProperty('cutc2.alpha',0)
    scaleObject('cutc2', 0.6, 0.6)
    addLuaSprite('cutc2', true);

    makeAnimatedLuaSprite('cutc3','bg/cut', -390, -180)
    addAnimationByPrefix('cutc3','c3','c3' ,24,false)
    setProperty('cutc3.alpha',0)
    scaleObject('cutc3', 0.6, 0.6)
    addLuaSprite('cutc3', true);

    makeAnimatedLuaSprite('crack','bg/crack', -1140, -180)
    addAnimationByPrefix('crack','idle','crack idle' ,24,false)
    setProperty('crack.alpha',0)
    scaleObject('crack', 1.0, 1.0)
    setBlendMode("crack",'SCREEN')
    addLuaSprite('crack', true);

    setProperty('dad.alpha',0)

    setObjectOrder('j2', 10)

    setProperty('j_fir2.y', 1400)
    setProperty('yourface_bf.y', 1180)
    setProperty('final_baf.y', 150)

    setProperty('j2.alpha', 0)
    setProperty('final_baf.alpha', 0)
    --setProperty('j_fir2.y', 400)
    --setProperty('yourface_bf.y', 180)

    setProperty("camHUD.alpha", 0)


    runHaxeCode([[
    game.initLuaShader('bloom');

    bloom = game.createRuntimeShader('bloom');
    
    game.getLuaObject('error').shader = bloom;

    bloom.setFloat('amount', 2.0);
    bloom.setFloat('dim', 1.0);
    ]])

    runHaxeCode([[

    game.initLuaShader('chromabber');

    leds = game.createRuntimeShader('chromabber');

    leds.setFloat('amount', 0.0);

]])



makeLuaSprite('warning', 'warining', 0, 0)
addLuaSprite('warning', true)
setProperty('warning.alpha',1)
setObjectCamera('warning', 'camother');
scaleObject('warning', 1.0, 1.0)

makeLuaSprite('BGWhitePreFix2', '', 0, 0);
makeGraphic('BGWhitePreFix2',1330,720,'fffffff')
addLuaSprite('BGWhitePreFix2', true);
setLuaSpriteScrollFactor('BGWhitePreFix2',0,0)
setProperty('BGWhitePreFix2.scale.x',5)
setProperty('BGWhitePreFix2.scale.y',5)
setObjectCamera('BGWhitePreFix2', 'camother');
setProperty('BGWhitePreFix2.alpha',0)
    setPropertyFromClass('openfl.Lib', 'application.window.borderless', true);
    setPropertyFromClass('openfl.Lib','application.window.x', 125) 
    setPropertyFromClass('openfl.Lib','application.window.y', 60) 
    addLuaScript("data/j0hn_d03/script/window char")
    setProperty('cameraSpeed', 100.1)
    setPropertyFromClass('flixel.FlxG', 'mouse.visible', false)
    --final_act('final')
end

function onDestroy()
    setPropertyFromClass('openfl.Lib', 'application.window.borderless', false);
    setPropertyFromClass('flixel.FlxG', 'mouse.visible', true)
    doTweenWindow("x",100,0.0001,"expoOut")
    doTweenWindow("y",50,0.0001,"expoOut")
    runHaxeCode([[
        
        FlxG.resizeGame(1280, 720);
    ]])
end


function bloomflash()
    runHaxeCode([[
                bloom.setFloat('dim', 0.5);
         FlxTween.num(0.5, 2.0, 0.4, {ease: FlxEase.circIn}, function(num) { bloom.setFloat('dim',num); }); ]])
end

local d = false;
function onEvent(eventName, value1, value2, strumTime)
   if eventName == 'Add Camera Zoom' and d then
    runHaxeCode([[
        leds.setFloat('amount', 1.0);
    FlxTween.num(1.0, 0.0, 0.3, {ease: FlxEase.sineInOut}, function(num) { leds.setFloat('amount',num); });]])
   end
end

local allowCountdown = false
local cutscene = true
local e = true
function onStartCountdown()      
    if cutscene then

        runTimer('start2', 0.01)
            return Function_Stop;
    end
end

function onTimerCompleted(name)
    if name == 'starts2' then

        runTimer('start3', 1)
    end
        if name == 'starts3' then
            e = true
        return Function_Continue;
    elseif name == 'ending' then
        cutscene = false
        allowCountdown = true
        e = false
        doTweenAlpha("warning", "warning", 0, 0.9, 'circOut')
        doTweenAlpha("BGWhitePreFix", "BGWhitePreFix", 0, 1, 'circOut')
        startCountdown()
        runHaxeCode([[
            Paths.clearUnusedMemory();
            ]])
     end
end

function onUpdatePost(elapsed)
if e and getPropertyFromClass('flixel.FlxG', 'keys.justPressed.E') then
    runTimer('ending', 1.0)
    setProperty('BGWhitePreFix2.alpha',1)
    doTweenAlpha("BGWhitePreFix", "BGWhitePreFix2", 0, 0.8, 'circOut')

    playSound('confirmMenu', 0.7)
end
end

local foucusJONN = true;
local oneother = false;
local PINGPONG = false;
local errror= true;
local fullscreen = true;
function onUpdate(elapsed)
    setProperty('cpuControlled', false)
    
    defaultZoom = getProperty('defaultCamZoom')
    if oneother then
    triggerEvent("Camera Follow Pos", -30, 150);
    end
    if fullscreen then
    setPropertyFromClass('openfl.Lib', 'application.window.fullscreen',false)
    end
    if PINGPONG then 

    end
    if errror and curBeat % 2 == 0 then
        runHaxeCode([[
    bloom.setFloat('amount', 4.0);
     FlxTween.num(4.0, 0.0, 0.4, {ease: FlxEase.circIn}, function(num) { bloom.setFloat('amount',num); }); ]])

     runHaxeCode([[
        bloom.setFloat('dim', 0.5);
 FlxTween.num(0.5, 2.0, 0.4, {ease: FlxEase.circIn}, function(num) { bloom.setFloat('dim',num); }); ]])
        doTweenY('error', 'error', -240, 0.4, 'circOut')
    end
    setProperty('timeBar.alpha', 0)
    setProperty('timeTxt.alpha', 0)
    setProperty('botplayTxt.visible', false)
    if not mustHitSection and foucusJONN then
        triggerEvent("Camera Follow Pos", 230, 250);
    elseif mustHitSection and foucusJONN then
        triggerEvent("Camera Follow Pos", 430, 250);
    end
end

function onTweenCompleted(tag)
    if tag == 'error' then
        setProperty('error.y', -300)
    end   
end

function onBeatHit()
    if curBeat % 4 == 0 then
        runHaxeCode([[
            Paths.clearUnusedMemory();
            ]])
    end
end

function final_act()


end

local drain = 0.00
function opponentNoteHit()
	health = getProperty('health')
	if getProperty('health') > 0.1 then
	setProperty('health', health- drain);
	end
end


function doTweenWindow(var,value,duration,ease)
    runHaxeCode([[FlxTween.tween(Lib.application.window, {]]..var..[[: ]]..value..[[}, ]]..duration..[[, {ease: FlxEase.]]..ease..[[});]])
end

function onStepHit()
	for i = 0,7 do
		if PINGPONG and curStep % 4 == 0 then
			noteTweenY('balls'..i, i, defaultOpponentStrumY0, stepCrochet*0.002, 'circOut')
		end
		if PINGPONG and curStep % 4 == 2 then
			noteTweenY('ballsthesecond'..i, i, defaultOpponentStrumY0 + 100, stepCrochet*0.002, 'sineIn')
		end
	end
    if curStep == 4 then
    setProperty('cameraSpeed', 1)
    end
    if curStep == 32 then
    setProperty('crack.alpha',1)
    objectPlayAnimation("crack", "idle",'false')
    setProperty('cutc1.alpha',1)
    objectPlayAnimation("cutc1", "c1",'false')
    end
    if curStep == 64 then
    objectPlayAnimation("crack", "idle",'false')
    setProperty('cutc1.alpha',0)
    setProperty('cutc2.alpha',1)
    objectPlayAnimation("cutc2", "c2",'false')
    end
    if curStep == 91 then
    removeLuaSprite('crack')
    setProperty('cutc2.alpha',0)
    setProperty('cutc3.alpha',1)
    objectPlayAnimation("cutc3", "c3",'false')
    end
    if curStep == 116 then
    setProperty('cutc3.alpha',0)
    setProperty('dad.alpha',1)
    setProperty('BGWhitePreFix.alpha',1)
    doTweenAlpha('BGWhitePreFix', 'BGWhitePreFix', 0, 0.5, 'linear')
    end
    if curStep == 128 then
    doTweenAlpha('camHUD', 'camHUD', 1, 0.5, 'linear')
    end
    if curStep == 380 then
        foucusJONN = false;
        oneother = true;
        doTweenAlpha("error", "error", 1, 0.5, 'linear')
        doTweenAlpha('dad', 'dad', 0, 0.5, 'linear')
        doTweenAlpha('bf', 'boyfriend', 0, 0.5, 'linear')
    end
    if curStep == 383 then
        drain = 0.05
        doTweenAlpha('j2a', 'j2', 1, 0.7, 'circOut')
        doTweenY('j2y', 'j2', 140, 0.7, 'circOut')
        removeLuaScript("data/a")
        PINGPONG = true;
    end
    if curStep == 640 then
        foucusJONN = true;
        oneother = false;
        errror= false;
        PINGPONG = false;
        setProperty("camHUD.y", 0)
        drain = 0.00
        setProperty("BG.alpha", 1)
        doTweenAlpha('BG', 'BG', 0, 0.7, 'circOut')
        doTweenY('j2y', 'j2', 1140, 0.7, 'circOut')
        doTweenAlpha("error", "error", 0, 0.001, 'linear')
        doTweenAlpha('dad', 'dad', 1, 0.0001, 'linear')
        doTweenAlpha('bf', 'boyfriend', 1, 0.00001, 'linear')

        for i = 0,7 do
            noteTweenY('balls'..i, i, defaultOpponentStrumY0, 0.002, 'circOut')
        end
        setProperty('cameraSpeed', 100.1)
    end
    if curStep == 644 then
        setProperty('cameraSpeed', 1)
    end
    if curStep == 767 then
        doTweenAlpha('BG', 'BG', 1, 0.5, 'circOut')
    end
    if curStep == 772 then
        doTweenAlpha('BG', 'BG', 0, 0.5, 'circOut')
    end
    if curStep == 880 then
        doTweenAlpha('BGWhitePreFix', 'BGWhitePreFix', 1, 0.9, 'circOut')
        doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.9, 'circOut')
        doTweenAlpha('healthBarBG', 'healthBarBG', 0, 0.9, 'circOut')
        doTweenAlpha('healthBar', 'healthBar', 0, 0.9, 'circOut')
        doTweenAlpha('iconP1', 'iconP1', 0, 0.9, 'circOut')
        doTweenAlpha('iconP2', 'iconP2', 0, 0.9, 'circOut')

        
    end
    if curStep == 896 then
    runHaxeCode([[
        game.camGame.setFilters([new ShaderFilter(leds)]);
        game.camHUD.setFilters([new ShaderFilter(leds)]);

        ]])  
        d = true;
        doTweenY('j_fir2', 'j_fir2', 400, 0.7, 'circOut')
        doTweenY('yourface_bf', 'yourface_bf', 180, 0.7, 'circOut')

    end
    if curStep == 1152 then
        doTweenAlpha('BGWhitePreFix', 'BGWhitePreFix', 0, 1, 'circOut')
        doTweenY('j_fir2', 'j_fir2', 1400, 0.0007, 'circOut')
        doTweenY('yourface_bf', 'yourface_bf', 1180, 0.00007, 'circOut')
        doTweenAlpha("error", "error", 0, 0.0001, 'linear')

            doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.0001, 'circOut')
            doTweenAlpha('healthBarBG', 'healthBarBG', 1, 0.0001, 'circOut')
            doTweenAlpha('healthBar', 'healthBar',1, 0.0001, 'circOut')
            doTweenAlpha('iconP1', 'iconP1', 1, 0.0001, 'circOut')
            doTweenAlpha('iconP2', 'iconP2', 1, 0.0001, 'circOut')

            doTweenAlpha('dad', 'dad', 1, 0.0001, 'circOut')
            doTweenAlpha('bf', 'boyfriend', 1, 0.0001, 'circOut')
            setProperty('cameraSpeed', 100.1)
end
if curStep == 1156 then
    setProperty('cameraSpeed', 1)
end
if curStep == 1398 then
    doTweenAlpha('BGWhitePreFix', 'BGWhitePreFix', 1, 0.9, 'circOut')
end
if curStep == 1408 then
    --addLuaScript("data/j0hn_d03/script/window resize")
    --addLuaScript("data/j0hn_d03/script/window char")
    drain = 0.05
    doTweenAlpha('final_baf', 'final_baf', 1, 0.9, 'circOut')
    doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.9, 'circOut')
    doTweenAlpha('healthBarBG', 'healthBarBG', 0, 0.9, 'circOut')
    doTweenAlpha('healthBar', 'healthBar', 0, 0.9, 'circOut')
    doTweenAlpha('iconP1', 'iconP1', 0, 0.9, 'circOut')
    doTweenAlpha('iconP2', 'iconP2', 0, 0.9, 'circOut')
end
if curStep == 1647 then
addLuaScript("data/j0hn_d03/script/window resize")
end
if curStep == 1648 then
    errror = false
    doTweenWindow("x",370,3,"expoOut")
    doTweenWindow("y",300,3,"expoOut")
    changeWallpaper('error', false)
    doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.9, 'circOut')
    doTweenAlpha('healthBarBG', 'healthBarBG', 1, 0.9, 'circOut')
    doTweenAlpha('healthBar', 'healthBar', 1, 0.9, 'circOut')
    doTweenAlpha('iconP1', 'iconP1', 1, 0.9, 'circOut')
    doTweenAlpha('iconP2', 'iconP2', 1, 0.9, 'circOut')
    doTweenAlpha("error", "error2", 1, 1, 'linear')
end
if curStep == 1920 then
    doTweenAlpha("error", "error2", 0, 1, 'linear')
end
if curStep == 1936 then
    triggerEvent('Play Animation', 'anim', 'final_baf')
    doTweenWindow("y",150,1,"expoOut")
end
if curStep == 1946 then
    doTweenAlpha('final_baf', 'final_baf', 0, 0.9, 'circOut')
    changeWallpaper('black', false)
    doTweenWindow("y",150,1,"expoOut")
    os.exit(0)
end
end
