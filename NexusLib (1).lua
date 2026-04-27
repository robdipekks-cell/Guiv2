--[[
╔═══════════════════════════════════════════════════════════════╗
║                                                               ║
║   ███╗   ██╗███████╗██╗  ██╗██╗   ██╗███████╗               ║
║   ████╗  ██║██╔════╝╚██╗██╔╝██║   ██║██╔════╝               ║
║   ██╔██╗ ██║█████╗   ╚███╔╝ ██║   ██║███████╗               ║
║   ██║╚██╗██║██╔══╝   ██╔██╗ ██║   ██║╚════██║               ║
║   ██║ ╚████║███████╗██╔╝ ██╗╚██████╔╝███████║               ║
║   ╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝               ║
║                                                               ║
║   NexusLib  ·  Modern Roblox UI Library  ·  v2.0             ║
║                                                               ║
╠═══════════════════════════════════════════════════════════════╣
║                                                               ║
║  QUICK START                                                  ║
║                                                               ║
║  local Nexus = loadstring(game:HttpGet("RAW_URL"))()          ║
║                                                               ║
║  local Win = Nexus:Window({                                   ║
║      Title    = "My Script",                                  ║
║      SubTitle = "v1.0",                                       ║
║      Accent   = Color3.fromRGB(99, 148, 255),                 ║
║  })                                                           ║
║                                                               ║
║  local Tab = Win:Tab("Main", "rbxassetid://...")              ║
║                                                               ║
║  Tab:Section("Combat")                                        ║
║  Tab:Button({ Label="Kill Aura", Desc="Damages nearby",       ║
║      Callback=function() end })                               ║
║  Tab:Toggle({ Label="Speed Hack", Desc="Walk faster",         ║
║      Default=false, Callback=function(v) end })               ║
║  Tab:Slider({ Label="Speed", Min=0, Max=500, Default=16,      ║
║      Callback=function(v) end })                              ║
║  Tab:Input({ Label="Name", Placeholder="Enter text...",       ║
║      Callback=function(v) end })                              ║
║  Tab:Dropdown({ Label="Team", Options={"Red","Blue"},         ║
║      Callback=function(v) end })                              ║
║  Tab:ColorPicker({ Label="Color", Callback=function(c) end }) ║
║  Tab:Keybind({ Label="Toggle GUI", Default=Enum.KeyCode.F,    ║
║      Callback=function() end })                               ║
║  Tab:Label("This is a label")                                 ║
║  Tab:Divider()                                                ║
║                                                               ║
║  Win:Notify({ Title="Done", Desc="Script loaded!", Dur=4 })   ║
║                                                               ║
╚═══════════════════════════════════════════════════════════════╝
]]

local NexusLib   = {}
NexusLib.__index = NexusLib

-- ═══════════════════════════════════════════════════════
-- SERVICES
-- ═══════════════════════════════════════════════════════
local TS  = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RNS = game:GetService("RunService")
local PLS = game:GetService("Players")

local LocalPlayer = PLS.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

-- ═══════════════════════════════════════════════════════
-- ICONS  (Roblox asset IDs that exist on all experiences)
-- ═══════════════════════════════════════════════════════
local ICON = {
    close    = "rbxassetid://7072725968",
    minimize = "rbxassetid://7072718362",
    settings = "rbxassetid://7072725342",
    check    = "rbxassetid://7072718369",
    arrow    = "rbxassetid://7072716928",
    search   = "rbxassetid://7072725542",
    color    = "rbxassetid://7072718386",
    key      = "rbxassetid://7072725342",
    home     = "rbxassetid://7072725342",
    toggle   = "rbxassetid://7072725342",
    slider   = "rbxassetid://7072725342",
    input    = "rbxassetid://7072725342",
    drop     = "rbxassetid://7072716928",
    label    = "rbxassetid://7072725342",
}

-- ═══════════════════════════════════════════════════════
-- DEFAULT THEME
-- ═══════════════════════════════════════════════════════
local T = {
    -- Window
    WindowBG     = Color3.fromRGB(11,  11,  18),
    TitleBar     = Color3.fromRGB(15,  15,  24),
    Sidebar      = Color3.fromRGB(13,  13,  21),
    -- Surfaces
    CardBG       = Color3.fromRGB(19,  19,  30),
    ElementBG    = Color3.fromRGB(25,  25,  40),
    ElementHov   = Color3.fromRGB(31,  31,  50),
    ElementPress = Color3.fromRGB(22,  22,  36),
    -- Borders
    Border       = Color3.fromRGB(38,  38,  60),
    BorderLight  = Color3.fromRGB(52,  52,  80),
    -- Accent
    Accent       = Color3.fromRGB(99,  148, 255),
    AccentHov    = Color3.fromRGB(120, 165, 255),
    AccentPress  = Color3.fromRGB(75,  120, 220),
    AccentDim    = Color3.fromRGB(40,  65,  130),
    -- Text
    TextPrimary  = Color3.fromRGB(228, 228, 245),
    TextSecond   = Color3.fromRGB(145, 145, 185),
    TextMuted    = Color3.fromRGB(68,  68,  105),
    TextAccent   = Color3.fromRGB(99,  148, 255),
    -- Status
    Green        = Color3.fromRGB(72,  210, 120),
    Red          = Color3.fromRGB(220,  72,  72),
    Yellow       = Color3.fromRGB(220, 180,  72),
}

-- ═══════════════════════════════════════════════════════
-- TWEEN PRESETS
-- ═══════════════════════════════════════════════════════
local FAST  = TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local MED   = TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local SLOW  = TweenInfo.new(0.4,  Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local OPEN  = TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local function tween(obj, props, info) TS:Create(obj, info or MED, props):Play() end

-- ═══════════════════════════════════════════════════════
-- INSTANCE HELPERS
-- ═══════════════════════════════════════════════════════
local function new(cls, parent, props)
    local i = Instance.new(cls)
    if parent then i.Parent = parent end
    if props then
        for k, v in pairs(props) do i[k] = v end
    end
    return i
end

local function corner(obj, r)
    local c = new("UICorner", obj)
    c.CornerRadius = UDim.new(0, r or 8)
    return c
end

local function stroke(obj, col, thick)
    local s = new("UIStroke", obj)
    s.Color     = col or T.Border
    s.Thickness = thick or 1
    return s
end

local function pad(obj, l, r, t, b)
    local p = new("UIPadding", obj)
    p.PaddingLeft   = UDim.new(0, l or 0)
    p.PaddingRight  = UDim.new(0, r or 0)
    p.PaddingTop    = UDim.new(0, t or 0)
    p.PaddingBottom = UDim.new(0, b or 0)
end

local function list(obj, gap, dir, ha, va)
    local l = new("UIListLayout", obj)
    l.Padding               = UDim.new(0, gap or 0)
    l.SortOrder             = Enum.SortOrder.LayoutOrder
    l.FillDirection         = dir or Enum.FillDirection.Vertical
    l.HorizontalAlignment   = ha  or Enum.HorizontalAlignment.Left
    l.VerticalAlignment     = va  or Enum.VerticalAlignment.Top
    return l
end

-- ─── Text label shortcut ───────────────────────────────
local function lbl(parent, props)
    local o = new("TextLabel", parent, {
        BackgroundTransparency = 1,
        BorderSizePixel        = 0,
        Font                   = props.Font      or Enum.Font.Gotham,
        TextSize               = props.Size      or 13,
        TextColor3             = props.Color     or T.TextPrimary,
        Text                   = props.Text      or "",
        TextXAlignment         = props.XA        or Enum.TextXAlignment.Left,
        TextYAlignment         = props.YA        or Enum.TextYAlignment.Center,
        TextWrapped            = props.Wrap      or false,
        RichText               = true,
        Size                   = props.WH        or UDim2.new(1, 0, 0, 20),
        Position               = props.Pos       or UDim2.new(0, 0, 0, 0),
        ZIndex                 = props.Z         or 1,
    })
    return o
end

-- ─── Image label shortcut ──────────────────────────────
local function img(parent, id, col, props)
    props = props or {}
    return new("ImageLabel", parent, {
        BackgroundTransparency = 1,
        Image                  = id or "",
        ImageColor3            = col or T.Accent,
        ScaleType              = Enum.ScaleType.Fit,
        Size                   = props.Size or UDim2.new(0,16,0,16),
        Position               = props.Pos  or UDim2.new(0,0,0,0),
        ZIndex                 = props.Z    or 2,
    })
end

-- ─── Invisible click target ────────────────────────────
local function hitbox(parent, cb)
    local b = new("TextButton", parent, {
        Size                   = UDim2.new(1,0,1,0),
        BackgroundTransparency = 1,
        BorderSizePixel        = 0,
        Text                   = "",
        ZIndex                 = 10,
    })
    if cb then b.MouseButton1Click:Connect(cb) end
    return b
end

-- ─── Drag support ──────────────────────────────────────
local function draggable(handle, target)
    local dragging, s0, p0 = false, nil, nil
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or
           i.UserInputType == Enum.UserInputType.Touch then
            dragging, s0, p0 = true, i.Position, target.Position
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or
           i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - s0
            target.Position = UDim2.new(p0.X.Scale, p0.X.Offset + d.X,
                                        p0.Y.Scale, p0.Y.Offset + d.Y)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or
           i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- ═══════════════════════════════════════════════════════
-- ELEMENT FACTORY
-- Builds every UI card component with zero overlap.
-- Each element has a fixed total height returned.
-- Layout:
--   Row A  (top)    → icon 18×18 | Title bold | right-control
--   Row B  (bottom) → (padding)  | Desc text  | (nothing)
-- Heights:
--   No-desc  card → 42 px  (icon+title centred)
--   With-desc card → 56 px  (icon top-padded, title + desc stacked)
-- ═══════════════════════════════════════════════════════
local EL = {}   -- element builder table

-- CARD BASE
-- Returns the Frame + inner measurements
local function mkCard(parent, opts, lo)
    local hasDesc = opts.Desc and opts.Desc ~= ""
    local H = hasDesc and 58 or 44

    local card = new("Frame", parent, {
        Size             = UDim2.new(1, 0, 0, H),
        BackgroundColor3 = T.CardBG,
        BorderSizePixel  = 0,
        LayoutOrder      = lo or 0,
        ClipsDescendants = false,
    })
    corner(card, 9)

    -- left icon  (18×18, always vertically centred in the card)
    local iconHolder = new("Frame", card, {
        Size             = UDim2.new(0, 32, 0, 32),
        Position         = UDim2.new(0, 10, 0.5, -16),
        BackgroundColor3 = T.ElementBG,
        BorderSizePixel  = 0,
    })
    corner(iconHolder, 8)

    local iconImg = img(iconHolder, opts.Icon or ICON.settings, T.Accent, {
        Size = UDim2.new(0, 16, 0, 16),
        Pos  = UDim2.new(0.5, -8, 0.5, -8),
        Z    = 3,
    })

    -- title  — sits inside a fixed region to the right of the icon
    --          right side reserves space for the control (120 px)
    local titleY    = hasDesc and 9  or nil   -- absolute y when desc present
    local titleSize = hasDesc
        and UDim2.new(1, -170, 0, 18)
        or  UDim2.new(1, -160, 0, 22)
    local titlePos  = hasDesc
        and UDim2.new(0, 50, 0, titleY)
        or  UDim2.new(0, 50, 0.5, -11)

    local titleLbl = lbl(card, {
        Text  = opts.Label or "Element",
        Font  = Enum.Font.GothamBold,
        Size  = 12,
        Color = T.TextPrimary,
        WH    = titleSize,
        Pos   = titlePos,
        Z     = 2,
    })

    -- description  — only if provided
    local descLbl = nil
    if hasDesc then
        descLbl = lbl(card, {
            Text  = opts.Desc,
            Font  = Enum.Font.Gotham,
            Size  = 10,
            Color = T.TextMuted,
            WH    = UDim2.new(1, -170, 0, 14),
            Pos   = UDim2.new(0, 50, 0, 30),
            Z     = 2,
        })
    end

    -- hover + press feedback on entire card
    card.MouseEnter:Connect(function()
        tween(card, { BackgroundColor3 = T.ElementBG }, FAST)
    end)
    card.MouseLeave:Connect(function()
        tween(card, { BackgroundColor3 = T.CardBG }, FAST)
    end)

    return card, iconHolder, iconImg, titleLbl, descLbl, H
end

-- ═══════════════════════════════════════════════════════
-- PILL TOGGLE WIDGET  (shared by Toggle & other booleans)
-- ═══════════════════════════════════════════════════════
local function mkPill(parent, xRight, state)
    -- pill outer
    local pillW, pillH = 40, 22
    local pill = new("Frame", parent, {
        Size             = UDim2.new(0, pillW, 0, pillH),
        Position         = UDim2.new(1, xRight, 0.5, -(pillH/2)),
        BackgroundColor3 = state and T.Accent or T.ElementBG,
        BorderSizePixel  = 0,
        ZIndex           = 4,
    })
    corner(pill, 999)

    local knobSize = pillH - 6
    local knob = new("Frame", pill, {
        Size             = UDim2.new(0, knobSize, 0, knobSize),
        Position         = state
            and UDim2.new(0, pillW - knobSize - 3, 0.5, -(knobSize/2))
            or  UDim2.new(0, 3, 0.5, -(knobSize/2)),
        BackgroundColor3 = state and Color3.new(1,1,1) or T.TextMuted,
        BorderSizePixel  = 0,
        ZIndex           = 5,
    })
    corner(knob, 999)

    local function set(on)
        tween(pill, { BackgroundColor3 = on and T.Accent or T.ElementBG }, FAST)
        tween(knob, {
            Position         = on
                and UDim2.new(0, pillW - knobSize - 3, 0.5, -(knobSize/2))
                or  UDim2.new(0, 3, 0.5, -(knobSize/2)),
            BackgroundColor3 = on and Color3.new(1,1,1) or T.TextMuted,
        }, FAST)
    end

    return pill, knob, set
end

-- ═══════════════════════════════════════════════════════
-- NOTIFICATION STACK
-- ═══════════════════════════════════════════════════════
local _notifSG = nil

local function getNotifSG()
    if _notifSG and _notifSG.Parent then return _notifSG end
    local sg = new("ScreenGui", PlayerGui, {
        Name           = "NexusNotif",
        ResetOnSpawn   = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        IgnoreGuiInset = true,
    })
    local stack = new("Frame", sg, {
        Size             = UDim2.new(0, 295, 1, 0),
        Position         = UDim2.new(1, -310, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel  = 0,
    })
    list(stack, 8)
    pad(stack, 0, 0, 16, 16)
    _notifSG = stack
    return stack
end

function NexusLib:Notify(opts)
    opts = opts or {}
    local stack = getNotifSG()
    local col   = opts.Color or T.Accent

    -- card
    local card = new("Frame", stack, {
        Size             = UDim2.new(1, 0, 0, 76),
        BackgroundColor3 = T.CardBG,
        BorderSizePixel  = 0,
        Position         = UDim2.new(1, 20, 0, 0),
    })
    corner(card, 10)
    stroke(card, T.Border, 1)

    -- colour bar
    local bar = new("Frame", card, {
        Size             = UDim2.new(0, 3, 1, -20),
        Position         = UDim2.new(0, 0, 0, 10),
        BackgroundColor3 = col,
        BorderSizePixel  = 0,
    })
    corner(bar, 3)

    -- icon
    local ico = new("ImageLabel", card, {
        Size             = UDim2.new(0, 20, 0, 20),
        Position         = UDim2.new(0, 14, 0, 10),
        BackgroundTransparency = 1,
        Image            = opts.Icon or ICON.settings,
        ImageColor3      = col,
        ScaleType        = Enum.ScaleType.Fit,
        ZIndex           = 2,
    })

    lbl(card, {
        Text  = opts.Title or "Notification",
        Font  = Enum.Font.GothamBold,
        Size  = 13,
        Color = T.TextPrimary,
        WH    = UDim2.new(1, -50, 0, 20),
        Pos   = UDim2.new(0, 42, 0, 8),
        Z     = 2,
    })
    lbl(card, {
        Text  = opts.Desc or "",
        Font  = Enum.Font.Gotham,
        Size  = 11,
        Color = T.TextSecond,
        WH    = UDim2.new(1, -50, 0, 30),
        Pos   = UDim2.new(0, 42, 0, 30),
        Z     = 2,
        Wrap  = true,
        YA    = Enum.TextYAlignment.Top,
    })

    -- progress bar
    local prog = new("Frame", card, {
        Size             = UDim2.new(1, -16, 0, 2),
        Position         = UDim2.new(0, 8, 1, -6),
        BackgroundColor3 = T.ElementBG,
        BorderSizePixel  = 0,
    })
    corner(prog, 999)
    local fill = new("Frame", prog, {
        Size             = UDim2.new(1,0,1,0),
        BackgroundColor3 = col,
        BorderSizePixel  = 0,
    })
    corner(fill, 999)

    -- animate in
    tween(card, { Position = UDim2.new(0, 0, 0, 0) }, OPEN)
    -- shrink progress bar
    local dur = opts.Dur or 3.5
    tween(fill, { Size = UDim2.new(0,0,1,0) }, TweenInfo.new(dur, Enum.EasingStyle.Linear))
    task.delay(dur, function()
        tween(card, { Position = UDim2.new(1, 20, 0, 0) }, MED)
        task.delay(0.3, function() card:Destroy() end)
    end)
end

-- ═══════════════════════════════════════════════════════
-- CREATE WINDOW
-- ═══════════════════════════════════════════════════════
function NexusLib:Window(opts)
    opts = opts or {}
    -- apply accent override
    if opts.Accent then
        T.Accent      = opts.Accent
        T.AccentHov   = Color3.new(
            math.min(opts.Accent.R + 0.08, 1),
            math.min(opts.Accent.G + 0.08, 1),
            math.min(opts.Accent.B + 0.08, 1))
        T.AccentPress = Color3.new(
            opts.Accent.R * 0.75,
            opts.Accent.G * 0.75,
            opts.Accent.B * 0.75)
        T.AccentDim   = Color3.new(
            opts.Accent.R * 0.35,
            opts.Accent.G * 0.35,
            opts.Accent.B * 0.35)
        T.TextAccent = opts.Accent
    end

    local WIN_W  = (opts.Size and opts.Size.X) or 570
    local WIN_H  = (opts.Size and opts.Size.Y) or 440
    local SIDE_W = 148
    local TOP_H  = 50

    -- ── ScreenGui ────────────────────────────
    local sg = new("ScreenGui", PlayerGui, {
        Name           = "NexusLib",
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        ResetOnSpawn   = false,
        IgnoreGuiInset = true,
    })

    -- ── Window ───────────────────────────────
    local win = new("Frame", sg, {
        Name             = "Window",
        Size             = UDim2.new(0, WIN_W, 0, WIN_H),
        Position         = UDim2.new(0.5, -(WIN_W/2), 0.5, -(WIN_H/2)),
        BackgroundColor3 = T.WindowBG,
        BorderSizePixel  = 0,
        ClipsDescendants = false,
    })
    corner(win, 14)
    stroke(win, T.Border, 1.2)

    -- drop shadow
    local shadow = new("ImageLabel", win, {
        Size             = UDim2.new(1, 40, 1, 40),
        Position         = UDim2.new(0, -20, 0, -20),
        BackgroundTransparency = 1,
        Image            = "rbxassetid://5554236805",
        ImageColor3      = Color3.new(0,0,0),
        ImageTransparency = 0.6,
        ZIndex           = -1,
        ScaleType        = Enum.ScaleType.Slice,
        SliceCenter      = Rect.new(23,23,277,277),
    })

    -- open animation
    win.Position         = UDim2.new(0.5, -(WIN_W/2), 0.5, -(WIN_H/2) + 24)
    win.BackgroundTransparency = 1
    tween(win, {
        Position              = UDim2.new(0.5, -(WIN_W/2), 0.5, -(WIN_H/2)),
        BackgroundTransparency = 0,
    }, OPEN)

    -- ── Top accent stripe ─────────────────────
    local accentStripe = new("Frame", win, {
        Size             = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = T.Accent,
        BorderSizePixel  = 0,
        ZIndex           = 6,
    })
    corner(accentStripe, 14)

    -- ── Title bar ─────────────────────────────
    local titleBar = new("Frame", win, {
        Size             = UDim2.new(1, 0, 0, TOP_H),
        BackgroundColor3 = T.TitleBar,
        BorderSizePixel  = 0,
        ZIndex           = 4,
    })
    draggable(titleBar, win)

    -- logo dot
    local logoDot = new("Frame", titleBar, {
        Size             = UDim2.new(0, 8, 0, 8),
        Position         = UDim2.new(0, 14, 0.5, -4),
        BackgroundColor3 = T.Accent,
        BorderSizePixel  = 0,
        ZIndex           = 5,
    })
    corner(logoDot, 999)

    -- title text
    lbl(titleBar, {
        Text  = opts.Title or "NexusLib",
        Font  = Enum.Font.GothamBold,
        Size  = 13,
        Color = T.TextPrimary,
        WH    = UDim2.new(0, 200, 1, 0),
        Pos   = UDim2.new(0, 28, 0, 0),
        Z     = 5,
    })

    -- subtitle (right-aligned in title bar)
    if opts.SubTitle then
        lbl(titleBar, {
            Text  = opts.SubTitle,
            Font  = Enum.Font.Gotham,
            Size  = 10,
            Color = T.TextMuted,
            WH    = UDim2.new(0, 200, 1, 0),
            Pos   = UDim2.new(1, -270, 0, 0),
            XA    = Enum.TextXAlignment.Right,
            Z     = 5,
        })
    end

    -- title bar divider
    new("Frame", titleBar, {
        Size             = UDim2.new(1, 0, 0, 1),
        Position         = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = T.Border,
        BorderSizePixel  = 0,
        ZIndex           = 5,
    })

    -- close button
    local closeBtn = new("TextButton", titleBar, {
        Size             = UDim2.new(0, 26, 0, 26),
        Position         = UDim2.new(1, -36, 0.5, -13),
        BackgroundColor3 = Color3.fromRGB(200, 60, 60),
        BorderSizePixel  = 0,
        Text             = "",
        ZIndex           = 6,
    })
    corner(closeBtn, 7)
    img(closeBtn, ICON.close, Color3.new(1,1,1), {
        Size = UDim2.new(0,12,0,12),
        Pos  = UDim2.new(0.5,-6,0.5,-6),
        Z    = 7,
    })
    closeBtn.MouseEnter:Connect(function() tween(closeBtn,{BackgroundColor3=Color3.fromRGB(230,80,80)},FAST) end)
    closeBtn.MouseLeave:Connect(function() tween(closeBtn,{BackgroundColor3=Color3.fromRGB(200,60,60)},FAST) end)
    closeBtn.MouseButton1Click:Connect(function()
        tween(win, {BackgroundTransparency = 1, Size = UDim2.new(0, WIN_W, 0, 0)}, MED)
        task.delay(0.3, function() sg:Destroy() end)
    end)

    -- minimise button
    local minBtn = new("TextButton", titleBar, {
        Size             = UDim2.new(0, 26, 0, 26),
        Position         = UDim2.new(1, -66, 0.5, -13),
        BackgroundColor3 = T.ElementBG,
        BorderSizePixel  = 0,
        Text             = "",
        ZIndex           = 6,
    })
    corner(minBtn, 7)
    local minLine = lbl(minBtn, {
        Text  = "−",
        Font  = Enum.Font.GothamBold,
        Size  = 17,
        Color = T.TextSecond,
        WH    = UDim2.new(1,0,1,0),
        Z     = 7,
        XA    = Enum.TextXAlignment.Center,
    })
    minBtn.MouseEnter:Connect(function() tween(minBtn,{BackgroundColor3=T.ElementHov},FAST) end)
    minBtn.MouseLeave:Connect(function() tween(minBtn,{BackgroundColor3=T.ElementBG},FAST) end)

    local minimised = false
    minBtn.MouseButton1Click:Connect(function()
        minimised = not minimised
        tween(win, {Size = minimised
            and UDim2.new(0, WIN_W, 0, TOP_H)
            or  UDim2.new(0, WIN_W, 0, WIN_H)}, MED)
        minLine.Text = minimised and "+" or "−"
    end)

    -- ── Left sidebar ──────────────────────────
    local sidebar = new("Frame", win, {
        Size             = UDim2.new(0, SIDE_W, 1, -TOP_H),
        Position         = UDim2.new(0, 0, 0, TOP_H),
        BackgroundColor3 = T.Sidebar,
        BorderSizePixel  = 0,
    })

    -- sidebar right border
    new("Frame", sidebar, {
        Size             = UDim2.new(0, 1, 1, 0),
        Position         = UDim2.new(1, 0, 0, 0),
        BackgroundColor3 = T.Border,
        BorderSizePixel  = 0,
    })

    -- logo area at top of sidebar
    local logoArea = new("Frame", sidebar, {
        Size             = UDim2.new(1, -1, 0, 54),
        BackgroundColor3 = T.Sidebar,
        BorderSizePixel  = 0,
    })
    local logoIco = new("ImageLabel", logoArea, {
        Size             = UDim2.new(0, 28, 0, 28),
        Position         = UDim2.new(0, 14, 0.5, -14),
        BackgroundTransparency = 1,
        Image            = opts.Logo or ICON.settings,
        ImageColor3      = T.Accent,
        ScaleType        = Enum.ScaleType.Fit,
    })
    lbl(logoArea, {
        Text  = opts.Title or "Nexus",
        Font  = Enum.Font.GothamBold,
        Size  = 12,
        Color = T.TextPrimary,
        WH    = UDim2.new(1,-52,0,18),
        Pos   = UDim2.new(0,50,0.5,-9),
    })

    -- divider under logo
    new("Frame", sidebar, {
        Size             = UDim2.new(1, -20, 0, 1),
        Position         = UDim2.new(0, 10, 0, 54),
        BackgroundColor3 = T.Border,
        BorderSizePixel  = 0,
    })

    -- tab list
    local tabScroll = new("ScrollingFrame", sidebar, {
        Size                  = UDim2.new(1, -1, 1, -62),
        Position              = UDim2.new(0, 0, 0, 62),
        BackgroundTransparency = 1,
        BorderSizePixel       = 0,
        ScrollBarThickness    = 2,
        ScrollBarImageColor3  = T.Border,
        CanvasSize            = UDim2.new(0,0,0,0),
        AutomaticCanvasSize   = Enum.AutomaticSize.Y,
    })
    list(tabScroll, 3)
    pad(tabScroll, 8, 8, 8, 8)

    -- ── Content area ──────────────────────────
    local contentArea = new("Frame", win, {
        Size             = UDim2.new(1, -SIDE_W, 1, -TOP_H),
        Position         = UDim2.new(0, SIDE_W, 0, TOP_H),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        BorderSizePixel  = 0,
    })

    -- ═══════════════════════════════════════════
    -- WINDOW OBJECT (returned to caller)
    -- ═══════════════════════════════════════════
    local Win   = { _tabs={}, _tabBtns={}, _active=nil, _sg=sg }
    local _lo   = 0   -- layout order counter shared across window

    local function nextWLO() _lo += 1; return _lo end

    -- ── Tab switcher ─────────────────────────
    local function activateTab(tabObj, btnObj)
        for _, t in ipairs(Win._tabs) do
            t._scroll.Visible = false
        end
        for _, b in ipairs(Win._tabBtns) do
            tween(b.bg,  { BackgroundTransparency = 1    }, FAST)
            tween(b.bar, { BackgroundTransparency = 1    }, FAST)
            tween(b.ico, { ImageColor3 = T.TextMuted     }, FAST)
            tween(b.txt, { TextColor3  = T.TextMuted     }, FAST)
        end
        tabObj._scroll.Visible = true
        tween(btnObj.bg,  { BackgroundTransparency = 0.82 }, FAST)
        tween(btnObj.bar, { BackgroundTransparency = 0    }, FAST)
        tween(btnObj.ico, { ImageColor3 = T.Accent        }, FAST)
        tween(btnObj.txt, { TextColor3  = T.TextPrimary   }, FAST)
        Win._active = tabObj
    end

    -- ═══════════════════════════════════════════
    -- TAB CONSTRUCTOR
    -- ═══════════════════════════════════════════
    function Win:Tab(name, iconId)
        -- sidebar tab button
        local btn = new("TextButton", tabScroll, {
            Size             = UDim2.new(1, 0, 0, 36),
            BackgroundTransparency = 1,
            BorderSizePixel  = 0,
            Text             = "",
        })

        -- hover/active bg
        local btnBg = new("Frame", btn, {
            Size             = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = T.ElementBG,
            BackgroundTransparency = 1,
            BorderSizePixel  = 0,
        })
        corner(btnBg, 8)

        -- left active bar
        local btnBar = new("Frame", btn, {
            Size             = UDim2.new(0, 3, 0.55, 0),
            Position         = UDim2.new(0, 0, 0.225, 0),
            BackgroundColor3 = T.Accent,
            BackgroundTransparency = 1,
            BorderSizePixel  = 0,
        })
        corner(btnBar, 3)

        -- icon
        local btnIco = img(btn, iconId or ICON.home, T.TextMuted, {
            Size = UDim2.new(0,15,0,15),
            Pos  = UDim2.new(0,12,0.5,-7.5),
            Z    = 3,
        })

        -- label
        local btnTxt = lbl(btn, {
            Text  = name,
            Font  = Enum.Font.Gotham,
            Size  = 12,
            Color = T.TextMuted,
            WH    = UDim2.new(1,-34,1,0),
            Pos   = UDim2.new(0,32,0,0),
            Z     = 3,
        })

        -- content scroll frame
        local scroll = new("ScrollingFrame", contentArea, {
            Size                  = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel       = 0,
            ScrollBarThickness    = 3,
            ScrollBarImageColor3  = T.Border,
            CanvasSize            = UDim2.new(0,0,0,0),
            AutomaticCanvasSize   = Enum.AutomaticSize.Y,
            Visible               = false,
        })
        list(scroll, 5)
        pad(scroll, 12, 12, 12, 16)

        -- register
        local btnRef = { bg=btnBg, bar=btnBar, ico=btnIco, txt=btnTxt }
        local TabObj = { _scroll=scroll, _lo=0 }

        table.insert(Win._tabs,   TabObj)
        table.insert(Win._tabBtns, btnRef)

        -- auto-activate first
        if #Win._tabs == 1 then activateTab(TabObj, btnRef) end

        btn.MouseEnter:Connect(function()
            if Win._active ~= TabObj then
                tween(btnBg, {BackgroundTransparency=0.9}, FAST)
            end
        end)
        btn.MouseLeave:Connect(function()
            if Win._active ~= TabObj then
                tween(btnBg, {BackgroundTransparency=1}, FAST)
            end
        end)
        btn.MouseButton1Click:Connect(function()
            activateTab(TabObj, btnRef)
        end)

        -- ── Lo helper ──────────────────────
        local function lo() TabObj._lo += 1; return TabObj._lo end

        -- ════════════════════════════════════
        -- SECTION HEADER
        -- ════════════════════════════════════
        function TabObj:Section(text)
            local f = new("Frame", scroll, {
                Size             = UDim2.new(1, 0, 0, 28),
                BackgroundTransparency = 1,
                LayoutOrder      = lo(),
            })
            -- full-width line
            new("Frame", f, {
                Size             = UDim2.new(1, 0, 0, 1),
                Position         = UDim2.new(0, 0, 0.5, 0),
                BackgroundColor3 = T.Border,
                BorderSizePixel  = 0,
            })
            -- text pill over the line
            local tw2 = #text * 6.5 + 20
            local pill = new("Frame", f, {
                Size             = UDim2.new(0, tw2, 0, 18),
                Position         = UDim2.new(0, 10, 0.5, -9),
                BackgroundColor3 = T.WindowBG,
                BorderSizePixel  = 0,
            })
            lbl(pill, {
                Text  = text:upper(),
                Font  = Enum.Font.GothamBold,
                Size  = 9,
                Color = T.TextMuted,
                WH    = UDim2.new(1,0,1,0),
                XA    = Enum.TextXAlignment.Center,
            })
        end

        -- ════════════════════════════════════
        -- LABEL
        -- ════════════════════════════════════
        function TabObj:Label(text)
            local f = new("Frame", scroll, {
                Size             = UDim2.new(1, 0, 0, 34),
                BackgroundColor3 = T.CardBG,
                BorderSizePixel  = 0,
                LayoutOrder      = lo(),
            })
            corner(f, 9)
            pad(f, 14, 14, 0, 0)
            lbl(f, {
                Text  = text,
                Font  = Enum.Font.Gotham,
                Size  = 12,
                Color = T.TextSecond,
                WH    = UDim2.new(1,0,1,0),
            })
            local ref = {}
            function ref:SetText(t) f:FindFirstChildWhichIsA("TextLabel").Text = t end
            return ref
        end

        -- ════════════════════════════════════
        -- DIVIDER
        -- ════════════════════════════════════
        function TabObj:Divider()
            new("Frame", scroll, {
                Size             = UDim2.new(1, 0, 0, 1),
                BackgroundColor3 = T.Border,
                BorderSizePixel  = 0,
                LayoutOrder      = lo(),
            })
        end

        -- ════════════════════════════════════
        -- BUTTON
        -- ════════════════════════════════════
        function TabObj:Button(opts)
            opts = opts or {}
            local card, icoHolder, icoImg = mkCard(scroll, opts, lo())

            -- right-side action button  (50×28, always fits in 120 px reserved zone)
            local actionBtn = new("TextButton", card, {
                Size             = UDim2.new(0, 64, 0, 28),
                Position         = UDim2.new(1, -74, 0.5, -14),
                BackgroundColor3 = T.Accent,
                BorderSizePixel  = 0,
                Text             = opts.BtnText or "Run",
                Font             = Enum.Font.GothamBold,
                TextSize         = 11,
                TextColor3       = Color3.new(1,1,1),
                ZIndex           = 5,
            })
            corner(actionBtn, 7)

            actionBtn.MouseEnter:Connect(function() tween(actionBtn,{BackgroundColor3=T.AccentHov},FAST) end)
            actionBtn.MouseLeave:Connect(function() tween(actionBtn,{BackgroundColor3=T.Accent},FAST) end)
            actionBtn.MouseButton1Click:Connect(function()
                tween(actionBtn,{BackgroundColor3=T.AccentPress},FAST)
                task.delay(0.12,function() tween(actionBtn,{BackgroundColor3=T.Accent},FAST) end)
                if opts.Callback then task.spawn(opts.Callback) end
            end)

            -- full-card click also triggers (but not over the btn area)
            local cardHit = new("TextButton", card, {
                Size             = UDim2.new(1,-82,1,0),
                BackgroundTransparency = 1,
                Text             = "",
                ZIndex           = 9,
            })
            cardHit.MouseButton1Click:Connect(function()
                if opts.Callback then task.spawn(opts.Callback) end
            end)
        end

        -- ════════════════════════════════════
        -- TOGGLE
        -- ════════════════════════════════════
        function TabObj:Toggle(opts)
            opts = opts or {}
            local state = opts.Default == true
            local card  = mkCard(scroll, opts, lo())
            local _, _, pillSet = mkPill(card, -52, state)

            hitbox(card, function()
                state = not state
                pillSet(state)
                if opts.Callback then task.spawn(opts.Callback, state) end
            end)

            local ref = {}
            function ref:Set(v)
                state = v
                pillSet(v)
                if opts.Callback then task.spawn(opts.Callback, v) end
            end
            function ref:Get() return state end
            return ref
        end

        -- ════════════════════════════════════
        -- SLIDER
        -- ════════════════════════════════════
        function TabObj:Slider(opts)
            opts = opts or {}
            local vMin  = opts.Min     or 0
            local vMax  = opts.Max     or 100
            local vStep = opts.Step    or 1
            local vCur  = math.clamp(opts.Default or vMin, vMin, vMax)

            -- taller card to fit slider track below labels
            local hasDesc = opts.Desc and opts.Desc ~= ""
            local CARD_H  = hasDesc and 68 or 58

            local card = new("Frame", scroll, {
                Size             = UDim2.new(1, 0, 0, CARD_H),
                BackgroundColor3 = T.CardBG,
                BorderSizePixel  = 0,
                LayoutOrder      = lo(),
            })
            corner(card, 9)
            card.MouseEnter:Connect(function() tween(card,{BackgroundColor3=T.ElementBG},FAST) end)
            card.MouseLeave:Connect(function() tween(card,{BackgroundColor3=T.CardBG},FAST) end)

            -- icon block
            local icoH = new("Frame", card, {
                Size             = UDim2.new(0, 32, 0, 32),
                Position         = UDim2.new(0, 10, 0, 8),
                BackgroundColor3 = T.ElementBG,
                BorderSizePixel  = 0,
            })
            corner(icoH, 8)
            img(icoH, opts.Icon or ICON.slider, T.Accent, {
                Size = UDim2.new(0,16,0,16),
                Pos  = UDim2.new(0.5,-8,0.5,-8),
                Z    = 3,
            })

            -- title row
            lbl(card, {
                Text  = opts.Label or "Slider",
                Font  = Enum.Font.GothamBold,
                Size  = 12,
                Color = T.TextPrimary,
                WH    = UDim2.new(1,-100,0,16),
                Pos   = UDim2.new(0, 50, 0, hasDesc and 8 or 6),
                Z     = 2,
            })

            if hasDesc then
                lbl(card, {
                    Text  = opts.Desc,
                    Font  = Enum.Font.Gotham,
                    Size  = 10,
                    Color = T.TextMuted,
                    WH    = UDim2.new(1,-100,0,13),
                    Pos   = UDim2.new(0, 50, 0, 25),
                    Z     = 2,
                })
            end

            -- value label  (right-aligned, same row as title)
            local valLbl = lbl(card, {
                Text  = tostring(vCur),
                Font  = Enum.Font.GothamBold,
                Size  = 11,
                Color = T.TextAccent,
                WH    = UDim2.new(0, 44, 0, 16),
                Pos   = UDim2.new(1,-52, 0, hasDesc and 8 or 6),
                XA    = Enum.TextXAlignment.Right,
                Z     = 2,
            })

            -- track container  (14 px from bottom, full width with margin)
            local trackY = CARD_H - 14
            local trackBg = new("Frame", card, {
                Size             = UDim2.new(1, -24, 0, 5),
                Position         = UDim2.new(0, 12, 0, trackY),
                BackgroundColor3 = T.ElementBG,
                BorderSizePixel  = 0,
                ZIndex           = 3,
            })
            corner(trackBg, 999)

            local pct = (vCur - vMin) / (vMax - vMin)

            local trackFill = new("Frame", trackBg, {
                Size             = UDim2.new(pct, 0, 1, 0),
                BackgroundColor3 = T.Accent,
                BorderSizePixel  = 0,
                ZIndex           = 4,
            })
            corner(trackFill, 999)

            local KNOB = 14
            local knob = new("Frame", trackBg, {
                Size             = UDim2.new(0, KNOB, 0, KNOB),
                Position         = UDim2.new(pct, -(KNOB/2), 0.5, -(KNOB/2)),
                BackgroundColor3 = Color3.new(1,1,1),
                BorderSizePixel  = 0,
                ZIndex           = 5,
            })
            corner(knob, 999)
            stroke(knob, T.Accent, 2)

            -- interaction
            local sliding = false
            local function updateVal(screenX)
                local abs   = trackBg.AbsolutePosition.X
                local width = trackBg.AbsoluteSize.X
                local t     = math.clamp((screenX - abs) / width, 0, 1)
                local raw   = vMin + t * (vMax - vMin)
                local snapped = math.round(raw / vStep) * vStep
                snapped = math.clamp(snapped, vMin, vMax)
                vCur    = snapped
                local fp = (snapped - vMin) / (vMax - vMin)
                trackFill.Size  = UDim2.new(fp, 0, 1, 0)
                knob.Position   = UDim2.new(fp, -(KNOB/2), 0.5, -(KNOB/2))
                valLbl.Text     = tostring(snapped)
                if opts.Callback then task.spawn(opts.Callback, snapped) end
            end

            local sliderHit = hitbox(trackBg)
            sliderHit.InputBegan:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 then
                    sliding = true
                    updateVal(i.Position.X)
                end
            end)
            UIS.InputChanged:Connect(function(i)
                if sliding and i.UserInputType == Enum.UserInputType.MouseMovement then
                    updateVal(i.Position.X)
                end
            end)
            UIS.InputEnded:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 then
                    sliding = false
                end
            end)

            local ref = {}
            function ref:Set(v)
                vCur = math.clamp(v, vMin, vMax)
                local fp = (vCur-vMin)/(vMax-vMin)
                trackFill.Size = UDim2.new(fp,0,1,0)
                knob.Position  = UDim2.new(fp,-(KNOB/2),0.5,-(KNOB/2))
                valLbl.Text    = tostring(vCur)
                if opts.Callback then task.spawn(opts.Callback, vCur) end
            end
            function ref:Get() return vCur end
            return ref
        end

        -- ════════════════════════════════════
        -- TEXT INPUT
        -- ════════════════════════════════════
        function TabObj:Input(opts)
            opts = opts or {}
            local card = mkCard(scroll, opts, lo())

            -- input frame  (right side, fixed 115 wide)
            local inputFrame = new("Frame", card, {
                Size             = UDim2.new(0, 115, 0, 28),
                Position         = UDim2.new(1, -124, 0.5, -14),
                BackgroundColor3 = T.ElementBG,
                BorderSizePixel  = 0,
                ZIndex           = 4,
            })
            corner(inputFrame, 7)
            local inputStroke = stroke(inputFrame, T.Border, 1)

            local tb = new("TextBox", inputFrame, {
                Size              = UDim2.new(1, -16, 1, 0),
                Position          = UDim2.new(0, 8, 0, 0),
                BackgroundTransparency = 1,
                Text              = opts.Default or "",
                PlaceholderText   = opts.Placeholder or "Type here...",
                PlaceholderColor3 = T.TextMuted,
                Font              = Enum.Font.Gotham,
                TextSize          = 11,
                TextColor3        = T.TextPrimary,
                TextXAlignment    = Enum.TextXAlignment.Left,
                ClearTextOnFocus  = opts.ClearFocus ~= false,
                ZIndex            = 5,
            })

            tb.Focused:Connect(function()
                tween(inputFrame, {BackgroundColor3 = T.ElementHov}, FAST)
                inputStroke.Color     = T.Accent
                inputStroke.Thickness = 1.5
            end)
            tb.FocusLost:Connect(function(enter)
                tween(inputFrame, {BackgroundColor3 = T.ElementBG}, FAST)
                inputStroke.Color     = T.Border
                inputStroke.Thickness = 1
                if opts.Callback then task.spawn(opts.Callback, tb.Text) end
            end)
            if opts.OnChange then
                tb:GetPropertyChangedSignal("Text"):Connect(function()
                    if opts.OnChange then task.spawn(opts.OnChange, tb.Text) end
                end)
            end

            local ref = {}
            function ref:Set(v) tb.Text = v end
            function ref:Get() return tb.Text end
            return ref
        end

        -- ════════════════════════════════════
        -- DROPDOWN
        -- ════════════════════════════════════
        function TabObj:Dropdown(opts)
            opts = opts or {}
            local options  = opts.Options or {}
            local selected = opts.Default or (options[1] or "Select")
            local isOpen   = false

            local card = mkCard(scroll, opts, lo())

            -- dropdown trigger button
            local triggerW = 115
            local trigger = new("TextButton", card, {
                Size             = UDim2.new(0, triggerW, 0, 28),
                Position         = UDim2.new(1, -(triggerW+8), 0.5, -14),
                BackgroundColor3 = T.ElementBG,
                BorderSizePixel  = 0,
                Text             = "",
                ZIndex           = 6,
            })
            corner(trigger, 7)
            stroke(trigger, T.Border, 1)

            -- selected text  (leave 20px right for arrow)
            local selTxt = lbl(trigger, {
                Text  = selected,
                Font  = Enum.Font.Gotham,
                Size  = 11,
                Color = T.TextPrimary,
                WH    = UDim2.new(1,-22,1,0),
                Pos   = UDim2.new(0,10,0,0),
                Z     = 7,
            })

            -- arrow indicator
            local arrow = lbl(trigger, {
                Text  = "▾",
                Font  = Enum.Font.GothamBold,
                Size  = 11,
                Color = T.TextMuted,
                WH    = UDim2.new(0,16,1,0),
                Pos   = UDim2.new(1,-18,0,0),
                XA    = Enum.TextXAlignment.Center,
                Z     = 7,
            })

            -- float list  (parented to sg to escape clipping)
            local listH  = math.min(#options, 6) * 30 + 8
            local dropList = new("Frame", sg, {
                Size             = UDim2.new(0, triggerW, 0, listH),
                BackgroundColor3 = T.CardBG,
                BorderSizePixel  = 0,
                ZIndex           = 50,
                Visible          = false,
            })
            corner(dropList, 9)
            stroke(dropList, T.BorderLight, 1)

            local dropScroll = new("ScrollingFrame", dropList, {
                Size                  = UDim2.new(1,0,1,0),
                BackgroundTransparency = 1,
                BorderSizePixel       = 0,
                ScrollBarThickness    = 2,
                ScrollBarImageColor3  = T.Border,
                CanvasSize            = UDim2.new(0,0,0,0),
                AutomaticCanvasSize   = Enum.AutomaticSize.Y,
                ZIndex                = 51,
            })
            list(dropScroll, 2)
            pad(dropScroll, 4, 4, 4, 4)

            local function buildItems()
                for _, ch in ipairs(dropScroll:GetChildren()) do
                    if ch:IsA("TextButton") then ch:Destroy() end
                end
                for _, opt in ipairs(options) do
                    local item = new("TextButton", dropScroll, {
                        Size             = UDim2.new(1,0,0,28),
                        BackgroundColor3 = T.CardBG,
                        BorderSizePixel  = 0,
                        Text             = "",
                        ZIndex           = 52,
                    })
                    corner(item, 6)
                    -- check mark for selected
                    local checkMark = lbl(item, {
                        Text  = opt == selected and "✓" or "",
                        Font  = Enum.Font.GothamBold,
                        Size  = 11,
                        Color = T.Accent,
                        WH    = UDim2.new(0,14,1,0),
                        Pos   = UDim2.new(1,-20,0,0),
                        XA    = Enum.TextXAlignment.Center,
                        Z     = 53,
                    })
                    lbl(item, {
                        Text  = opt,
                        Font  = Enum.Font.Gotham,
                        Size  = 11,
                        Color = opt == selected and T.Accent or T.TextSecond,
                        WH    = UDim2.new(1,-28,1,0),
                        Pos   = UDim2.new(0,10,0,0),
                        Z     = 53,
                    })
                    item.MouseEnter:Connect(function()
                        tween(item,{BackgroundColor3=T.ElementBG},FAST)
                    end)
                    item.MouseLeave:Connect(function()
                        tween(item,{BackgroundColor3=T.CardBG},FAST)
                    end)
                    item.MouseButton1Click:Connect(function()
                        selected   = opt
                        selTxt.Text = opt
                        isOpen     = false
                        dropList.Visible = false
                        tween(arrow, {Rotation = 0}, FAST)
                        tween(trigger,{BackgroundColor3=T.ElementBG},FAST)
                        buildItems()
                        if opts.Callback then task.spawn(opts.Callback, opt) end
                    end)
                end
            end
            buildItems()

            local function openList()
                local ab = trigger.AbsolutePosition
                local sz = trigger.AbsoluteSize
                dropList.Position = UDim2.new(0, ab.X, 0, ab.Y + sz.Y + 4)
                dropList.Visible  = true
                isOpen = true
                tween(arrow,   {Rotation = 180}, FAST)
                tween(trigger, {BackgroundColor3 = T.ElementHov}, FAST)
            end
            local function closeList()
                dropList.Visible = false
                isOpen = false
                tween(arrow,   {Rotation = 0}, FAST)
                tween(trigger, {BackgroundColor3 = T.ElementBG}, FAST)
            end

            trigger.MouseButton1Click:Connect(function()
                if isOpen then closeList() else openList() end
            end)

            -- global close on outside click
            UIS.InputBegan:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 and isOpen then
                    task.defer(function()
                        if not (i.Target and i.Target:IsDescendantOf(dropList)) then
                            closeList()
                        end
                    end)
                end
            end)

            local ref = {}
            function ref:Set(v)
                selected = v; selTxt.Text = v; buildItems()
                if opts.Callback then task.spawn(opts.Callback, v) end
            end
            function ref:Get() return selected end
            function ref:Refresh(newOpts) options = newOpts; buildItems() end
            return ref
        end

        -- ════════════════════════════════════
        -- KEYBIND
        -- ════════════════════════════════════
        function TabObj:Keybind(opts)
            opts = opts or {}
            local bound   = opts.Default or Enum.KeyCode.Unknown
            local waiting = false
            local card    = mkCard(scroll, opts, lo())

            local keyBtn = new("TextButton", card, {
                Size             = UDim2.new(0, 78, 0, 28),
                Position         = UDim2.new(1, -86, 0.5, -14),
                BackgroundColor3 = T.ElementBG,
                BorderSizePixel  = 0,
                Text             = bound.Name,
                Font             = Enum.Font.GothamBold,
                TextSize         = 11,
                TextColor3       = T.TextAccent,
                ZIndex           = 5,
            })
            corner(keyBtn, 7)
            stroke(keyBtn, T.Border, 1)

            keyBtn.MouseEnter:Connect(function() tween(keyBtn,{BackgroundColor3=T.ElementHov},FAST) end)
            keyBtn.MouseLeave:Connect(function() tween(keyBtn,{BackgroundColor3=T.ElementBG},FAST) end)

            keyBtn.MouseButton1Click:Connect(function()
                waiting = true
                keyBtn.Text       = "..."
                keyBtn.TextColor3 = T.TextMuted
                tween(keyBtn, {BackgroundColor3 = T.ElementHov}, FAST)
            end)

            UIS.InputBegan:Connect(function(i)
                if waiting and i.UserInputType == Enum.UserInputType.Keyboard then
                    bound             = i.KeyCode
                    waiting           = false
                    keyBtn.Text       = i.KeyCode.Name
                    keyBtn.TextColor3 = T.TextAccent
                    tween(keyBtn, {BackgroundColor3 = T.ElementBG}, FAST)
                    if opts.Changed then task.spawn(opts.Changed, bound) end
                elseif not waiting
                    and i.UserInputType == Enum.UserInputType.Keyboard
                    and i.KeyCode == bound then
                    if opts.Callback then task.spawn(opts.Callback) end
                end
            end)

            local ref = {}
            function ref:Get() return bound end
            return ref
        end

        -- ════════════════════════════════════
        -- COLOR PICKER
        -- ════════════════════════════════════
        function TabObj:ColorPicker(opts)
            opts = opts or {}
            local color  = opts.Default or Color3.fromRGB(99, 148, 255)
            local R = math.round(color.R * 255)
            local G = math.round(color.G * 255)
            local B = math.round(color.B * 255)

            local card = mkCard(scroll, opts, lo())

            -- color preview swatch  (30×30, right side)
            local swatch = new("Frame", card, {
                Size             = UDim2.new(0, 30, 0, 30),
                Position         = UDim2.new(1, -40, 0.5, -15),
                BackgroundColor3 = color,
                BorderSizePixel  = 0,
                ZIndex           = 5,
            })
            corner(swatch, 8)
            stroke(swatch, T.BorderLight, 1)

            -- float panel
            local panelW, panelH = 220, 115
            local panel = new("Frame", sg, {
                Size             = UDim2.new(0, panelW, 0, panelH),
                BackgroundColor3 = T.CardBG,
                BorderSizePixel  = 0,
                ZIndex           = 60,
                Visible          = false,
            })
            corner(panel, 10)
            stroke(panel, T.BorderLight, 1)
            pad(panel, 12, 12, 10, 10)

            -- preview square inside panel
            local previewSq = new("Frame", panel, {
                Size             = UDim2.new(0, 28, 0, 28),
                Position         = UDim2.new(1,-38,0,10),
                BackgroundColor3 = color,
                BorderSizePixel  = 0,
                ZIndex           = 61,
            })
            corner(previewSq, 7)

            -- R / G / B mini sliders stacked
            local function mkColorSlider(channel, yOff, initVal)
                lbl(panel, {
                    Text  = channel,
                    Font  = Enum.Font.GothamBold,
                    Size  = 9,
                    Color = T.TextMuted,
                    WH    = UDim2.new(0,10,0,14),
                    Pos   = UDim2.new(0,0,0,yOff),
                    Z     = 62,
                })
                local trk = new("Frame", panel, {
                    Size             = UDim2.new(1,-62,0,5),
                    Position         = UDim2.new(0,14,0,yOff+5),
                    BackgroundColor3 = T.ElementBG,
                    BorderSizePixel  = 0,
                    ZIndex           = 62,
                })
                corner(trk, 999)
                local fill = new("Frame", trk, {
                    Size             = UDim2.new(initVal/255,0,1,0),
                    BackgroundColor3 = T.Accent,
                    BorderSizePixel  = 0,
                    ZIndex           = 63,
                })
                corner(fill, 999)
                local KN = 12
                local kn = new("Frame", trk, {
                    Size             = UDim2.new(0,KN,0,KN),
                    Position         = UDim2.new(initVal/255,-(KN/2),0.5,-(KN/2)),
                    BackgroundColor3 = Color3.new(1,1,1),
                    BorderSizePixel  = 0,
                    ZIndex           = 64,
                })
                corner(kn, 999)
                stroke(kn, T.Accent, 1.5)

                local valN = lbl(panel, {
                    Text  = tostring(initVal),
                    Font  = Enum.Font.GothamBold,
                    Size  = 9,
                    Color = T.TextSecond,
                    WH    = UDim2.new(0,24,0,14),
                    Pos   = UDim2.new(1,-38,0,yOff),
                    XA    = Enum.TextXAlignment.Right,
                    Z     = 62,
                })
                return trk, fill, kn, valN
            end

            local rTrk,rFill,rKn,rN = mkColorSlider("R", 2,  R)
            local gTrk,gFill,gKn,gN = mkColorSlider("G", 36, G)
            local bTrk,bFill,bKn,bN = mkColorSlider("B", 70, B)

            local function refreshColor()
                color = Color3.fromRGB(R, G, B)
                swatch.BackgroundColor3    = color
                previewSq.BackgroundColor3 = color
                if opts.Callback then task.spawn(opts.Callback, color) end
            end

            local function bindSlider(trk, fill, kn, valN, chan)
                local KN = 12
                local drag = false
                local h = hitbox(trk)
                h.ZIndex = 65
                h.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 then
                        drag = true
                    end
                end)
                UIS.InputChanged:Connect(function(i)
                    if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
                        local t = math.clamp((i.Position.X-trk.AbsolutePosition.X)/trk.AbsoluteSize.X,0,1)
                        local v = math.round(t*255)
                        if chan=="R" then R=v elseif chan=="G" then G=v else B=v end
                        fill.Size    = UDim2.new(t,0,1,0)
                        kn.Position  = UDim2.new(t,-(KN/2),0.5,-(KN/2))
                        valN.Text    = tostring(v)
                        refreshColor()
                    end
                end)
                UIS.InputEnded:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 then drag=false end
                end)
            end
            bindSlider(rTrk,rFill,rKn,rN,"R")
            bindSlider(gTrk,gFill,gKn,gN,"G")
            bindSlider(bTrk,bFill,bKn,bN,"B")

            local pickerOpen = false
            local function openPicker()
                local ab = swatch.AbsolutePosition
                local sz = swatch.AbsoluteSize
                panel.Position = UDim2.new(0, ab.X - panelW + sz.X, 0, ab.Y + sz.Y + 6)
                panel.Visible  = true
                pickerOpen     = true
            end
            local function closePicker()
                panel.Visible = false
                pickerOpen    = false
            end

            local swatchBtn = hitbox(swatch, function()
                if pickerOpen then closePicker() else openPicker() end
            end)
            swatchBtn.ZIndex = 6

            UIS.InputBegan:Connect(function(i)
                if pickerOpen and i.UserInputType == Enum.UserInputType.MouseButton1 then
                    task.defer(function()
                        if i.Target and not i.Target:IsDescendantOf(panel) and i.Target ~= swatch then
                            closePicker()
                        end
                    end)
                end
            end)

            local ref = {}
            function ref:Set(c)
                color = c
                R = math.round(c.R*255); G = math.round(c.G*255); B = math.round(c.B*255)
                swatch.BackgroundColor3 = c; previewSq.BackgroundColor3 = c
                local function upd(trk,fill,kn,vN,v)
                    local KN=12; local t=v/255
                    fill.Size=UDim2.new(t,0,1,0); kn.Position=UDim2.new(t,-(KN/2),0.5,-(KN/2))
                    vN.Text=tostring(v)
                end
                upd(rTrk,rFill,rKn,rN,R)
                upd(gTrk,gFill,gKn,gN,G)
                upd(bTrk,bFill,bKn,bN,B)
                if opts.Callback then task.spawn(opts.Callback, c) end
            end
            function ref:Get() return color end
            return ref
        end

        -- ════════════════════════════════════
        -- MULTI-TOGGLE  (button group / radio)
        -- ════════════════════════════════════
        function TabObj:MultiToggle(opts)
            opts = opts or {}
            local choices = opts.Options or {}
            local active  = opts.Default or choices[1]
            local hasDesc = opts.Desc and opts.Desc ~= ""

            local CARD_H = (hasDesc and 58 or 44) + 34   -- extra row for buttons
            local card = new("Frame", scroll, {
                Size             = UDim2.new(1, 0, 0, CARD_H),
                BackgroundColor3 = T.CardBG,
                BorderSizePixel  = 0,
                LayoutOrder      = lo(),
            })
            corner(card, 9)
            card.MouseEnter:Connect(function() tween(card,{BackgroundColor3=T.ElementBG},FAST) end)
            card.MouseLeave:Connect(function() tween(card,{BackgroundColor3=T.CardBG},FAST) end)

            -- icon
            local icoH = new("Frame", card, {
                Size=UDim2.new(0,32,0,32), Position=UDim2.new(0,10,0,8),
                BackgroundColor3=T.ElementBG, BorderSizePixel=0,
            })
            corner(icoH, 8)
            img(icoH, opts.Icon or ICON.settings, T.Accent, {
                Size=UDim2.new(0,16,0,16), Pos=UDim2.new(0.5,-8,0.5,-8), Z=3,
            })

            lbl(card, {
                Text=opts.Label or "Option", Font=Enum.Font.GothamBold, Size=12,
                Color=T.TextPrimary, WH=UDim2.new(1,-55,0,16),
                Pos=UDim2.new(0,50,0,hasDesc and 8 or 6), Z=2,
            })
            if hasDesc then
                lbl(card, {
                    Text=opts.Desc, Font=Enum.Font.Gotham, Size=10,
                    Color=T.TextMuted, WH=UDim2.new(1,-55,0,13),
                    Pos=UDim2.new(0,50,0,25), Z=2,
                })
            end

            -- buttons row
            local btnRow = new("Frame", card, {
                Size=UDim2.new(1,-24,0,28),
                Position=UDim2.new(0,12,0,CARD_H-38),
                BackgroundTransparency=1, BorderSizePixel=0,
            })
            list(btnRow, 4, Enum.FillDirection.Horizontal)

            local btnRefs = {}
            for _, ch in ipairs(choices) do
                local isActive = ch == active
                local b = new("TextButton", btnRow, {
                    Size             = UDim2.new(0, 0, 1, 0),  -- flex via AutomaticSize
                    AutomaticSize    = Enum.AutomaticSize.X,
                    BackgroundColor3 = isActive and T.Accent or T.ElementBG,
                    BorderSizePixel  = 0,
                    Text             = "",
                    ZIndex           = 4,
                })
                corner(b, 6)
                pad(b, 12, 12, 0, 0)
                lbl(b, {
                    Text=ch, Font=Enum.Font.GothamBold, Size=11,
                    Color=isActive and Color3.new(1,1,1) or T.TextSecond,
                    WH=UDim2.new(1,0,1,0), XA=Enum.TextXAlignment.Center, Z=5,
                })
                btnRefs[ch] = b

                b.MouseButton1Click:Connect(function()
                    active = ch
                    for k, btn in pairs(btnRefs) do
                        local on = k == ch
                        tween(btn, {BackgroundColor3 = on and T.Accent or T.ElementBG}, FAST)
                        local tl = btn:FindFirstChildWhichIsA("TextLabel")
                        if tl then tween(tl,{TextColor3 = on and Color3.new(1,1,1) or T.TextSecond}, FAST) end
                    end
                    if opts.Callback then task.spawn(opts.Callback, ch) end
                end)
            end

            local ref = {}
            function ref:Set(v)
                active = v
                for k, btn in pairs(btnRefs) do
                    local on = k==v
                    tween(btn,{BackgroundColor3=on and T.Accent or T.ElementBG},FAST)
                    local tl=btn:FindFirstChildWhichIsA("TextLabel")
                    if tl then tween(tl,{TextColor3=on and Color3.new(1,1,1) or T.TextSecond},FAST) end
                end
                if opts.Callback then task.spawn(opts.Callback,v) end
            end
            function ref:Get() return active end
            return ref
        end

        return TabObj
    end

    -- ── Window-level notify shortcut ─────────
    function Win:Notify(opts) NexusLib:Notify(opts) end

    return Win
end

return NexusLib
