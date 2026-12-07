----------
--ESTRAL--
----------

require "BUVP_Tab"

-- Keybind names are passed translated. MainOptions shows getText(name) as the row label,
-- but keyPressHandler finds the row by comparing that label to the raw name, so a bare key
-- never matches and the bind can't be changed. getText on translated text returns it as is.
-- The title and tooltips stay keys.
-- K is Viewpoint's Build key, so the toggle ships unbound.
local BUVP_options = PZAPI.ModOptions:create("BundleUpVPUI", "IGUI_BUVP_Title")
BUVP.toggleKey = BUVP_options:addKeyBind("togglePanel", getText("IGUI_BUUI_ToggleKey"),
    Keyboard.KEY_NONE, "IGUI_BUUI_ToggleKeyTooltip")

local BUVP_BATCH = {
    { id = "bundleAll", mode = BUUI.MODE.BUNDLE },
    { id = "unbundleAll", mode = BUUI.MODE.UNBUNDLE },
    { id = "mergeAll", mode = BUUI.MODE.MERGE },
}

for _, batch in ipairs(BUVP_BATCH) do
    batch.option = BUVP_options:addKeyBind(batch.id, getText(BUUI.LABELS[batch.mode].all), Keyboard.KEY_NONE,
        "IGUI_BUUI_BatchKeyTooltip")
end

-- ModOptions.ini is read after this file loads, so the keys are looked up on every press.
local function BUVP_onKeyPressed(key)
    if "Tutorial" == getCore():getGameMode() then return end

    local player = getSpecificPlayer(0)
    if not player or player:isDead() then return end

    -- the open hub handles its tabs' keys itself, so toggling here too would undo it.
    if key == BUVP.toggleKey:getValue() then
        if not ViewpointUI.Hub.isOpen() then ViewpointUI.Hub.open(BUVP.TAB_ID) end
        return
    end

    for _, batch in ipairs(BUVP_BATCH) do
        if key == batch.option:getValue() then
            BUUI.runBatch(player, batch.mode)
            return
        end
    end
end

Events.OnKeyPressed.Add(BUVP_onKeyPressed)
