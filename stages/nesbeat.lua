imagePath = "backgrounds/mario/madness/beatus/"

function onCreate()
    makeLuaSprite("bg", imagePath .. "bars")
    scaleObject("bg", 3, 3, false)
    screenCenter("bg")
    setScrollFactor("bg", 0, 0)
    addLuaSprite("bg")

    makeLuaSprite("duckbg", nil, screenWidth, screenHeight)
    setGraphicSize("duckbg", math.floor(getProperty("duckbg.width") * 10), 0, false)
    setProperty("duckbg.alpha", 0)
    setProperty("duckbg.color", getColorFromHex("5595DA"))
    addLuaSprite("duckbg")

    makeLuaSprite("ducktree", imagePath .. "tree", -600, -100)
    setScrollFactor("ducktree", 0.6, 0.6)
    scaleObject("ducktree", 6.5, 6.5)
    updateHitbox("ducktree")
    setProperty("ducktree.antialiasing", false)
    setProperty("ducktree.visible", false)
    addLuaSprite("ducktree")

    makeLuaSprite("duckleafs", imagePath .. "arbust", 1600, 400)
    setScrollFactor("duckleafs", 0.8, 0.8)
    scaleObject("duckleafs", 6.5, 6.5)
    updateHitbox("duckleafs")
    setProperty("duckleafs.antialiasing", false)
    setProperty("duckleafs.visible", false)
    addLuaSprite("duckleafs")

    makeLuaSprite("duckfloor", imagePath .. "grass", 0, 550)
    setScrollFactor("duckfloor", 1, 1)
    scaleObject("duckfloor", 6.5, 6.5)
    updateHitbox("duckfloor")
    screenCenter("duckfloor", "x")
    setProperty("duckfloor.alpha", 0)
    addLuaSprite("duckfloor")

    makeLuaSprite("bowbg", imagePath .. "castle", -700, -200)
    setScrollFactor("bowbg", 0.4, 0.4)
    scaleObject("bowbg", 5, 5)
    updateHitbox("bowbg")
    setProperty("bowbg.antialiasing", false)
    setProperty("bowbg.visible", false)
    addLuaSprite("bowbg")

    makeLuaSprite("bowbg2", imagePath .. "castle2", -700, -200)
    setScrollFactor("bowbg2", 0.4, 0.4)
    scaleObject("bowbg2", 5, 5)
    updateHitbox("bowbg2")
    setProperty("bowbg2.antialiasing", false)
    setProperty("bowbg2.visible", false)
    addLuaSprite("bowbg2")

    makeLuaSprite("bowplat", imagePath .. "platnes", 800, 300)
    setScrollFactor("bowplat", 0.5, 0.5)
    scaleObject("bowplat", 5, 5)
    updateHitbox("bowplat")
    setProperty("bowplat.visible", false)
    setProperty("bowplat.antialiasing", false)
    addLuaSprite("bowplat")

    makeAnimatedLuaSprite("bowlava", imagePath .. "neslava", -300, 900)
    setScrollFactor("bowlava", 0.85, 0.85)
    scaleObject("bowlava", 5, 5)
    updateHitbox("bowlava")
    addAnimationByPrefix("bowlava", "idle", "lava hot ow ow its too hot aaa", 5, true)
    playAnim("bowlava", "idle", true)
    setProperty("bowlava.visible", false)
    setProperty("bowlava.antialiasing", false)
    addLuaSprite("bowlava")

    makeLuaSprite("blackinfrontobowser", "", screenWidth, screenHeight)
    setGraphicSize("blackinfrontobowser", screenWidth * 10, screenHeight * 10)
    setProperty("blackinfrontobowser.alpha", 1)
    setSpriteColor("blackinfrontobowser", "000000")
    addLuaSprite("blackinfrontobowser")

    makeAnimatedLuaSprite("cutbg", imagePath .. "staticbg", 800, 300)
    scaleObject("cutbg", 2.61, 2.61)
    updateHitbox("cutbg")
    addAnimationByPrefix("cutbg", "duck", "staticbg duck", 15, true)
    addAnimationByPrefix("cutbg", "bowser", "staticbg castle", 15, true)
    setProperty("cutbg.visible", false)
    screenCenter("cutbg", "xy")
    addLuaSprite("cutbg")

    makeAnimatedLuaSprite("cutskyline", imagePath .. "staticbg", 800, 300)
    scaleObject("cutskyline", 2.61, 2.61)
    updateHitbox("cutskyline")
    addAnimationByPrefix("cutskyline", "duck", "staticbg duck", 15, true)
    addAnimationByPrefix("cutskyline", "bowser", "staticbg castle", 15, true)
    setProperty("cutskyline.visible", false)
    screenCenter("cutskyline", "xy")
    addLuaSprite("cutskyline")

    makeAnimatedLuaSprite("cutstatic", imagePath .. "static", 800, 300)
    scaleObject("cutstatic", 1.3, 1.3)
    updateHitbox("cutstatic")
    -- The original line 'cutstatic.animation.addByPrefix('idle', "static idle", 15);' is missing.
    -- Assuming 'static idle' is an animation prefix, adding it here.
    addAnimationByPrefix("cutstatic", "idle", "static idle", 15, false)
    setProperty("cutstatic.visible", false)
    screenCenter("cutstatic", "xy")
    addLuaSprite("cutstatic")

    makeLuaSprite("screencolor", "", screenWidth, screenHeight)
    setGraphicSize("screencolor", math.floor("screencolor.width" * 10), 0, false)
    setProperty("screencolor.alpha", 0)
    setSpriteColor("screencolor", "FF0000")
    setScrollFactor("screencolor", 0, 0)
    addLuaSprite("screencolor")

    makeLuaSprite("blackBarThingie", "", screenWidth, screenHeight)
    setGraphicSize("blackBarThingie", math.floor(getProperty("blackBarThingie.width") * 10))
    setProperty("blackBarThingie.alpha", 0)
    setSpriteColor("blackBarThingie", "000000")
    setScrollFactor("blackBarThingie", 0, 0)
    addLuaSprite("blackBarThingie")

    makeLuaText("beatText", "", -230, 150)
    setTextSize("beatText", 24)
    --setFormat("beatText", Paths.font("mariones.ttf"), 130, "FFFFFF", "center")
    setScrollFactor("beatText", 0, 0)
    scaleObject("beatText", 1, 1.5)
    updateHitbox("beatText")
    screenCenter("beatText", "xy")
    addLuaText("beatText")

    makeAnimatedLuaSprite("ycbuLightningL", imagePath .. "ycbu_lightning", 0, 0)
    addAnimationByPrefix("ycbuLightningL", "idle", "lightning", 15, true)
    playAnim("ycbuLightningL", "idle", true)
    screenCenter("ycbuLightningL", "xy")
    setProperty("ycbuLightningL", "x", getProperty("ycbuLightningL", "x") - 440)
    setProperty("ycbuLightningL.visible", false)
    addLuaSprite("ycbuLightningL")

    makeAnimatedLuaSprite("ycbuLightningR", imagePath .. "ycbu_lightning", 0, 0)
    addAnimationByPrefix("ycbuLightningR", "idle", "lightning", 15, true)
    setProperty("ycbuLightningR", "flipY", true) -- Assuming flipY exists as a property
    playAnim("ycbuLightningR", "idle", true)
    screenCenter("ycbuLightningR", "xy")
    setProperty("ycbuLightningR", "x", getProperty("ycbuLightningR", "x") + 455)
    setProperty("ycbuLightningR.visible", false)
    addLuaSprite("ycbuLightningR")

    makeAnimatedLuaSprite("ycbuHeadL", imagePath .. "YouCannotBeatUS_Fellas_Assets", 0, 0)
    addAnimationByPrefix("ycbuHeadL", "LOL", "Rotat e", 24, true)
    addAnimationByPrefix("ycbuHeadL", "gyromite", "Bird Up", 24, false)
    addAnimationByPrefix("ycbuHeadL", "lakitu", "Lakitu", 24, false)
    playAnim("ycbuHeadL", "LOL", true)
    updateHitbox("ycbuHeadL")
    scaleObject("ycbuHeadL", 0.6, 0.6)
    screenCenter("ycbuHeadL", "x")
    setProperty("ycbuHeadL", "x", getProperty("ycbuHeadL", "x") - 450)
    setProperty("ycbuHeadL", "flipX", true)
    setProperty("ycbuHeadL", "velocity.y", 600)
    setProperty("ycbuHeadL.visible", false)
    addLuaSprite("ycbuHeadL")

    makeLuaBackdrop("ycbuHeadR", imagePath .. "YouCannotBeatUS_Fellas_Assets", 0, 0, "Y")
    addAnimationByPrefix("ycbuHeadR", "LOL", "Rotat e", 24, true)
    addAnimationByPrefix("ycbuHeadR", "gyromite", "Bird Up", 24, false)
    addAnimationByPrefix("ycbuHeadR", "lakitu", "Lakitu", 24, false)
    playAnim("ycbuHeadR", "LOL", true)
    updateHitbox("ycbuHeadR")
    scaleObject("ycbuHeadR", 0.6, 0.6, false)
    screenCenter("ycbuHeadR", "x")
    setProperty("ycbuHeadR", "x", getProperty("ycbuHeadR", "x") + 445)
    setProperty("ycbuHeadR", "velocity.y", -600)
    setProperty("ycbuHeadR.visible", false)
    addLuaSprite("ycbuHeadR")

    makeLuaSprite("ycbuCrosshair", imagePath .. "duckCrosshair")
    scaleObject("ycbuCrosshair", 28, 28)
    screenCenter("ycbuCrosshair", "xy")
    setProperty("ycbuCrosshair.visible", false)
    addLuaSprite("ycbuCrosshair")

    local estaticaImage

    if lowQuality then
        estaticaImage = imagePath .. 'static'
    else
        estaticaImage = imagePath .. 'Mario_static'
    end

    makeAnimatedLuaSprite("estatica", estaticaImage)

    if not lowQuality then
        setGraphicSize("estatica", math.floor(getProperty("estatica.width") * 10))
    end

    addAnimationByPrefix("estatica", "idle", "static play", 15, false)
    playAnim("estatica", "idle")
    setProperty("estatica.antialiasing", false)
    setProperty("estatica.alpha", 0.05)
    screenCenter("estatica", "xy")
    addLuaSprite("estatica")

    makeLuaSprite("ycbuWhite", nil, screenWidth, screenHeight)
    setGraphicSize("ycbuWhite", math.floor(getProperty("ycbuWhite.width") * 10), 0, false)
    setProperty("ycbuWhite.alpha", 0)
    setProperty("ycbuWhite.color", getColorFromHex("FFFFFF"))

    makeLuaText("otherBeatText", "", -230, 150)
    setTextSize("otherBeatText", 24)
    --setFormat("otherBeatText", Paths.font("mariones.ttf"), 130, "000000", "center")
    setScrollFactor("otherBeatText", 0, 0)
    scaleObject("otherBeatText", 1, 1.5)
    updateHitbox("otherBeatText")
    screenCenter("otherBeatText", "xy")

    makeAnimatedLuaSprite("ycbuGyromite", imagePath .. "YouCannotBeatUS_Fellas_Assets", 800, 1000)
    setScrollFactor("ycbuGyromite", 1.1, 1.1)
    addAnimationByPrefix("ycbuGyromite", "idle", "Bird Up", 24, false)
    playAnim("ycbuGyromite", "idle", true)

    makeAnimatedLuaSprite("ycbuLakitu", imagePath .. "YouCannotBeatUS_Fellas_Assets", 0, 1000)
    setScrollFactor("ycbuLakitu", 1.1, 1.1)
    addAnimationByPrefix("ycbuLakitu", "idle", "Lakitu", 24, false)
    playAnim("ycbuLakitu", "idle", true)

    setProperty("ycbuGyromite.visible", false)
    setProperty("ycbuLakitu.visible", false)
    addLuaSprite("ycbuGyromite")
    addLuaSprite("ycbuLakitu")

    makeAnimatedLuaSprite("clownCar", imagePath .. "Clown_Car", 0, 0)
    scaleObject("clownCar", 55, 55)
    addAnimationByPrefix("clownCar", "idle", "clown car anim", 24, true) -- Assuming 24 fps and looping, based on common animation practice.
    setProperty("clownCar.antialiasing", false)
    setProperty("clownCar.visible", false)
    addLuaSprite("clownCar")
end

vcrShader = {"VCRMario85", "VCRBorder"}

function onCreatePost()
    for i = 1, #vcrShader do
        initLuaShader(vcrShader[i])

        setCameraShader("camGame", vcrShader[i])
        setCameraShader("camHUD", vcrShader[i])
    end
end

function onUpdatePost(elapsed)
    local defaultCameras = {"camGame", "camHUD"}
    
    for i = 1, #defaultCameras do
        setShaderFloat(defaultCameras[i], "time", getShaderFloat(defaultCameras[i], "time", vcrShader[1]) + elapsed, vcrShader[1])
    end
end