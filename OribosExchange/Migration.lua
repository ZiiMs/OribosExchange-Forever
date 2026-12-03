--[[

The final notice for this Forever port.

The fork is retired and its prices are no longer refreshed, so the panel sends
players to the official Oribos Exchange by Erorus, which supports WoW Forever
and updates through CurseForge and WoWUp. It opens once per account and can be
reopened with /oetooltip migrate.

]]

local addonName, addonTable = ...
local L = addonTable.localization

local CURSEFORGE_URL = "https://www.curseforge.com/wow/addons/oribos-exchange"

local function fontTemplate(name, fallback)
    if _G[name] then return name end
    return fallback
end

local function fontString(parent, template, text, r, g, b)
    local fs = parent:CreateFontString(nil, "OVERLAY", template or "GameFontHighlight")
    fs:SetJustifyH("LEFT")
    fs:SetJustifyV("TOP")
    if text then fs:SetText(text) end
    if r then fs:SetTextColor(r, g, b) end
    return fs
end

local function applyBackdrop(f)
    if f.SetBackdrop then
        f:SetBackdrop({
            bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true,
            tileSize = 16,
            edgeSize = 16,
            insets = { left = 4, right = 4, top = 4, bottom = 4 },
        })
        f:SetBackdropColor(0.03, 0.04, 0.06, 0.97)
        f:SetBackdropBorderColor(0.85, 0.68, 0.30, 1)
    else
        local bg = f:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints()
        bg:SetColorTexture(0.03, 0.04, 0.06, 0.97)
    end
end

local function contains(t, value)
    for _, entry in ipairs(t) do
        if entry == value then return true end
    end
    return false
end

local Notice = {
    revision = 1,
}
addonTable.Notice = Notice

function Notice.SeenRevision()
    return tonumber(_G.OEMigrationNoticeSeen) or 0
end

function Notice.HasUnseen()
    return Notice.SeenRevision() < Notice.revision
end

function Notice.MarkSeen()
    _G.OEMigrationNoticeSeen = Notice.revision
end

function Notice.ChatLines()
    return L["This Oribos Exchange Forever port is retired and its prices are no longer updated."],
        L["Install the official Oribos Exchange by Erorus from CurseForge or WoWUp."]
end

local frame

local function buildFrame()
    local f = CreateFrame("Frame", "OribosExchangeMigration", UIParent,
        BackdropTemplateMixin and "BackdropTemplate" or nil)
    f:SetSize(560, 360)
    f:SetPoint("CENTER")
    f:SetClampedToScreen(true)
    f:SetFrameStrata("DIALOG")
    f:SetToplevel(true)
    f:EnableMouse(true)
    f:SetMovable(true)

    applyBackdrop(f)

    if not contains(UISpecialFrames, "OribosExchangeMigration") then
        table.insert(UISpecialFrames, "OribosExchangeMigration")
    end

    local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -8, -8)
    close:SetScript("OnClick", function() f:Hide() end)

    local drag = CreateFrame("Frame", nil, f)
    drag:SetPoint("TOPLEFT", 10, -10)
    drag:SetPoint("TOPRIGHT", close, "LEFT", -4, 0)
    drag:SetHeight(84)
    drag:EnableMouse(true)
    drag:RegisterForDrag("LeftButton")
    drag:SetScript("OnDragStart", function() f:StartMoving() end)
    drag:SetScript("OnDragStop", function() f:StopMovingOrSizing() end)

    local headerBg = f:CreateTexture(nil, "BACKGROUND")
    headerBg:SetPoint("TOPLEFT", 4, -4)
    headerBg:SetPoint("TOPRIGHT", -4, -4)
    headerBg:SetHeight(96)
    headerBg:SetTexture("Interface\\Buttons\\WHITE8X8")
    if headerBg.SetGradient and CreateColor then
        headerBg:SetGradient("VERTICAL",
            CreateColor(0.22, 0.16, 0.05, 0.85),
            CreateColor(0.03, 0.04, 0.06, 0))
    else
        headerBg:SetColorTexture(0.12, 0.10, 0.04, 0.5)
    end

    local icon = f:CreateTexture(nil, "ARTWORK")
    icon:SetSize(56, 56)
    icon:SetPoint("TOPLEFT", 24, -22)
    icon:SetTexture("Interface\\Icons\\INV_Misc_Note_01")

    local title = fontString(f,
        fontTemplate("GameFontNormalHuge", "GameFontNormalLarge"),
        L["Oribos Exchange has moved"],
        1, 0.82, 0.35)
    title:SetPoint("TOPLEFT", icon, "TOPRIGHT", 16, -4)
    title:SetPoint("RIGHT", close, "LEFT", -12, 0)

    local subtitle = fontString(f,
        fontTemplate("GameFontHighlightSmall", "GameFontHighlight"),
        L["This Forever port is retired"],
        0.8, 0.8, 0.85)
    subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 1, -4)
    subtitle:SetPoint("RIGHT", close, "LEFT", -12, 0)

    local divider = f:CreateTexture(nil, "ARTWORK")
    divider:SetPoint("TOPLEFT", 24, -100)
    divider:SetPoint("TOPRIGHT", -24, -100)
    divider:SetHeight(1)
    divider:SetColorTexture(0.85, 0.68, 0.30, 0.55)

    local body = fontString(f,
        fontTemplate("GameFontHighlight", "GameFontHighlight"),
        L["This port is no longer maintained and its prices are frozen. Use the official Oribos Exchange by Erorus: it supports WoW Forever and updates itself."],
        0.88, 0.88, 0.9)
    body:SetWidth(512)
    body:SetWordWrap(true)
    body:SetSpacing(3)
    body:SetPoint("TOPLEFT", 24, -116)

    local install = fontString(f,
        fontTemplate("GameFontHighlightSmall", "GameFontHighlight"),
        L["Install or update it from CurseForge, or from your addon manager (WoWUp, the CurseForge app)."],
        0.78, 0.78, 0.82)
    install:SetWidth(512)
    install:SetWordWrap(true)
    install:SetSpacing(2)
    install:SetPoint("TOPLEFT", body, "BOTTOMLEFT", 0, -12)

    local linkBox = CreateFrame("Frame", nil, f, BackdropTemplateMixin and "BackdropTemplate" or nil)
    linkBox:SetPoint("TOPLEFT", install, "BOTTOMLEFT", 0, -14)
    linkBox:SetSize(512, 38)
    if linkBox.SetBackdrop then
        linkBox:SetBackdrop({
            bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true,
            tileSize = 16,
            edgeSize = 12,
            insets = { left = 4, right = 4, top = 4, bottom = 4 },
        })
        linkBox:SetBackdropColor(0.04, 0.05, 0.07, 0.8)
        linkBox:SetBackdropBorderColor(0.85, 0.68, 0.30, 0.35)
    else
        local bg = linkBox:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints()
        bg:SetColorTexture(0.04, 0.05, 0.07, 0.8)
    end

    local linkLabel = fontString(linkBox,
        fontTemplate("GameFontNormalSmall", "GameFontNormal"),
        L["CurseForge"],
        0.55, 0.55, 0.6)
    linkLabel:SetPoint("TOPLEFT", 10, -5)

    local link = fontString(linkBox,
        fontTemplate("GameFontHighlightSmall", "GameFontHighlight"),
        CURSEFORGE_URL,
        0.95, 0.78, 0.35)
    link:SetPoint("TOPLEFT", 10, -21)

    local copy = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    copy:SetSize(170, 24)
    copy:SetPoint("BOTTOMLEFT", 24, 22)
    copy:SetText(L["Copy CurseForge link"])
    copy:SetScript("OnClick", function(self)
        if CopyToClipboard then
            CopyToClipboard(CURSEFORGE_URL)
            self:SetText(L["Link copied"])
        else
            print("Oribos Exchange - " .. CURSEFORGE_URL)
        end
    end)

    local hint = fontString(f,
        fontTemplate("GameFontDisableSmall", "GameFontHighlightSmall"),
        L["Reopen with /oetooltip migrate."],
        0.5, 0.5, 0.55)
    hint:SetPoint("BOTTOMLEFT", copy, "BOTTOMRIGHT", 16, 4)

    local gotIt = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    gotIt:SetSize(120, 24)
    gotIt:SetPoint("BOTTOMRIGHT", -24, 22)
    gotIt:SetText(L["Close"])
    gotIt:SetScript("OnClick", function() f:Hide() end)

    f:SetScript("OnHide", function() Notice.MarkSeen() end)
    return f
end

function Notice.Show()
    if not frame then frame = buildFrame() end

    local wasShown = frame:IsShown()
    frame:Show()
    frame:Raise()
    if not wasShown and UIFrameFadeIn then
        frame:SetAlpha(0)
        UIFrameFadeIn(frame, 0.2, 0, 1)
    end
end
