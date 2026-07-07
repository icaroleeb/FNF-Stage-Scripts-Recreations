function onCreate()
    makeLuaBackdrop("evilSpace", 'backgrounds/doki/bigmonika/Sky', 0, 0, 'xy')
    setScrollFactor("evilSpace", 0.1, 0.1)
    setProperty("evilSpace.velocity.x", -10)
    setProperty("evilSpace.y", getProperty("evilSpace.y") - 300)
    addLuaSprite("evilSpace")

    makeLuaBackdrop("clouds", 'backgrounds/doki/bigmonika/Clouds', 0, 0, 'xy')
    setScrollFactor("clouds", 0.1, 0.1)
    setProperty("clouds.velocity.x", -13)
    setProperty("clouds.y", getProperty("clouds.y") - 300)
    scaleObject("clouds", 0.7, 0.7, false)
    addLuaSprite("clouds")

    makeLuaBackdrop("fancyclouds", 'backgrounds/doki/bigmonika/mask', 0, 0, 'xy')
    setScrollFactor("fancyclouds", 0.1, 0.1)
    setProperty("fancyclouds.velocity.x", -13)
    setProperty("fancyclouds.y", getProperty("fancyclouds.y") - 300)
    scaleObject("fancyclouds", 0.7, 0.7, false)
    setProperty("fancyclouds.alpha", 1)
    addLuaSprite("fancyclouds")

    makeLuaSprite("evilClubBG", 'backgrounds/doki/bigmonika/BG', -220, -110)
    scaleObject("evilClubBG", 1.3, 1.3, false)
    addLuaSprite("evilClubBG")

    makeLuaSprite("clubroomdark", 'backgrounds/doki/bigmonika/shadow', -220, -110)
    scaleObject("clubroomdark", 1.3, 1.3, false)
    setProperty("clubroomdark.alpha", 1)
    addLuaSprite("clubroomdark", true)

    makeLuaSprite("windowlight", 'backgrounds/doki/bigmonika/windowlight', -220, -110)
    scaleObject("windowlight", 1.3, 1.3, false)
    setProperty("windowlight.alpha", 1)
    addLuaSprite("windowlight")

    makeAnimatedLuaSprite("evilClubBGScribbly", 'backgrounds/doki/bigmonika/BGsketch', -220, -110)
    addAnimationByPrefix("evilClubBGScribbly", "BGSketch", "BGSketch", 24, true)
    scaleObject("evilClubBGScribbly", 1.3, 1.3, false)
    setProperty("evilClubBGScribbly.visible", false)
    setProperty("evilClubBGScribbly.alpha", 0)
    addLuaSprite("evilClubBGScribbly")

    makeLuaSprite("evilPoem", 'backgrounds/doki/bigmonika/markovend', -220, -110)
    scaleObject("evilPoem", 1.3, 1.3, false)
    setProperty("evilPoem.visible", false)
    addLuaSprite("evilPoem")

    makeLuaSprite("bloodyBG", 'backgrounds/doki/bigmonika/bgBlood', -220, 0)
    addAnimationByPrefix('bloodyBG', 'bgBlood', 12, false);
    scaleObject("bloodyBG", 1.3, 1.3, false)
    setProperty("bloodyBG.alpha", 0.001)
    addLuaSprite("bloodyBG")

    makeLuaSprite("closetCloseUp", "backgrounds/doki/ClosetBG", -250, 0)
    scaleObject("closetCloseUp", 0.85, 0.85)
    setProperty("closetCloseUp.alpha", 0)
    addLuaSprite("closetCloseUp")

    makeAnimatedLuaSprite("funnyEyes", 'backgrounds/doki/EyeMidwayBG')
    addAnimationByPrefix("funnyEyes", "MidwayBG", "MidwayBG", 24, true)
    playAnim("funnyEyes", "MidwayBG", true)
    setProperty("funnyEyes.alpha", 0.0001)
    setObjectCamera("funnyEyes", "camHUD")
    setGraphicSize("funnyEyes", math.floor(screenWidth))
    screenCenter("funnyEyes", "xy")
    addLuaSprite("funnyEyes", true)
end

floatshit = 0

function onUpdatePost(elapsed)
    floatshit = floatshit + 0.007 / timeMultiplier()
    
    setProperty("fancyclouds.alpha", getProperty("fancyclouds.alpha") + math.sin(floatshit) / timeMultiplier() / 5)
    setProperty("clubroomdark.alpha", getProperty("clubroomdark.alpha") + math.sin(floatshit) / timeMultiplier() / 5)
    setProperty("windowlight.alpha", getProperty("windowlight.alpha") + math.sin(floatshit) / timeMultiplier() / 5)
end

baseFramerate = 60

function timeMultiplier()
    return (1 / baseFramerate) / getPropertyFromClass("flixel.FlxG", "elapsed")
end