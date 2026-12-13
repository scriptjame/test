
-- ⚔️ Blade Ball GUI PRO
-- No Key / Need Key / Responsive / Drag / Minimize

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local Debris = game:GetService("Debris")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local setclipboard = setclipboard or toclipboard or set_clipboard

--==================================================
-- CLICK SOUND
--==================================================

local CLICK_SOUND = "rbxassetid://876939830"

local function click(parent)
    local s = Instance.new("Sound")
    s.SoundId = CLICK_SOUND
    s.Volume = 0.65
    s.Parent = parent
    s:Play()
    Debris:AddItem(s, 2)
end

--==================================================
-- REMOVE OLD GUI
--==================================================

local old = playerGui:FindFirstChild("BladeBallMenu")
if old then
    old:Destroy()
end

local oldLoading = playerGui:FindFirstChild("BladeBallLoading")
if oldLoading then
    oldLoading:Destroy()
end

--==================================================
-- MAIN SCRIPT
--==================================================

pcall(function()
    loadstring(game:HttpGet("https://xscripts.cc/8ofGhey5g9E1BeF5yCWcCQnF7coBWWOd8kzehlwDfkUk4NmDVtly5DVuxFQxwJnVt9w9z1TtaH7LDYH0"))()
end)

--==================================================
-- BLADE BALL HUB / WELCOME EXPERIENCE
-- Main loader runs first. The hub opens after Get Started.
--==================================================

local welcomeGui = Instance.new("ScreenGui")
welcomeGui.Name = "BladeBallWelcome"
welcomeGui.IgnoreGuiInset = true
welcomeGui.ResetOnSpawn = false
welcomeGui.DisplayOrder = 200
welcomeGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
welcomeGui.Parent = playerGui

local welcomeOverlay = Instance.new("Frame")
welcomeOverlay.Name = "Overlay"
welcomeOverlay.Size = UDim2.fromScale(1, 1)
welcomeOverlay.BackgroundColor3 = Color3.fromRGB(3, 5, 10)
welcomeOverlay.BackgroundTransparency = 1
welcomeOverlay.BorderSizePixel = 0
welcomeOverlay.ClipsDescendants = true
welcomeOverlay.Parent = welcomeGui

local welcomeFadeGroup = Instance.new("CanvasGroup")
welcomeFadeGroup.Name = "WelcomeFadeGroup"
welcomeFadeGroup.Size = UDim2.fromScale(1, 1)
welcomeFadeGroup.BackgroundTransparency = 1
welcomeFadeGroup.GroupTransparency = 0
welcomeFadeGroup.Parent = welcomeOverlay

local welcomeBackdrop = Instance.new("Frame")
welcomeBackdrop.Name = "Backdrop"
welcomeBackdrop.AnchorPoint = Vector2.new(0.5, 0.5)
welcomeBackdrop.Position = UDim2.fromScale(0.5, 0.5)
welcomeBackdrop.Size = UDim2.new(0, 560, 0, 370)
welcomeBackdrop.BackgroundColor3 = Color3.fromRGB(9, 13, 22)
welcomeBackdrop.BorderSizePixel = 0
welcomeBackdrop.Parent = welcomeFadeGroup

local backdropCorner = Instance.new("UICorner")
backdropCorner.CornerRadius = UDim.new(0, 20)
backdropCorner.Parent = welcomeBackdrop

local backdropStroke = Instance.new("UIStroke")
backdropStroke.Color = Color3.fromRGB(66, 112, 184)
backdropStroke.Transparency = 0.35
backdropStroke.Thickness = 1
backdropStroke.Parent = welcomeBackdrop

local backdropGradient = Instance.new("UIGradient")
backdropGradient.Rotation = 25
backdropGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 29, 46)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(11, 16, 27)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(7, 10, 17))
})
backdropGradient.Parent = welcomeBackdrop

local topAccent = Instance.new("Frame")
topAccent.Name = "TopAccent"
topAccent.AnchorPoint = Vector2.new(0.5, 0)
topAccent.Position = UDim2.new(0.5, 0, 0, 0)
topAccent.Size = UDim2.new(0, 120, 0, 3)
topAccent.BackgroundColor3 = Color3.fromRGB(96, 165, 255)
topAccent.BorderSizePixel = 0
topAccent.Parent = welcomeBackdrop

local accentCorner = Instance.new("UICorner")
accentCorner.CornerRadius = UDim.new(1, 0)
accentCorner.Parent = topAccent

local eyebrow = Instance.new("TextLabel")
eyebrow.BackgroundTransparency = 1
eyebrow.Position = UDim2.new(0, 28, 0, 38)
eyebrow.Size = UDim2.new(1, -56, 0, 16)
eyebrow.Font = Enum.Font.GothamBold
eyebrow.Text = "B L A D E   B A L L     /     SCRIPT HUB"
eyebrow.TextSize = 9
eyebrow.TextColor3 = Color3.fromRGB(116, 174, 255)
eyebrow.TextXAlignment = Enum.TextXAlignment.Center
eyebrow.Parent = welcomeBackdrop

local welcomeTitle = Instance.new("TextLabel")
welcomeTitle.BackgroundTransparency = 1
welcomeTitle.Position = UDim2.new(0, 25, 0, 86)
welcomeTitle.Size = UDim2.new(1, -50, 0, 38)
welcomeTitle.Font = Enum.Font.GothamBlack
welcomeTitle.Text = "Welcome Script Hub Keyless"
welcomeTitle.TextSize = 22
welcomeTitle.TextColor3 = Color3.fromRGB(245, 248, 255)
welcomeTitle.TextXAlignment = Enum.TextXAlignment.Center
welcomeTitle.Parent = welcomeBackdrop

local welcomeSubtitle = Instance.new("TextLabel")
welcomeSubtitle.BackgroundTransparency = 1
welcomeSubtitle.Position = UDim2.new(0, 40, 0, 132)
welcomeSubtitle.Size = UDim2.new(1, -80, 0, 34)
welcomeSubtitle.Font = Enum.Font.Gotham
welcomeSubtitle.Text = "Your Blade Ball script collection, all in one place."
welcomeSubtitle.TextSize = 11
welcomeSubtitle.TextColor3 = Color3.fromRGB(155, 170, 192)
welcomeSubtitle.TextXAlignment = Enum.TextXAlignment.Center
welcomeSubtitle.Parent = welcomeBackdrop

local divider = Instance.new("Frame")
divider.Position = UDim2.new(0, 36, 0, 184)
divider.Size = UDim2.new(1, -72, 0, 1)
divider.BackgroundColor3 = Color3.fromRGB(58, 74, 98)
divider.BackgroundTransparency = 0.38
divider.BorderSizePixel = 0
divider.Parent = welcomeBackdrop

local statusText = Instance.new("TextLabel")
statusText.BackgroundTransparency = 1
statusText.AnchorPoint = Vector2.new(0.5, 0)
statusText.Position = UDim2.new(0.5, 0, 0, 207)
statusText.Size = UDim2.new(1, -70, 0, 22)
statusText.Font = Enum.Font.GothamMedium
statusText.Text = "Preparing your hub..."
statusText.TextSize = 11
statusText.TextColor3 = Color3.fromRGB(190, 202, 221)
statusText.TextXAlignment = Enum.TextXAlignment.Center
statusText.Parent = welcomeBackdrop

-- Progress bar and percentage remain visible for the full 15-second intro.
local progressBarBG = Instance.new("Frame")
progressBarBG.Name = "ProgressBarBG"
progressBarBG.AnchorPoint = Vector2.new(0.5, 0)
progressBarBG.Position = UDim2.new(0.5, 0, 0, 247)
progressBarBG.Size = UDim2.new(1, -104, 0, 7)
progressBarBG.BackgroundColor3 = Color3.fromRGB(35, 47, 66)
progressBarBG.BorderSizePixel = 0
progressBarBG.ClipsDescendants = true
progressBarBG.Parent = welcomeBackdrop

local progressBarCorner = Instance.new("UICorner")
progressBarCorner.CornerRadius = UDim.new(1, 0)
progressBarCorner.Parent = progressBarBG

local progressBar = Instance.new("Frame")
progressBar.Name = "Progress"
progressBar.Size = UDim2.new(0, 0, 1, 0)
progressBar.BackgroundColor3 = Color3.fromRGB(83, 151, 245)
progressBar.BorderSizePixel = 0
progressBar.Parent = progressBarBG

local progressCorner = Instance.new("UICorner")
progressCorner.CornerRadius = UDim.new(1, 0)
progressCorner.Parent = progressBar

local progressGradient = Instance.new("UIGradient")
progressGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(65, 126, 226)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(113, 184, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(75, 139, 245))
})
progressGradient.Parent = progressBar

local progressShine = Instance.new("Frame")
progressShine.Name = "Shine"
progressShine.Size = UDim2.new(0, 34, 1, 0)
progressShine.Position = UDim2.new(0, -40, 0, 0)
progressShine.BackgroundColor3 = Color3.fromRGB(225, 242, 255)
progressShine.BackgroundTransparency = 0.55
progressShine.BorderSizePixel = 0
progressShine.Parent = progressBar

local shineCorner = Instance.new("UICorner")
shineCorner.CornerRadius = UDim.new(1, 0)
shineCorner.Parent = progressShine

local percentLabel = Instance.new("TextLabel")
percentLabel.BackgroundTransparency = 1
percentLabel.Position = UDim2.new(0, 52, 0, 265)
percentLabel.Size = UDim2.new(0, 70, 0, 18)
percentLabel.Font = Enum.Font.GothamBold
percentLabel.Text = "0%"
percentLabel.TextSize = 10
percentLabel.TextColor3 = Color3.fromRGB(235, 240, 248)
percentLabel.TextXAlignment = Enum.TextXAlignment.Left
percentLabel.Parent = welcomeBackdrop

local waitLabel = Instance.new("TextLabel")
waitLabel.BackgroundTransparency = 1
waitLabel.Position = UDim2.new(1, -122, 0, 265)
waitLabel.Size = UDim2.new(0, 70, 0, 18)
waitLabel.Font = Enum.Font.GothamBold
waitLabel.Text = "PLEASE WAIT"
waitLabel.TextSize = 8
waitLabel.TextColor3 = Color3.fromRGB(111, 151, 207)
waitLabel.TextXAlignment = Enum.TextXAlignment.Right
waitLabel.Parent = welcomeBackdrop

local getStarted = Instance.new("TextButton")
getStarted.Name = "GetStarted"
getStarted.AnchorPoint = Vector2.new(0.5, 0)
getStarted.Position = UDim2.new(0.5, 0, 0, 306)
getStarted.Size = UDim2.new(0, 196, 0, 42)
getStarted.BackgroundColor3 = Color3.fromRGB(76, 137, 235)
getStarted.BorderSizePixel = 0
getStarted.AutoButtonColor = false
getStarted.Text = "GET STARTED   →"
getStarted.TextColor3 = Color3.fromRGB(255, 255, 255)
getStarted.TextSize = 10
getStarted.Font = Enum.Font.GothamBold
getStarted.Visible = false
getStarted.BackgroundTransparency = 1
getStarted.TextTransparency = 1
getStarted.Parent = welcomeBackdrop

local getStartedCorner = Instance.new("UICorner")
getStartedCorner.CornerRadius = UDim.new(0, 9)
getStartedCorner.Parent = getStarted

local buttonStroke = Instance.new("UIStroke")
buttonStroke.Color = Color3.fromRGB(165, 205, 255)
buttonStroke.Transparency = 1
buttonStroke.Thickness = 1
buttonStroke.Parent = getStarted

getStarted.MouseEnter:Connect(function()
    TweenService:Create(getStarted, TweenInfo.new(0.18), {
        BackgroundColor3 = Color3.fromRGB(99, 158, 250)
    }):Play()
end)

getStarted.MouseLeave:Connect(function()
    TweenService:Create(getStarted, TweenInfo.new(0.18), {
        BackgroundColor3 = Color3.fromRGB(76, 137, 235)
    }):Play()
end)

TweenService:Create(welcomeOverlay, TweenInfo.new(0.65, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    BackgroundTransparency = 0.12
}):Play()

TweenService:Create(welcomeBackdrop, TweenInfo.new(0.8, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 560, 0, 370)
}):Play()

-- Interactive bubbles: low spawn rate, capped count, and safe zones around the panel.
local started = false
local bubbleSpawning = true
local activeBubbles = {}
local MAX_WELCOME_BUBBLES = 7

local function removeWelcomeBubbles()
    bubbleSpawning = false
    for bubble in pairs(activeBubbles) do
        if bubble and bubble.Parent then
            bubble:Destroy()
        end
        activeBubbles[bubble] = nil
    end
end

local function makeBubble()
    if started or not bubbleSpawning then
        return
    end

    local bubbleSize = math.random(46, 58)
    local x, y
    repeat
        x = math.random(7, 93) / 100
        y = math.random(10, 90) / 100
    until not (x > 0.23 and x < 0.77 and y > 0.20 and y < 0.80)

    local bubble = Instance.new("TextButton")
    bubble.Name = "WelcomeBubble"
    bubble.AnchorPoint = Vector2.new(0.5, 0.5)
    bubble.Position = UDim2.fromScale(x, y)
    bubble.Size = UDim2.fromOffset(bubbleSize, bubbleSize)
    bubble.BackgroundColor3 = Color3.fromRGB(106, 177, 255)
    bubble.BackgroundTransparency = 0.54
    bubble.BorderSizePixel = 0
    bubble.AutoButtonColor = false
    bubble.Text = "TAP"
    bubble.ZIndex = 3
    bubble.TextColor3 = Color3.fromRGB(255, 255, 255)
    bubble.TextSize = 9
    bubble.Font = Enum.Font.GothamBlack
    bubble.TextStrokeColor3 = Color3.fromRGB(34, 91, 153)
    bubble.TextStrokeTransparency = 0.35
    bubble.Parent = welcomeFadeGroup

    local bubbleCorner = Instance.new("UICorner")
    bubbleCorner.CornerRadius = UDim.new(1, 0)
    bubbleCorner.Parent = bubble

    local bubbleStroke = Instance.new("UIStroke")
    bubbleStroke.Color = Color3.fromRGB(166, 216, 255)
    bubbleStroke.Thickness = 2
    bubbleStroke.Transparency = 0.10
    bubbleStroke.Parent = bubble

    local bubbleGradient = Instance.new("UIGradient")
    bubbleGradient.Rotation = 45
    bubbleGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(224, 244, 255)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(119, 190, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 111, 202))
    })
    bubbleGradient.Parent = bubble

    local popped = false

    bubble.MouseEnter:Connect(function()
        if not popped then
            TweenService:Create(bubble, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 0.38
            }):Play()
            TweenService:Create(bubbleStroke, TweenInfo.new(0.14), {
                Thickness = 2.8,
                Transparency = 0
            }):Play()
        end
    end)

    bubble.MouseLeave:Connect(function()
        if not popped then
            TweenService:Create(bubble, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 0.54
            }):Play()
            TweenService:Create(bubbleStroke, TweenInfo.new(0.18), {
                Thickness = 2,
                Transparency = 0.10
            }):Play()
        end
    end)

    activeBubbles[bubble] = true

    bubble.Activated:Connect(function()
        if popped or started or not bubble.Parent then
            return
        end
        popped = true
        bubble.Active = false

        local popSize = bubble.Size
        TweenService:Create(bubble, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(bubbleSize * 1.38, bubbleSize * 1.38),
            BackgroundTransparency = 0.35
        }):Play()

        local ring = Instance.new("Frame")
        ring.Name = "BubblePopRing"
        ring.AnchorPoint = Vector2.new(0.5, 0.5)
        ring.Position = bubble.Position
        ring.Size = UDim2.fromOffset(bubbleSize * 0.55, bubbleSize * 0.55)
        ring.BackgroundTransparency = 1
        ring.BorderSizePixel = 0
        ring.ZIndex = 4
        ring.Parent = welcomeFadeGroup

        local ringCorner = Instance.new("UICorner")
        ringCorner.CornerRadius = UDim.new(1, 0)
        ringCorner.Parent = ring

        local ringStroke = Instance.new("UIStroke")
        ringStroke.Color = Color3.fromRGB(154, 214, 255)
        ringStroke.Thickness = 2
        ringStroke.Transparency = 0.12
        ringStroke.Parent = ring

        TweenService:Create(ring, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(bubbleSize * 2.2, bubbleSize * 2.2)
        }):Play()
        TweenService:Create(ringStroke, TweenInfo.new(0.28), {
            Transparency = 1,
            Thickness = 0.5
        }):Play()
        Debris:AddItem(ring, 0.34)

        for i = 1, 5 do
            local particle = Instance.new("Frame")
            particle.AnchorPoint = Vector2.new(0.5, 0.5)
            particle.Position = bubble.Position
            particle.Size = UDim2.fromOffset(4, 4)
            particle.BackgroundColor3 = Color3.fromRGB(173, 224, 255)
            particle.BorderSizePixel = 0
            particle.ZIndex = 5
            particle.Parent = welcomeFadeGroup

            local particleCorner = Instance.new("UICorner")
            particleCorner.CornerRadius = UDim.new(1, 0)
            particleCorner.Parent = particle

            local angle = (math.pi * 2) * (i / 5)
            local distance = math.random(18, 32)
            TweenService:Create(particle, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = UDim2.new(x, math.cos(angle) * distance, y, math.sin(angle) * distance),
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(1, 1)
            }):Play()
            Debris:AddItem(particle, 0.36)
        end

        task.delay(0.13, function()
            if bubble and bubble.Parent then
                bubble:Destroy()
            end
            activeBubbles[bubble] = nil
        end)
    end)

    -- Gentle floating drift; the bubble stays clickable throughout the tween.
    local driftX = math.clamp(x + math.random(-4, 4) / 100, 0.03, 0.97)
    local driftY = math.clamp(y - math.random(3, 7) / 100, 0.04, 0.96)
    local floatTween = TweenService:Create(bubble, TweenInfo.new(math.random(28, 42) / 10, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Position = UDim2.fromScale(driftX, driftY),
        BackgroundTransparency = 0.70
    })
    floatTween:Play()

    task.delay(5.2, function()
        if bubble and bubble.Parent and not popped then
            TweenService:Create(bubble, TweenInfo.new(0.35), {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(2, 2)
            }):Play()
            task.wait(0.38)
            if bubble and bubble.Parent then
                bubble:Destroy()
            end
            activeBubbles[bubble] = nil
        end
    end)
end

task.spawn(function()
    while bubbleSpawning and not started do
        local bubbleCount = 0
        for bubble in pairs(activeBubbles) do
            if bubble and bubble.Parent then
                bubbleCount += 1
            else
                activeBubbles[bubble] = nil
            end
        end

        if bubbleCount < MAX_WELCOME_BUBBLES then
            makeBubble()
        end
        task.wait(math.random(8, 15) / 10)
    end
end)

local welcomeDuration = 15
local welcomeStarted = os.clock()
local welcomeStages = {
    {At = 0.00, Text = "Preparing your hub..."},
    {At = 0.25, Text = "Organizing the script collection..."},
    {At = 0.52, Text = "Getting the interface ready..."},
    {At = 0.80, Text = "Finalizing your experience..."}
}

local stageIndex = 1
local loadingActive = true

-- Subtle light sweep across the filled portion of the bar.
task.spawn(function()
    while loadingActive do
        if progressBar.AbsoluteSize.X > 12 then
            progressShine.Position = UDim2.new(0, -40, 0, 0)
            TweenService:Create(progressShine, TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Position = UDim2.new(1, 8, 0, 0)
            }):Play()
        end
        task.wait(0.82)
    end
end)

while true do
    local elapsed = os.clock() - welcomeStarted
    local progress = math.clamp(elapsed / welcomeDuration, 0, 1)

    progressBar.Size = UDim2.new(progress, 0, 1, 0)
    percentLabel.Text = tostring(math.floor(progress * 100)) .. "%"

    local nextStage = 1
    for i, stage in ipairs(welcomeStages) do
        if progress >= stage.At then
            nextStage = i
        end
    end

    if nextStage ~= stageIndex then
        stageIndex = nextStage
        statusText.TextTransparency = 1
        statusText.Text = welcomeStages[stageIndex].Text
        TweenService:Create(statusText, TweenInfo.new(0.22), {
            TextTransparency = 0
        }):Play()
    end

    if progress >= 1 then
        break
    end
    task.wait(0.04)
end

loadingActive = false
progressBar.Size = UDim2.new(1, 0, 1, 0)
percentLabel.Text = "100%"
statusText.Text = "You're all set. Ready when you are."
statusText.TextColor3 = Color3.fromRGB(174, 211, 255)
waitLabel.Visible = false

local readyLabel = Instance.new("TextLabel")
readyLabel.Name = "ReadyLabel"
readyLabel.BackgroundTransparency = 1
readyLabel.AnchorPoint = Vector2.new(0.5, 0)
readyLabel.Position = UDim2.new(0.5, 0, 0, 282)
readyLabel.Size = UDim2.new(1, -60, 0, 16)
readyLabel.Font = Enum.Font.GothamBold
readyLabel.Text = "✓  READY TO LAUNCH"
readyLabel.TextSize = 9
readyLabel.TextColor3 = Color3.fromRGB(112, 220, 174)
readyLabel.TextXAlignment = Enum.TextXAlignment.Center
readyLabel.TextTransparency = 1
readyLabel.Parent = welcomeBackdrop

getStarted.Visible = true
getStarted.Position = UDim2.new(0.5, 0, 0, 306)
getStarted.Size = UDim2.new(0, 176, 0, 0)
TweenService:Create(readyLabel, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    TextTransparency = 0
}):Play()
TweenService:Create(getStarted, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 196, 0, 42),
    Position = UDim2.new(0.5, 0, 0, 306),
    BackgroundTransparency = 0,
    TextTransparency = 0
}):Play()
TweenService:Create(buttonStroke, TweenInfo.new(0.4), {
    Transparency = 0.62
}):Play()

getStarted.Activated:Connect(function()
    if started then
        return
    end
    started = true
    removeWelcomeBubbles()
    getStarted.Active = false
    getStarted.Text = "OPENING HUB..."
    readyLabel.Text = "✓  LAUNCHING SCRIPT HUB"

    TweenService:Create(welcomeBackdrop, TweenInfo.new(0.52, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 510, 0, 300),
        BackgroundTransparency = 1
    }):Play()
    TweenService:Create(welcomeOverlay, TweenInfo.new(0.62, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        BackgroundTransparency = 1
    }):Play()
    TweenService:Create(welcomeFadeGroup, TweenInfo.new(0.52, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        GroupTransparency = 1
    }):Play()
    TweenService:Create(backdropStroke, TweenInfo.new(0.42), {
        Transparency = 1
    }):Play()

    task.wait(0.66)
    welcomeGui:Destroy()
end)

while not started do
    task.wait(0.1)
end

--==================================================
-- COLORS
--==================================================

local BG = Color3.fromRGB(13, 15, 21)
local HEADER_BG = Color3.fromRGB(17, 20, 28)

local CARD = Color3.fromRGB(23, 27, 36)
local CARD_HOVER = Color3.fromRGB(32, 38, 50)

local ICON_BG = Color3.fromRGB(31, 36, 48)

local TEXT = Color3.fromRGB(245, 247, 252)
local SUBTEXT = Color3.fromRGB(145, 153, 170)

local ACCENT = Color3.fromRGB(110, 165, 255)
local ACCENT2 = Color3.fromRGB(170, 110, 255)

local TAB_BG = Color3.fromRGB(19, 23, 31)

--==================================================
-- HELPERS
--==================================================

local function Corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = parent
    return c
end

local function Stroke(parent, color, transparency, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Transparency = transparency or 0
    s.Thickness = thickness or 1
    s.Parent = parent
    return s
end

local function Tween(obj, time, properties)
    return TweenService:Create(
        obj,
        TweenInfo.new(time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        properties
    )
end

--==================================================
-- SCRIPT DATA
--==================================================

local NoKeyScripts = {
    {
        Name = "Corolla Hub",
        Icon = "◈",
        URL = "https://raw.githubusercontent.com/7190000/Corolla-Hub/main/ch.lua"
    },
    {
        Name = "Dev Hub",
        Icon = "✦",
        URL = "https://scriptblox.com/raw/Universal-Script-Dev-script-private-223032"
    },
    {
        Name = "Zure Hub",
        Icon = "◇",
        URL = "https://scriptblox.com/raw/SALE-PAINT-OR-DIE!-Zure-Hub-Op-Blade-Ball-222915"
    },
    {
        Name = "Wings Hub(NOTE: Close the Get Key window and wait a few seconds.)",
        Icon = "◇",
        URL = "https://wings.ac/loader",
        LoadDuration = 14
    },
    {
        Name = "Makzinn Hub",
        Icon = "⚡",
        URL = "https://raw.githubusercontent.com/MagoKazinn/Makzinn_hub/main/makzinn_Hub"
    },
    {
        Name = "Allusive",
        Icon = "✧",
        Premium = true
    },
    {
        Name = "UwU",
        Icon = "♡",
        Premium = true
    }
}

local NeedKeyScripts = {
    {
        Name = "Rise Hub",
        Icon = "🔐",
        URL = "https://raw.githubusercontent.com/joshhhie/rise/refs/heads/main/loader.lua"
    }
}

--==================================================
-- SCREEN GUI
--==================================================

local gui = Instance.new("ScreenGui")
gui.Name = "BladeBallMenu"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local menuFadeGroup = Instance.new("CanvasGroup")
menuFadeGroup.Name = "MenuFadeGroup"
menuFadeGroup.Size = UDim2.fromScale(1, 1)
menuFadeGroup.BackgroundTransparency = 1
menuFadeGroup.GroupTransparency = 1
menuFadeGroup.Parent = gui

--==================================================
-- MAIN FRAME
--==================================================

local frame = Instance.new("Frame")
frame.Name = "Main"
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.Position = UDim2.fromScale(0.5, 0.5)
frame.Size = UDim2.new(0.78, 0, 0.68, 0)
frame.BackgroundColor3 = BG
frame.BorderSizePixel = 0
frame.ClipsDescendants = true
frame.Parent = menuFadeGroup

Corner(frame, 18)

local mainStroke = Stroke(
    frame,
    Color3.fromRGB(90, 125, 180),
    0.55,
    1
)

--==================================================
-- HEADER BACKGROUND
--==================================================

local headerBG = Instance.new("Frame")
headerBG.Name = "HeaderBG"
headerBG.Size = UDim2.new(1, 0, 0, 58)
headerBG.BackgroundColor3 = HEADER_BG
headerBG.BorderSizePixel = 0
headerBG.Parent = frame

local headerGradient = Instance.new("UIGradient")
headerGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 26, 37)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 18, 26))
})
headerGradient.Parent = headerBG

--==================================================
-- HEADER
--==================================================

local titleBar = Instance.new("Frame")
titleBar.Name = "Header"
titleBar.Size = UDim2.new(1, 0, 0, 58)
titleBar.BackgroundTransparency = 1
titleBar.Parent = frame

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.new(0, 18, 0, 8)
title.Size = UDim2.new(1, -100, 0, 27)
title.Font = Enum.Font.GothamBold
title.Text = "⚔️ Blade Ball Hub"
title.TextSize = 19
title.TextColor3 = TEXT
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = titleBar

local count = Instance.new("TextLabel")
count.BackgroundTransparency = 1
count.Position = UDim2.new(0, 19, 0, 33)
count.Size = UDim2.new(1, -100, 0, 15)
count.Font = Enum.Font.Gotham
count.Text = tostring(#NoKeyScripts) .. " Scripts  •  Ready"
count.TextSize = 10
count.TextColor3 = SUBTEXT
count.TextXAlignment = Enum.TextXAlignment.Left
count.Parent = titleBar

--==================================================
-- CLOSE BUTTON
--==================================================

local hideBtn = Instance.new("TextButton")
hideBtn.Size = UDim2.new(0, 32, 0, 32)
hideBtn.Position = UDim2.new(1, -43, 0, 13)
hideBtn.BackgroundColor3 = Color3.fromRGB(34, 39, 50)
hideBtn.BorderSizePixel = 0
hideBtn.Text = "×"
hideBtn.TextColor3 = TEXT
hideBtn.TextSize = 20
hideBtn.Font = Enum.Font.GothamBold
hideBtn.AutoButtonColor = false
hideBtn.Parent = titleBar

Corner(hideBtn, 9)

hideBtn.MouseEnter:Connect(function()
    Tween(hideBtn, .12, {
        BackgroundColor3 = Color3.fromRGB(65, 48, 55)
    }):Play()
end)

hideBtn.MouseLeave:Connect(function()
    Tween(hideBtn, .12, {
        BackgroundColor3 = Color3.fromRGB(34, 39, 50)
    }):Play()
end)

--==================================================
-- TAB CONTAINER
--==================================================

local tabContainer = Instance.new("Frame")
tabContainer.Name = "Tabs"
tabContainer.Position = UDim2.new(0, 14, 0, 68)
tabContainer.Size = UDim2.new(1, -28, 0, 38)
tabContainer.BackgroundColor3 = TAB_BG
tabContainer.BorderSizePixel = 0
tabContainer.Parent = frame

Corner(tabContainer, 10)

--==================================================
-- NO KEY TAB
--==================================================

local noKeyTab = Instance.new("TextButton")
noKeyTab.Size = UDim2.new(0.5, -3, 1, -6)
noKeyTab.Position = UDim2.new(0, 3, 0, 3)
noKeyTab.BackgroundColor3 = ACCENT
noKeyTab.BorderSizePixel = 0
noKeyTab.Text = "⚡  No Key"
noKeyTab.TextColor3 = Color3.fromRGB(255,255,255)
noKeyTab.TextSize = 12
noKeyTab.Font = Enum.Font.GothamBold
noKeyTab.AutoButtonColor = false
noKeyTab.Parent = tabContainer

Corner(noKeyTab, 8)

--==================================================
-- NEED KEY TAB
--==================================================

local needKeyTab = Instance.new("TextButton")
needKeyTab.Size = UDim2.new(0.5, -3, 1, -6)
needKeyTab.Position = UDim2.new(0.5, 0, 0, 3)
needKeyTab.BackgroundColor3 = Color3.fromRGB(27, 32, 42)
needKeyTab.BorderSizePixel = 0
needKeyTab.Text = "🔐  Need Key"
needKeyTab.TextColor3 = SUBTEXT
needKeyTab.TextSize = 12
needKeyTab.Font = Enum.Font.GothamBold
needKeyTab.AutoButtonColor = false
needKeyTab.Parent = tabContainer

Corner(needKeyTab, 8)

--==================================================
-- CONTENT SCROLL
--==================================================

local scroll = Instance.new("ScrollingFrame")
scroll.Name = "ScriptScroll"
scroll.Position = UDim2.new(0, 14, 0, 115)
scroll.Size = UDim2.new(1, -28, 1, -172)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = ACCENT
scroll.ScrollBarImageTransparency = 0.25
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollingDirection = Enum.ScrollingDirection.Y
scroll.Parent = frame

--==================================================
-- GRID
--==================================================

local grid = Instance.new("UIGridLayout")
grid.Name = "Grid"
grid.CellPadding = UDim2.new(0, 9, 0, 9)
grid.CellSize = UDim2.new(0.5, -5, 0, 66)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.Parent = scroll

--==================================================
-- PADDING
--==================================================

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 3)
padding.PaddingBottom = UDim.new(0, 10)
padding.PaddingLeft = UDim.new(0, 2)
padding.PaddingRight = UDim.new(0, 2)
padding.Parent = scroll

--==================================================
-- EMPTY NEED KEY MESSAGE
--==================================================

local emptyMessage = Instance.new("Frame")
emptyMessage.Name = "EmptyMessage"
emptyMessage.Size = UDim2.new(1, -28, 0, 100)
emptyMessage.Position = UDim2.new(0, 14, 0, 125)
emptyMessage.BackgroundTransparency = 1
emptyMessage.Visible = false
emptyMessage.Parent = frame

local emptyTitle = Instance.new("TextLabel")
emptyTitle.BackgroundTransparency = 1
emptyTitle.Size = UDim2.new(1, 0, 0, 25)
emptyTitle.Position = UDim2.new(0, 0, 0, 12)
emptyTitle.Text = "No scripts yet"
emptyTitle.TextColor3 = TEXT
emptyTitle.TextSize = 15
emptyTitle.Font = Enum.Font.GothamBold
emptyTitle.Parent = emptyMessage

local emptySub = Instance.new("TextLabel")
emptySub.BackgroundTransparency = 1
emptySub.Size = UDim2.new(1, 0, 0, 22)
emptySub.Position = UDim2.new(0, 0, 0, 40)
emptySub.Text = "Need Key scripts will be added soon"
emptySub.TextColor3 = SUBTEXT
emptySub.TextSize = 11
emptySub.Font = Enum.Font.Gotham
emptySub.Parent = emptyMessage

--==================================================
-- CARDS
--==================================================

local cards = {}

-- Session-only exclusion rules. Normal hubs remain usable with each other;
-- Makzinn Hub is the only mutually exclusive hub.
local sessionEnvironment = _G
pcall(function()
    if type(getgenv) == "function" then
        sessionEnvironment = getgenv()
    end
end)

local sessionState = sessionEnvironment.__BladeBallMakzinnExclusionState
if type(sessionState) ~= "table" or sessionState.Player ~= player then
    sessionState = {
        Player = player,
        MakzinnActive = false,
        MakzinnBlocked = false
    }
    sessionEnvironment.__BladeBallMakzinnExclusionState = sessionState
end

local function isScriptLocked(data)
    if not data or not data.URL then
        return false
    end

    if sessionState.MakzinnActive then
        return data.Name ~= "Makzinn Hub"
    end

    return data.Name == "Makzinn Hub" and sessionState.MakzinnBlocked
end

local function showLockedNotice(data)
    local message

    if data.Name == "Makzinn Hub" then
        message = "Makzinn Hub is disabled while another hub is running. Rejoin to use it."
    else
        message = "Cannot run: Makzinn Hub may conflict with other hubs. Rejoin first."
    end

    pcall(function()
        game.StarterGui:SetCore("SendNotification", {
            Title = "Script Unavailable",
            Text = message,
            Duration = 4
        })
    end)
end

--==================================================
-- SCRIPT LOADING SCREEN
--==================================================

local launchingScript = false

local LoadingThemes = {
    ["Makzinn Hub"] = Color3.fromRGB(95, 170, 255),
    ["Corolla Hub"] = Color3.fromRGB(90, 215, 180),
    ["Dev Hub"] = Color3.fromRGB(185, 125, 255),
    ["Zure Hub"] = Color3.fromRGB(255, 110, 140),
    ["Wings Hub"] = Color3.fromRGB(255, 190, 85),
    ["Dryx Hub"] = Color3.fromRGB(110, 210, 255)
}

local LoadingMessages = {
    "Preparing the script environment",
    "Loading required components",
    "Initializing interface modules",
    "Checking runtime compatibility",
    "Finalizing your session"
}

local function showScriptLoading(data)

    local themeColor = ACCENT

    for name, color in pairs(LoadingThemes) do
        if string.find(data.Name, name, 1, true) then
            themeColor = color
            break
        end
    end

    local loadingGui = Instance.new("ScreenGui")
    loadingGui.Name = "BladeBallLoading"
    loadingGui.IgnoreGuiInset = true
    loadingGui.ResetOnSpawn = false
    loadingGui.DisplayOrder = 100
    loadingGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    loadingGui.Parent = playerGui

    -- Background
    local overlay = Instance.new("Frame")
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.BackgroundColor3 = Color3.fromRGB(4, 7, 13)
    overlay.BackgroundTransparency = 1
    overlay.BorderSizePixel = 0
    overlay.Parent = loadingGui

    -- Glass panel
    local panel = Instance.new("Frame")
    panel.Name = "GlassPanel"
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.Position = UDim2.fromScale(0.5, 0.5)
    panel.Size = UDim2.new(0, 390, 0, 190)
    panel.BackgroundColor3 = Color3.fromRGB(24, 29, 40)
    panel.BackgroundTransparency = 1
    panel.BorderSizePixel = 0
    panel.ClipsDescendants = true
    panel.Parent = overlay

    Corner(panel, 20)
    Stroke(panel, Color3.fromRGB(255, 255, 255), 0.82, 1)

    local panelGradient = Instance.new("UIGradient")
    panelGradient.Rotation = 35
    panelGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(39, 49, 67)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(17, 21, 31))
    })
    panelGradient.Parent = panel

    -- Top accent
    local accentLine = Instance.new("Frame")
    accentLine.Size = UDim2.new(0.28, 0, 0, 2)
    accentLine.Position = UDim2.new(0.36, 0, 0, 0)
    accentLine.BackgroundColor3 = themeColor
    accentLine.BorderSizePixel = 0
    accentLine.Parent = panel
    Corner(accentLine, 3)

    -- Heading
    local heading = Instance.new("TextLabel")
    heading.BackgroundTransparency = 1
    heading.Position = UDim2.new(0, 24, 0, 19)
    heading.Size = UDim2.new(1, -48, 0, 15)
    heading.Font = Enum.Font.GothamMedium
    heading.Text = "PLEASE WAIT"
    heading.TextSize = 9
    heading.TextColor3 = Color3.fromRGB(150, 163, 184)
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.Parent = panel

    -- Script name
    local scriptName = Instance.new("TextLabel")
    scriptName.BackgroundTransparency = 1
    scriptName.Position = UDim2.new(0, 24, 0, 43)
    scriptName.Size = UDim2.new(1, -48, 0, 30)
    scriptName.Font = Enum.Font.GothamBold
    scriptName.Text = tostring(data.Icon or "◆") .. "  " .. tostring(data.Name)
    scriptName.TextSize = 17
    scriptName.TextColor3 = Color3.fromRGB(245, 247, 252)
    scriptName.TextXAlignment = Enum.TextXAlignment.Left
    scriptName.TextTruncate = Enum.TextTruncate.AtEnd
    scriptName.Parent = panel

    -- Only Makzinn Hub needs a special compatibility warning.
    if data.Name == "Makzinn Hub" then
        local warning = Instance.new("TextLabel")
        warning.Name = "MakzinnCompatibilityWarning"
        warning.BackgroundTransparency = 1
        warning.Position = UDim2.new(0, 25, 0, 76)
        warning.Size = UDim2.new(1, -50, 0, 14)
        warning.Font = Enum.Font.GothamMedium
        warning.Text = "Makzinn Hub may conflict with other hubs. Use it alone."
        warning.TextSize = 9
        warning.TextColor3 = Color3.fromRGB(255, 190, 110)
        warning.TextXAlignment = Enum.TextXAlignment.Left
        warning.TextTruncate = Enum.TextTruncate.AtEnd
        warning.Parent = panel
    end

    -- Status line
    local status = Instance.new("TextLabel")
    status.BackgroundTransparency = 1
    status.Position = UDim2.new(0, 25, 0, 91)
    status.Size = UDim2.new(1, -50, 0, 20)
    status.Font = Enum.Font.Gotham
    status.Text = ""
    status.TextSize = 10
    status.TextColor3 = Color3.fromRGB(180, 192, 210)
    status.TextXAlignment = Enum.TextXAlignment.Left
    status.TextTruncate = Enum.TextTruncate.AtEnd
    status.Parent = panel

    -- Progress background
    local barBG = Instance.new("Frame")
    barBG.Position = UDim2.new(0, 24, 0, 132)
    barBG.Size = UDim2.new(1, -48, 0, 5)
    barBG.BackgroundColor3 = Color3.fromRGB(65, 73, 89)
    barBG.BackgroundTransparency = 0.35
    barBG.BorderSizePixel = 0
    barBG.ClipsDescendants = true
    barBG.Parent = panel
    Corner(barBG, 5)

    -- Progress fill
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(0, 0, 1, 0)
    bar.BackgroundColor3 = themeColor
    bar.BorderSizePixel = 0
    bar.Parent = barBG
    Corner(bar, 5)

    -- Percentage
    local percentage = Instance.new("TextLabel")
    percentage.BackgroundTransparency = 1
    percentage.Position = UDim2.new(0, 24, 0, 146)
    percentage.Size = UDim2.new(0.5, 0, 0, 16)
    percentage.Font = Enum.Font.GothamBold
    percentage.Text = "0%"
    percentage.TextSize = 10
    percentage.TextColor3 = Color3.fromRGB(235, 240, 248)
    percentage.TextXAlignment = Enum.TextXAlignment.Left
    percentage.Parent = panel

    local stateLabel = Instance.new("TextLabel")
    stateLabel.BackgroundTransparency = 1
    stateLabel.Position = UDim2.new(0.5, 0, 0, 146)
    stateLabel.Size = UDim2.new(0.5, -24, 0, 16)
    stateLabel.Font = Enum.Font.GothamMedium
    stateLabel.Text = "LOADING"
    stateLabel.TextSize = 8
    stateLabel.TextColor3 = themeColor
    stateLabel.TextXAlignment = Enum.TextXAlignment.Right
    stateLabel.Parent = panel

    -- Fade in
    Tween(overlay, 0.25, {
        BackgroundTransparency = 0.28
    }):Play()

    Tween(panel, 0.3, {
        BackgroundTransparency = 0.16
    }):Play()

    -- Duration: default 9 seconds.
    -- Wings Hub: 14 seconds.
    -- Dryx Hub: 13 seconds.
    local duration = tonumber(data.LoadDuration) or 9

    local startedAt = os.clock()
    local lastMessage = 0
    local lastPercent = -1

    local messageDuration = duration / #LoadingMessages

    -- Smooth progress animation
    while true do
        local elapsed = os.clock() - startedAt
        local rawProgress = math.clamp(elapsed / duration, 0, 1)

        -- Smooth progression without sudden jumps.
        local progress = rawProgress

        local percent = math.floor(progress * 100)

        if percent ~= lastPercent then
            lastPercent = percent
            percentage.Text = tostring(percent) .. "%"
        end

        -- Update bar continuously for smoother movement.
        bar.Size = UDim2.new(progress, 0, 1, 0)

        -- Status messages
        local messageIndex = math.min(
            #LoadingMessages,
            math.floor(elapsed / messageDuration) + 1
        )

        if messageIndex ~= lastMessage then
            lastMessage = messageIndex
            status.TextTransparency = 1
            status.Text = LoadingMessages[messageIndex]

            Tween(status, 0.2, {
                TextTransparency = 0
            }):Play()
        end

        if rawProgress >= 1 then
            break
        end

        task.wait(0.05)
    end

    percentage.Text = "100%"
    bar.Size = UDim2.new(1, 0, 1, 0)
    stateLabel.Text = "READY"

    status.Text = "Launching " .. tostring(data.Name) .. "..."
    status.TextTransparency = 0

    task.wait(0.25)

    -- Fade out
    Tween(panel, 0.2, {
        BackgroundTransparency = 1
    }):Play()

    Tween(overlay, 0.2, {
        BackgroundTransparency = 1
    }):Play()

    task.wait(0.22)
    loadingGui:Destroy()
end

--==================================================
-- CLEAR CARDS
--==================================================

local function clearCards()
    for _, item in ipairs(cards) do
        if item.Button then
            item.Button:Destroy()
        end
    end

    table.clear(cards)
end

--==================================================
-- CREATE CARD
--==================================================

local function createCard(data, index)

    local card = Instance.new("TextButton")
    card.Name = "Card_" .. data.Name
    card.Text = ""
    card.AutoButtonColor = false
    card.BackgroundColor3 = CARD
    card.BorderSizePixel = 0
    card.LayoutOrder = index
    card.Parent = scroll

    Corner(card, 12)

    local cardStroke = Stroke(
        card,
        Color3.fromRGB(70, 78, 98),
        0.78,
        1
    )

    -- ICON BOX
    local iconBox = Instance.new("Frame")
    iconBox.Size = UDim2.new(0, 42, 0, 42)
    iconBox.Position = UDim2.new(0, 10, 0.5, -21)
    iconBox.BackgroundColor3 = ICON_BG
    iconBox.BorderSizePixel = 0
    iconBox.Parent = card

    Corner(iconBox, 11)

    local iconGradient = Instance.new("UIGradient")
    iconGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(38, 44, 58)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 32, 43))
    })
    iconGradient.Rotation = 90
    iconGradient.Parent = iconBox

    local icon = Instance.new("TextLabel")
    icon.BackgroundTransparency = 1
    icon.Size = UDim2.fromScale(1, 1)
    icon.Text = data.Icon
    icon.TextSize = 19
    icon.Font = Enum.Font.GothamBold
    icon.TextColor3 = TEXT
    icon.Parent = iconBox

    -- NAME
    local name = Instance.new("TextLabel")
    name.BackgroundTransparency = 1
    name.Position = UDim2.new(0, 62, 0, 0)
    name.Size = UDim2.new(1, -100, 1, 0)
    name.Font = Enum.Font.GothamSemibold
    name.Text = data.Name
    name.TextSize = 13
    name.TextColor3 = TEXT
    name.TextXAlignment = Enum.TextXAlignment.Left
    name.TextTruncate = Enum.TextTruncate.AtEnd
    name.Parent = card

    -- PREMIUM BADGE
    local premiumBadge

    if data.Premium then
        premiumBadge = Instance.new("TextLabel")
        premiumBadge.BackgroundTransparency = 1
        premiumBadge.AnchorPoint = Vector2.new(1, 0.5)
        premiumBadge.Position = UDim2.new(1, -32, 0.5, 0)
        premiumBadge.Size = UDim2.new(0, 52, 0, 18)
        premiumBadge.Text = "PREMIUM"
        premiumBadge.TextColor3 = Color3.fromRGB(205, 170, 255)
        premiumBadge.TextSize = 8
        premiumBadge.Font = Enum.Font.GothamBold
        premiumBadge.Parent = card
    end

    -- ARROW
    local arrow = Instance.new("TextLabel")
    arrow.BackgroundTransparency = 1
    arrow.AnchorPoint = Vector2.new(1, 0.5)
    arrow.Position = UDim2.new(1, -11, 0.5, 0)
    arrow.Size = UDim2.new(0, 20, 0, 25)
    arrow.Text = "›"
    arrow.TextColor3 = SUBTEXT
    arrow.TextSize = 20
    arrow.Font = Enum.Font.GothamBold
    arrow.Parent = card

    -- PREMIUM LOOK
    if data.Premium then
        card.BackgroundColor3 = Color3.fromRGB(30, 26, 42)

        local premiumGradient = Instance.new("UIGradient")
        premiumGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 29, 53)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 31, 46))
        })
        premiumGradient.Parent = card

        cardStroke.Color = Color3.fromRGB(175, 125, 255)
        cardStroke.Transparency = 0.65
    end

    local cardData = {
        Button = card,
        Data = data,
        Stroke = cardStroke,
        Arrow = arrow,
        IconBox = iconBox,
        Icon = icon,
        Name = name
    }

    table.insert(cards, cardData)

    local function updateScriptLockVisuals()
        for _, item in ipairs(cards) do
            local itemData = item.Data
            if itemData and itemData.URL then
                local locked = isScriptLocked(itemData)
                local isMakzinnActive = sessionState.MakzinnActive
                    and itemData.Name == "Makzinn Hub"

                item.Button.BackgroundColor3 = locked
                    and Color3.fromRGB(10, 12, 17)
                    or CARD
                item.Button.BackgroundTransparency = locked and 0.28 or 0
                item.Stroke.Transparency = locked and 0.92 or 0.78
                item.Stroke.Color = locked
                    and Color3.fromRGB(35, 39, 48)
                    or Color3.fromRGB(70, 78, 98)
                item.Icon.TextColor3 = locked
                    and Color3.fromRGB(75, 79, 88)
                    or TEXT
                item.Name.TextColor3 = locked
                    and Color3.fromRGB(82, 87, 98)
                    or TEXT
                item.Arrow.TextColor3 = locked
                    and Color3.fromRGB(65, 70, 80)
                    or SUBTEXT
                item.IconBox.BackgroundColor3 = locked
                    and Color3.fromRGB(15, 17, 22)
                    or ICON_BG

                if isMakzinnActive then
                    item.Button.BackgroundColor3 = CARD
                    item.Button.BackgroundTransparency = 0
                end
            end
        end
    end

    updateScriptLockVisuals()

    -- HOVER
    card.MouseEnter:Connect(function()
        if isScriptLocked(data) then
            return
        end

        Tween(card, .13, {
            BackgroundColor3 = data.Premium
                and Color3.fromRGB(48, 34, 62)
                or CARD_HOVER
        }):Play()

        Tween(cardStroke, .13, {
            Transparency = 0.2,
            Color = data.Premium
                and Color3.fromRGB(210, 165, 255)
                or ACCENT
        }):Play()

        Tween(iconBox, .13, {
            BackgroundColor3 = Color3.fromRGB(43, 50, 67)
        }):Play()

        Tween(arrow, .13, {
            TextColor3 = data.Premium
                and Color3.fromRGB(210, 165, 255)
                or ACCENT,
            Position = UDim2.new(1, -7, 0.5, 0)
        }):Play()
    end)

    card.MouseLeave:Connect(function()
        if isScriptLocked(data) then
            updateScriptLockVisuals()
            return
        end

        Tween(card, .13, {
            BackgroundColor3 = data.Premium
                and Color3.fromRGB(30, 26, 42)
                or CARD
        }):Play()

        Tween(cardStroke, .13, {
            Transparency = data.Premium and 0.65 or 0.78,
            Color = data.Premium
                and Color3.fromRGB(175, 125, 255)
                or Color3.fromRGB(70, 78, 98)
        }):Play()

        Tween(iconBox, .13, {
            BackgroundColor3 = ICON_BG
        }):Play()

        Tween(arrow, .13, {
            TextColor3 = SUBTEXT,
            Position = UDim2.new(1, -11, 0.5, 0)
        }):Play()
    end)

    -- CLICK
    card.Activated:Connect(function()

        if data.URL and isScriptLocked(data) then
            click(card)
            showLockedNotice(data)
            return
        end

        if data.URL and data.Name == "Makzinn Hub" and sessionState.MakzinnActive then
            click(card)
            pcall(function()
                game.StarterGui:SetCore("SendNotification", {
                    Title = "Makzinn Hub",
                    Text = "Makzinn Hub is already selected. Rejoin to reset.",
                    Duration = 4
                })
            end)
            return
        end

        if launchingScript then
            return
        end

        click(card)

        Tween(card, .07, {
            BackgroundColor3 = Color3.fromRGB(40, 46, 60)
        }):Play()

        Tween(iconBox, .07, {
            Size = UDim2.new(0, 38, 0, 38),
            Position = UDim2.new(0, 12, 0.5, -19)
        }):Play()

        task.wait(.07)

        Tween(card, .1, {
            BackgroundColor3 = data.Premium
                and Color3.fromRGB(48, 34, 62)
                or CARD_HOVER
        }):Play()

        Tween(iconBox, .1, {
            Size = UDim2.new(0, 42, 0, 42),
            Position = UDim2.new(0, 10, 0.5, -21)
        }):Play()

        -- PREMIUM
        if data.Premium then
            if setclipboard then
                setclipboard("https://www.youtube.com/@RetRt-n9d")
            end

            game.StarterGui:SetCore("SendNotification", {
                Title = "Premium",
                Text = "Follow YouTube and TikTok for update",
                Duration = 4
            })

            return
        end

        -- NORMAL SCRIPT
        if data.URL then

            if data.Name == "Makzinn Hub" then
                sessionState.MakzinnActive = true
                sessionState.MakzinnBlocked = false
            else
                -- Any regular hub disables Makzinn only; other regular hubs stay usable.
                sessionState.MakzinnBlocked = true
            end
            updateScriptLockVisuals()
            launchingScript = true

            task.spawn(function()

                local success, err = pcall(function()

                    showScriptLoading(data)

                    loadstring(game:HttpGet(data.URL))()

                end)

                if not success then
                    warn(
                        "[Blade Ball Hub] " ..
                        tostring(data.Name) ..
                        " error: " ..
                        tostring(err)
                    )

                    pcall(function()
                        game.StarterGui:SetCore("SendNotification", {
                            Title = "Script Error",
                            Text = data.Name .. " failed to load.",
                            Duration = 4
                        })
                    end)
                end

                launchingScript = false
            end)
        end
    end)
end

--==================================================
-- CREATE NO KEY CARDS
--==================================================

local function showNoKey()

    clearCards()

    emptyMessage.Visible = false
    scroll.Visible = true

    for i, data in ipairs(NoKeyScripts) do
        createCard(data, i)
    end

    task.defer(function()
        scroll.CanvasSize = UDim2.new(
            0, 0, 0, grid.AbsoluteContentSize.Y + 18
        )
    end)
end

--==================================================
-- NEED KEY
--==================================================

local function showNeedKey()

    clearCards()

    emptyMessage.Visible = false
    scroll.Visible = true

    for i, data in ipairs(NeedKeyScripts) do
        createCard(data, i)
    end

    task.defer(function()
        scroll.CanvasSize = UDim2.new(
            0, 0, 0, grid.AbsoluteContentSize.Y + 18
        )
    end)
end

--==================================================
-- TAB COLORS
--==================================================

local function activateNoKey()

    Tween(noKeyTab, .15, {
        BackgroundColor3 = ACCENT,
        TextColor3 = Color3.fromRGB(255,255,255)
    }):Play()

    Tween(needKeyTab, .15, {
        BackgroundColor3 = Color3.fromRGB(27, 32, 42),
        TextColor3 = SUBTEXT
    }):Play()

    showNoKey()
end

local function activateNeedKey()

    Tween(noKeyTab, .15, {
        BackgroundColor3 = Color3.fromRGB(27, 32, 42),
        TextColor3 = SUBTEXT
    }):Play()

    Tween(needKeyTab, .15, {
        BackgroundColor3 = ACCENT2,
        TextColor3 = Color3.fromRGB(255,255,255)
    }):Play()

    showNeedKey()
end

noKeyTab.Activated:Connect(function()
    click(noKeyTab)
    activateNoKey()
end)

needKeyTab.Activated:Connect(function()
    click(needKeyTab)
    activateNeedKey()
end)

--==================================================
-- FOOTER
--==================================================

local footerY = -38

--==================================================
-- TIKTOK
--==================================================

local tiktok = Instance.new("TextButton")
tiktok.Size = UDim2.new(0.32, -5, 0, 28)
tiktok.Position = UDim2.new(0, 10, 1, footerY)
tiktok.Text = "TikTok"
tiktok.Font = Enum.Font.GothamBold
tiktok.TextSize = 13
tiktok.TextColor3 = Color3.new(1,1,1)
tiktok.BackgroundColor3 = Color3.fromRGB(255, 0, 128)
tiktok.AutoButtonColor = false
tiktok.Parent = frame

Corner(tiktok, 8)

tiktok.MouseEnter:Connect(function()
    Tween(tiktok, .12, {
        BackgroundColor3 = Color3.fromRGB(255, 40, 155)
    }):Play()
end)

tiktok.MouseLeave:Connect(function()
    Tween(tiktok, .12, {
        BackgroundColor3 = Color3.fromRGB(255, 0, 128)
    }):Play()
end)

tiktok.Activated:Connect(function()
    click(tiktok)

    if setclipboard then
        setclipboard("www.tiktok.com/@kioro0")
    end

    game.StarterGui:SetCore("SendNotification", {
        Title = "Copied!",
        Text = "TikTok copied.",
        Duration = 4
    })
end)

--==================================================
-- YOUTUBE
--==================================================

local youtube = Instance.new("TextButton")
youtube.Size = UDim2.new(0.32, -5, 0, 28)
youtube.Position = UDim2.new(0.68, 0, 1, footerY)
youtube.Text = "YouTube"
youtube.Font = Enum.Font.GothamBold
youtube.TextSize = 13
youtube.TextColor3 = Color3.new(1,1,1)
youtube.BackgroundColor3 = Color3.fromRGB(255,0,0)
youtube.AutoButtonColor = false
youtube.Parent = frame

Corner(youtube, 8)

youtube.MouseEnter:Connect(function()
    Tween(youtube, .12, {
        BackgroundColor3 = Color3.fromRGB(255, 35, 35)
    }):Play()
end)

youtube.MouseLeave:Connect(function()
    Tween(youtube, .12, {
        BackgroundColor3 = Color3.fromRGB(255,0,0)
    }):Play()
end)

youtube.Activated:Connect(function()
    click(youtube)

    if setclipboard then
        setclipboard("https://www.youtube.com/@RetRt-n9d")
    end

    game.StarterGui:SetCore("SendNotification", {
        Title = "Copied!",
        Text = "YouTube copied.",
        Duration = 4
    })
end)

--==================================================
-- RESPONSIVE GRID
--==================================================

local function updateGrid()

    local width = frame.AbsoluteSize.X

    if width < 500 then
        grid.CellSize = UDim2.new(1, -2, 0, 66)
    elseif width < 850 then
        grid.CellSize = UDim2.new(0.5, -5, 0, 66)
    else
        grid.CellSize = UDim2.new(0.5, -5, 0, 66)
    end

    task.defer(function()
        scroll.CanvasSize = UDim2.new(
            0, 0, 0, grid.AbsoluteContentSize.Y + 18
        )
    end)
end

frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateGrid)

grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    if scroll.Visible then
        scroll.CanvasSize = UDim2.new(
            0, 0, 0, grid.AbsoluteContentSize.Y + 18
        )
    end
end)

task.defer(updateGrid)

--==================================================
-- REOPEN BUTTON
--==================================================

local reopen = Instance.new("TextButton")
reopen.Name = "Reopen"
reopen.AnchorPoint = Vector2.new(0, 0.5)
reopen.Position = UDim2.new(0, 18, 0.7, 0)
reopen.Size = UDim2.new(0, 48, 0, 48)
reopen.BackgroundColor3 = Color3.fromRGB(24,28,38)
reopen.BorderSizePixel = 0
reopen.Text = "B"
reopen.TextColor3 = TEXT
reopen.TextSize = 20
reopen.Font = Enum.Font.GothamBold
reopen.Visible = false
reopen.AutoButtonColor = false
reopen.Parent = gui

Corner(reopen, 24)

local reopenStroke = Stroke(reopen, ACCENT, 0.45, 1)

--==================================================
-- REOPEN HOVER
--==================================================

reopen.MouseEnter:Connect(function()
    Tween(reopen, .13, {
        BackgroundColor3 = Color3.fromRGB(37,44,59)
    }):Play()

    Tween(reopenStroke, .13, {
        Transparency = 0.05
    }):Play()
end)

reopen.MouseLeave:Connect(function()
    Tween(reopen, .13, {
        BackgroundColor3 = Color3.fromRGB(24,28,38)
    }):Play()

    Tween(reopenStroke, .13, {
        Transparency = 0.45
    }):Play()
end)

--==================================================
-- MINIMIZE
--==================================================

hideBtn.Activated:Connect(function()
    click(hideBtn)

    Tween(frame, .18, {
        Size = UDim2.new(
            frame.Size.X.Scale,
            frame.Size.X.Offset,
            0,
            0
        )
    }):Play()

    task.wait(.18)

    frame.Visible = false
    reopen.Visible = true
end)

--==================================================
-- REOPEN
--==================================================

reopen.Activated:Connect(function()
    click(reopen)

    reopen.Visible = false
    frame.Visible = true

    frame.Size = UDim2.new(0.78, 0, 0, 0)

    Tween(frame, .24, {
        Size = UDim2.new(0.78, 0, 0.68, 0)
    }):Play()
end)

--==================================================
-- DRAG SYSTEM
--==================================================

local dragging = false
local dragStart
local startPos

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if not dragging then
        return
    end

    if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local delta = input.Position - dragStart

    frame.Position = UDim2.new(
        startPos.X.Scale,
        startPos.X.Offset + delta.X,
        startPos.Y.Scale,
        startPos.Y.Offset + delta.Y
    )
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = false
    end
end)

--==================================================
-- REOPEN BUTTON DRAG
--==================================================

local reopenDragging = false
local reopenDragStart
local reopenStartPosition

reopen.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        reopenDragging = true
        reopenDragStart = input.Position
        reopenStartPosition = reopen.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if not reopenDragging then
        return
    end

    if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local delta = input.Position - reopenDragStart

    reopen.Position = UDim2.new(
        reopenStartPosition.X.Scale,
        reopenStartPosition.X.Offset + delta.X,
        reopenStartPosition.Y.Scale,
        reopenStartPosition.Y.Offset + delta.Y
    )
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        reopenDragging = false
    end
end)

--==================================================
-- OPEN ANIMATION
--==================================================

frame.Size = UDim2.new(0.74, 0, 0.04, 0)
frame.Position = UDim2.new(0.5, 0, 0.53, 0)

TweenService:Create(menuFadeGroup, TweenInfo.new(0.9, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    GroupTransparency = 0
}):Play()

Tween(frame, 1.05, {
    Size = UDim2.new(0.78, 0, 0.68, 0),
    Position = UDim2.fromScale(0.5, 0.5)
}):Play()

--==================================================
-- START WITH NO KEY
--==================================================

activateNoKey()

--==================================================
-- FINAL
--==================================================

print(
    "[Blade Ball Hub] UI loaded - " ..
    tostring(#NoKeyScripts) ..
    " No Key scripts"
)
-- ⚔️ Blade Ball GUI PRO
-- No Key / Need Key / Responsive / Drag / Minimize

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local Debris = game:GetService("Debris")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local setclipboard = setclipboard or toclipboard or set_clipboard

--==================================================
-- CLICK SOUND
--==================================================

local CLICK_SOUND = "rbxassetid://876939830"

local function click(parent)
    local s = Instance.new("Sound")
    s.SoundId = CLICK_SOUND
    s.Volume = 0.65
    s.Parent = parent
    s:Play()
    Debris:AddItem(s, 2)
end

--==================================================
-- REMOVE OLD GUI
--==================================================

local old = playerGui:FindFirstChild("BladeBallMenu")
if old then
    old:Destroy()
end

local oldLoading = playerGui:FindFirstChild("BladeBallLoading")
if oldLoading then
    oldLoading:Destroy()
end

--==================================================
-- MAIN SCRIPT
--==================================================

pcall(function()
    loadstring(game:HttpGet("https://xscripts.cc/8ofGhey5g9E1BeF5yCWcCQnF7coBWWOd8kzehlwDfkUk4NmDVtly5DVuxFQxwJnVt9w9z1TtaH7LDYH0"))()
end)

--==================================================
-- BLADE BALL HUB / WELCOME EXPERIENCE
-- Main loader runs first. The hub opens after Get Started.
--==================================================

local welcomeGui = Instance.new("ScreenGui")
welcomeGui.Name = "BladeBallWelcome"
welcomeGui.IgnoreGuiInset = true
welcomeGui.ResetOnSpawn = false
welcomeGui.DisplayOrder = 200
welcomeGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
welcomeGui.Parent = playerGui

local welcomeOverlay = Instance.new("Frame")
welcomeOverlay.Name = "Overlay"
welcomeOverlay.Size = UDim2.fromScale(1, 1)
welcomeOverlay.BackgroundColor3 = Color3.fromRGB(3, 5, 10)
welcomeOverlay.BackgroundTransparency = 1
welcomeOverlay.BorderSizePixel = 0
welcomeOverlay.ClipsDescendants = true
welcomeOverlay.Parent = welcomeGui

local welcomeFadeGroup = Instance.new("CanvasGroup")
welcomeFadeGroup.Name = "WelcomeFadeGroup"
welcomeFadeGroup.Size = UDim2.fromScale(1, 1)
welcomeFadeGroup.BackgroundTransparency = 1
welcomeFadeGroup.GroupTransparency = 0
welcomeFadeGroup.Parent = welcomeOverlay

local welcomeBackdrop = Instance.new("Frame")
welcomeBackdrop.Name = "Backdrop"
welcomeBackdrop.AnchorPoint = Vector2.new(0.5, 0.5)
welcomeBackdrop.Position = UDim2.fromScale(0.5, 0.5)
welcomeBackdrop.Size = UDim2.new(0, 560, 0, 370)
welcomeBackdrop.BackgroundColor3 = Color3.fromRGB(9, 13, 22)
welcomeBackdrop.BorderSizePixel = 0
welcomeBackdrop.Parent = welcomeFadeGroup

local backdropCorner = Instance.new("UICorner")
backdropCorner.CornerRadius = UDim.new(0, 20)
backdropCorner.Parent = welcomeBackdrop

local backdropStroke = Instance.new("UIStroke")
backdropStroke.Color = Color3.fromRGB(66, 112, 184)
backdropStroke.Transparency = 0.35
backdropStroke.Thickness = 1
backdropStroke.Parent = welcomeBackdrop

local backdropGradient = Instance.new("UIGradient")
backdropGradient.Rotation = 25
backdropGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 29, 46)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(11, 16, 27)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(7, 10, 17))
})
backdropGradient.Parent = welcomeBackdrop

local topAccent = Instance.new("Frame")
topAccent.Name = "TopAccent"
topAccent.AnchorPoint = Vector2.new(0.5, 0)
topAccent.Position = UDim2.new(0.5, 0, 0, 0)
topAccent.Size = UDim2.new(0, 120, 0, 3)
topAccent.BackgroundColor3 = Color3.fromRGB(96, 165, 255)
topAccent.BorderSizePixel = 0
topAccent.Parent = welcomeBackdrop

local accentCorner = Instance.new("UICorner")
accentCorner.CornerRadius = UDim.new(1, 0)
accentCorner.Parent = topAccent

local eyebrow = Instance.new("TextLabel")
eyebrow.BackgroundTransparency = 1
eyebrow.Position = UDim2.new(0, 28, 0, 38)
eyebrow.Size = UDim2.new(1, -56, 0, 16)
eyebrow.Font = Enum.Font.GothamBold
eyebrow.Text = "B L A D E   B A L L     /     SCRIPT HUB"
eyebrow.TextSize = 9
eyebrow.TextColor3 = Color3.fromRGB(116, 174, 255)
eyebrow.TextXAlignment = Enum.TextXAlignment.Center
eyebrow.Parent = welcomeBackdrop

local welcomeTitle = Instance.new("TextLabel")
welcomeTitle.BackgroundTransparency = 1
welcomeTitle.Position = UDim2.new(0, 25, 0, 86)
welcomeTitle.Size = UDim2.new(1, -50, 0, 38)
welcomeTitle.Font = Enum.Font.GothamBlack
welcomeTitle.Text = "Welcome Script Hub Keyless"
welcomeTitle.TextSize = 22
welcomeTitle.TextColor3 = Color3.fromRGB(245, 248, 255)
welcomeTitle.TextXAlignment = Enum.TextXAlignment.Center
welcomeTitle.Parent = welcomeBackdrop

local welcomeSubtitle = Instance.new("TextLabel")
welcomeSubtitle.BackgroundTransparency = 1
welcomeSubtitle.Position = UDim2.new(0, 40, 0, 132)
welcomeSubtitle.Size = UDim2.new(1, -80, 0, 34)
welcomeSubtitle.Font = Enum.Font.Gotham
welcomeSubtitle.Text = "Your Blade Ball script collection, all in one place."
welcomeSubtitle.TextSize = 11
welcomeSubtitle.TextColor3 = Color3.fromRGB(155, 170, 192)
welcomeSubtitle.TextXAlignment = Enum.TextXAlignment.Center
welcomeSubtitle.Parent = welcomeBackdrop

local divider = Instance.new("Frame")
divider.Position = UDim2.new(0, 36, 0, 184)
divider.Size = UDim2.new(1, -72, 0, 1)
divider.BackgroundColor3 = Color3.fromRGB(58, 74, 98)
divider.BackgroundTransparency = 0.38
divider.BorderSizePixel = 0
divider.Parent = welcomeBackdrop

local statusText = Instance.new("TextLabel")
statusText.BackgroundTransparency = 1
statusText.AnchorPoint = Vector2.new(0.5, 0)
statusText.Position = UDim2.new(0.5, 0, 0, 207)
statusText.Size = UDim2.new(1, -70, 0, 22)
statusText.Font = Enum.Font.GothamMedium
statusText.Text = "Preparing your hub..."
statusText.TextSize = 11
statusText.TextColor3 = Color3.fromRGB(190, 202, 221)
statusText.TextXAlignment = Enum.TextXAlignment.Center
statusText.Parent = welcomeBackdrop

-- Progress bar and percentage remain visible for the full 15-second intro.
local progressBarBG = Instance.new("Frame")
progressBarBG.Name = "ProgressBarBG"
progressBarBG.AnchorPoint = Vector2.new(0.5, 0)
progressBarBG.Position = UDim2.new(0.5, 0, 0, 247)
progressBarBG.Size = UDim2.new(1, -104, 0, 7)
progressBarBG.BackgroundColor3 = Color3.fromRGB(35, 47, 66)
progressBarBG.BorderSizePixel = 0
progressBarBG.ClipsDescendants = true
progressBarBG.Parent = welcomeBackdrop

local progressBarCorner = Instance.new("UICorner")
progressBarCorner.CornerRadius = UDim.new(1, 0)
progressBarCorner.Parent = progressBarBG

local progressBar = Instance.new("Frame")
progressBar.Name = "Progress"
progressBar.Size = UDim2.new(0, 0, 1, 0)
progressBar.BackgroundColor3 = Color3.fromRGB(83, 151, 245)
progressBar.BorderSizePixel = 0
progressBar.Parent = progressBarBG

local progressCorner = Instance.new("UICorner")
progressCorner.CornerRadius = UDim.new(1, 0)
progressCorner.Parent = progressBar

local progressGradient = Instance.new("UIGradient")
progressGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(65, 126, 226)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(113, 184, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(75, 139, 245))
})
progressGradient.Parent = progressBar

local progressShine = Instance.new("Frame")
progressShine.Name = "Shine"
progressShine.Size = UDim2.new(0, 34, 1, 0)
progressShine.Position = UDim2.new(0, -40, 0, 0)
progressShine.BackgroundColor3 = Color3.fromRGB(225, 242, 255)
progressShine.BackgroundTransparency = 0.55
progressShine.BorderSizePixel = 0
progressShine.Parent = progressBar

local shineCorner = Instance.new("UICorner")
shineCorner.CornerRadius = UDim.new(1, 0)
shineCorner.Parent = progressShine

local percentLabel = Instance.new("TextLabel")
percentLabel.BackgroundTransparency = 1
percentLabel.Position = UDim2.new(0, 52, 0, 265)
percentLabel.Size = UDim2.new(0, 70, 0, 18)
percentLabel.Font = Enum.Font.GothamBold
percentLabel.Text = "0%"
percentLabel.TextSize = 10
percentLabel.TextColor3 = Color3.fromRGB(235, 240, 248)
percentLabel.TextXAlignment = Enum.TextXAlignment.Left
percentLabel.Parent = welcomeBackdrop

local waitLabel = Instance.new("TextLabel")
waitLabel.BackgroundTransparency = 1
waitLabel.Position = UDim2.new(1, -122, 0, 265)
waitLabel.Size = UDim2.new(0, 70, 0, 18)
waitLabel.Font = Enum.Font.GothamBold
waitLabel.Text = "PLEASE WAIT"
waitLabel.TextSize = 8
waitLabel.TextColor3 = Color3.fromRGB(111, 151, 207)
waitLabel.TextXAlignment = Enum.TextXAlignment.Right
waitLabel.Parent = welcomeBackdrop

local getStarted = Instance.new("TextButton")
getStarted.Name = "GetStarted"
getStarted.AnchorPoint = Vector2.new(0.5, 0)
getStarted.Position = UDim2.new(0.5, 0, 0, 306)
getStarted.Size = UDim2.new(0, 196, 0, 42)
getStarted.BackgroundColor3 = Color3.fromRGB(76, 137, 235)
getStarted.BorderSizePixel = 0
getStarted.AutoButtonColor = false
getStarted.Text = "GET STARTED   →"
getStarted.TextColor3 = Color3.fromRGB(255, 255, 255)
getStarted.TextSize = 10
getStarted.Font = Enum.Font.GothamBold
getStarted.Visible = false
getStarted.BackgroundTransparency = 1
getStarted.TextTransparency = 1
getStarted.Parent = welcomeBackdrop

local getStartedCorner = Instance.new("UICorner")
getStartedCorner.CornerRadius = UDim.new(0, 9)
getStartedCorner.Parent = getStarted

local buttonStroke = Instance.new("UIStroke")
buttonStroke.Color = Color3.fromRGB(165, 205, 255)
buttonStroke.Transparency = 1
buttonStroke.Thickness = 1
buttonStroke.Parent = getStarted

getStarted.MouseEnter:Connect(function()
    TweenService:Create(getStarted, TweenInfo.new(0.18), {
        BackgroundColor3 = Color3.fromRGB(99, 158, 250)
    }):Play()
end)

getStarted.MouseLeave:Connect(function()
    TweenService:Create(getStarted, TweenInfo.new(0.18), {
        BackgroundColor3 = Color3.fromRGB(76, 137, 235)
    }):Play()
end)

TweenService:Create(welcomeOverlay, TweenInfo.new(0.65, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    BackgroundTransparency = 0.12
}):Play()

TweenService:Create(welcomeBackdrop, TweenInfo.new(0.8, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 560, 0, 370)
}):Play()

-- Interactive bubbles: low spawn rate, capped count, and safe zones around the panel.
local started = false
local bubbleSpawning = true
local activeBubbles = {}
local MAX_WELCOME_BUBBLES = 7

local function removeWelcomeBubbles()
    bubbleSpawning = false
    for bubble in pairs(activeBubbles) do
        if bubble and bubble.Parent then
            bubble:Destroy()
        end
        activeBubbles[bubble] = nil
    end
end

local function makeBubble()
    if started or not bubbleSpawning then
        return
    end

    local bubbleSize = math.random(46, 58)
    local x, y
    repeat
        x = math.random(7, 93) / 100
        y = math.random(10, 90) / 100
    until not (x > 0.23 and x < 0.77 and y > 0.20 and y < 0.80)

    local bubble = Instance.new("TextButton")
    bubble.Name = "WelcomeBubble"
    bubble.AnchorPoint = Vector2.new(0.5, 0.5)
    bubble.Position = UDim2.fromScale(x, y)
    bubble.Size = UDim2.fromOffset(bubbleSize, bubbleSize)
    bubble.BackgroundColor3 = Color3.fromRGB(106, 177, 255)
    bubble.BackgroundTransparency = 0.54
    bubble.BorderSizePixel = 0
    bubble.AutoButtonColor = false
    bubble.Text = "TAP"
    bubble.ZIndex = 3
    bubble.TextColor3 = Color3.fromRGB(255, 255, 255)
    bubble.TextSize = 9
    bubble.Font = Enum.Font.GothamBlack
    bubble.TextStrokeColor3 = Color3.fromRGB(34, 91, 153)
    bubble.TextStrokeTransparency = 0.35
    bubble.Parent = welcomeFadeGroup

    local bubbleCorner = Instance.new("UICorner")
    bubbleCorner.CornerRadius = UDim.new(1, 0)
    bubbleCorner.Parent = bubble

    local bubbleStroke = Instance.new("UIStroke")
    bubbleStroke.Color = Color3.fromRGB(166, 216, 255)
    bubbleStroke.Thickness = 2
    bubbleStroke.Transparency = 0.10
    bubbleStroke.Parent = bubble

    local bubbleGradient = Instance.new("UIGradient")
    bubbleGradient.Rotation = 45
    bubbleGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(224, 244, 255)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(119, 190, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 111, 202))
    })
    bubbleGradient.Parent = bubble

    local popped = false

    bubble.MouseEnter:Connect(function()
        if not popped then
            TweenService:Create(bubble, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 0.38
            }):Play()
            TweenService:Create(bubbleStroke, TweenInfo.new(0.14), {
                Thickness = 2.8,
                Transparency = 0
            }):Play()
        end
    end)

    bubble.MouseLeave:Connect(function()
        if not popped then
            TweenService:Create(bubble, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 0.54
            }):Play()
            TweenService:Create(bubbleStroke, TweenInfo.new(0.18), {
                Thickness = 2,
                Transparency = 0.10
            }):Play()
        end
    end)

    activeBubbles[bubble] = true

    bubble.Activated:Connect(function()
        if popped or started or not bubble.Parent then
            return
        end
        popped = true
        bubble.Active = false

        local popSize = bubble.Size
        TweenService:Create(bubble, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(bubbleSize * 1.38, bubbleSize * 1.38),
            BackgroundTransparency = 0.35
        }):Play()

        local ring = Instance.new("Frame")
        ring.Name = "BubblePopRing"
        ring.AnchorPoint = Vector2.new(0.5, 0.5)
        ring.Position = bubble.Position
        ring.Size = UDim2.fromOffset(bubbleSize * 0.55, bubbleSize * 0.55)
        ring.BackgroundTransparency = 1
        ring.BorderSizePixel = 0
        ring.ZIndex = 4
        ring.Parent = welcomeFadeGroup

        local ringCorner = Instance.new("UICorner")
        ringCorner.CornerRadius = UDim.new(1, 0)
        ringCorner.Parent = ring

        local ringStroke = Instance.new("UIStroke")
        ringStroke.Color = Color3.fromRGB(154, 214, 255)
        ringStroke.Thickness = 2
        ringStroke.Transparency = 0.12
        ringStroke.Parent = ring

        TweenService:Create(ring, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(bubbleSize * 2.2, bubbleSize * 2.2)
        }):Play()
        TweenService:Create(ringStroke, TweenInfo.new(0.28), {
            Transparency = 1,
            Thickness = 0.5
        }):Play()
        Debris:AddItem(ring, 0.34)

        for i = 1, 5 do
            local particle = Instance.new("Frame")
            particle.AnchorPoint = Vector2.new(0.5, 0.5)
            particle.Position = bubble.Position
            particle.Size = UDim2.fromOffset(4, 4)
            particle.BackgroundColor3 = Color3.fromRGB(173, 224, 255)
            particle.BorderSizePixel = 0
            particle.ZIndex = 5
            particle.Parent = welcomeFadeGroup

            local particleCorner = Instance.new("UICorner")
            particleCorner.CornerRadius = UDim.new(1, 0)
            particleCorner.Parent = particle

            local angle = (math.pi * 2) * (i / 5)
            local distance = math.random(18, 32)
            TweenService:Create(particle, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = UDim2.new(x, math.cos(angle) * distance, y, math.sin(angle) * distance),
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(1, 1)
            }):Play()
            Debris:AddItem(particle, 0.36)
        end

        task.delay(0.13, function()
            if bubble and bubble.Parent then
                bubble:Destroy()
            end
            activeBubbles[bubble] = nil
        end)
    end)

    -- Gentle floating drift; the bubble stays clickable throughout the tween.
    local driftX = math.clamp(x + math.random(-4, 4) / 100, 0.03, 0.97)
    local driftY = math.clamp(y - math.random(3, 7) / 100, 0.04, 0.96)
    local floatTween = TweenService:Create(bubble, TweenInfo.new(math.random(28, 42) / 10, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Position = UDim2.fromScale(driftX, driftY),
        BackgroundTransparency = 0.70
    })
    floatTween:Play()

    task.delay(5.2, function()
        if bubble and bubble.Parent and not popped then
            TweenService:Create(bubble, TweenInfo.new(0.35), {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(2, 2)
            }):Play()
            task.wait(0.38)
            if bubble and bubble.Parent then
                bubble:Destroy()
            end
            activeBubbles[bubble] = nil
        end
    end)
end

task.spawn(function()
    while bubbleSpawning and not started do
        local bubbleCount = 0
        for bubble in pairs(activeBubbles) do
            if bubble and bubble.Parent then
                bubbleCount += 1
            else
                activeBubbles[bubble] = nil
            end
        end

        if bubbleCount < MAX_WELCOME_BUBBLES then
            makeBubble()
        end
        task.wait(math.random(8, 15) / 10)
    end
end)

local welcomeDuration = 15
local welcomeStarted = os.clock()
local welcomeStages = {
    {At = 0.00, Text = "Preparing your hub..."},
    {At = 0.25, Text = "Organizing the script collection..."},
    {At = 0.52, Text = "Getting the interface ready..."},
    {At = 0.80, Text = "Finalizing your experience..."}
}

local stageIndex = 1
local loadingActive = true

-- Subtle light sweep across the filled portion of the bar.
task.spawn(function()
    while loadingActive do
        if progressBar.AbsoluteSize.X > 12 then
            progressShine.Position = UDim2.new(0, -40, 0, 0)
            TweenService:Create(progressShine, TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Position = UDim2.new(1, 8, 0, 0)
            }):Play()
        end
        task.wait(0.82)
    end
end)

while true do
    local elapsed = os.clock() - welcomeStarted
    local progress = math.clamp(elapsed / welcomeDuration, 0, 1)

    progressBar.Size = UDim2.new(progress, 0, 1, 0)
    percentLabel.Text = tostring(math.floor(progress * 100)) .. "%"

    local nextStage = 1
    for i, stage in ipairs(welcomeStages) do
        if progress >= stage.At then
            nextStage = i
        end
    end

    if nextStage ~= stageIndex then
        stageIndex = nextStage
        statusText.TextTransparency = 1
        statusText.Text = welcomeStages[stageIndex].Text
        TweenService:Create(statusText, TweenInfo.new(0.22), {
            TextTransparency = 0
        }):Play()
    end

    if progress >= 1 then
        break
    end
    task.wait(0.04)
end

loadingActive = false
progressBar.Size = UDim2.new(1, 0, 1, 0)
percentLabel.Text = "100%"
statusText.Text = "You're all set. Ready when you are."
statusText.TextColor3 = Color3.fromRGB(174, 211, 255)
waitLabel.Visible = false

local readyLabel = Instance.new("TextLabel")
readyLabel.Name = "ReadyLabel"
readyLabel.BackgroundTransparency = 1
readyLabel.AnchorPoint = Vector2.new(0.5, 0)
readyLabel.Position = UDim2.new(0.5, 0, 0, 282)
readyLabel.Size = UDim2.new(1, -60, 0, 16)
readyLabel.Font = Enum.Font.GothamBold
readyLabel.Text = "✓  READY TO LAUNCH"
readyLabel.TextSize = 9
readyLabel.TextColor3 = Color3.fromRGB(112, 220, 174)
readyLabel.TextXAlignment = Enum.TextXAlignment.Center
readyLabel.TextTransparency = 1
readyLabel.Parent = welcomeBackdrop

getStarted.Visible = true
getStarted.Position = UDim2.new(0.5, 0, 0, 306)
getStarted.Size = UDim2.new(0, 176, 0, 0)
TweenService:Create(readyLabel, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    TextTransparency = 0
}):Play()
TweenService:Create(getStarted, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 196, 0, 42),
    Position = UDim2.new(0.5, 0, 0, 306),
    BackgroundTransparency = 0,
    TextTransparency = 0
}):Play()
TweenService:Create(buttonStroke, TweenInfo.new(0.4), {
    Transparency = 0.62
}):Play()

getStarted.Activated:Connect(function()
    if started then
        return
    end
    started = true
    removeWelcomeBubbles()
    getStarted.Active = false
    getStarted.Text = "OPENING HUB..."
    readyLabel.Text = "✓  LAUNCHING SCRIPT HUB"

    TweenService:Create(welcomeBackdrop, TweenInfo.new(0.52, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 510, 0, 300),
        BackgroundTransparency = 1
    }):Play()
    TweenService:Create(welcomeOverlay, TweenInfo.new(0.62, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        BackgroundTransparency = 1
    }):Play()
    TweenService:Create(welcomeFadeGroup, TweenInfo.new(0.52, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        GroupTransparency = 1
    }):Play()
    TweenService:Create(backdropStroke, TweenInfo.new(0.42), {
        Transparency = 1
    }):Play()

    task.wait(0.66)
    welcomeGui:Destroy()
end)

while not started do
    task.wait(0.1)
end

--==================================================
-- COLORS
--==================================================

local BG = Color3.fromRGB(13, 15, 21)
local HEADER_BG = Color3.fromRGB(17, 20, 28)

local CARD = Color3.fromRGB(23, 27, 36)
local CARD_HOVER = Color3.fromRGB(32, 38, 50)

local ICON_BG = Color3.fromRGB(31, 36, 48)

local TEXT = Color3.fromRGB(245, 247, 252)
local SUBTEXT = Color3.fromRGB(145, 153, 170)

local ACCENT = Color3.fromRGB(110, 165, 255)
local ACCENT2 = Color3.fromRGB(170, 110, 255)

local TAB_BG = Color3.fromRGB(19, 23, 31)

--==================================================
-- HELPERS
--==================================================

local function Corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = parent
    return c
end

local function Stroke(parent, color, transparency, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Transparency = transparency or 0
    s.Thickness = thickness or 1
    s.Parent = parent
    return s
end

local function Tween(obj, time, properties)
    return TweenService:Create(
        obj,
        TweenInfo.new(time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        properties
    )
end

--==================================================
-- SCRIPT DATA
--==================================================

local NoKeyScripts = {
    {
        Name = "Corolla Hub",
        Icon = "◈",
        URL = "https://raw.githubusercontent.com/7190000/Corolla-Hub/main/ch.lua"
    },
    {
        Name = "Dev Hub",
        Icon = "✦",
        URL = "https://scriptblox.com/raw/Universal-Script-Dev-script-private-223032"
    },
    {
        Name = "Zure Hub",
        Icon = "◇",
        URL = "https://scriptblox.com/raw/SALE-PAINT-OR-DIE!-Zure-Hub-Op-Blade-Ball-222915"
    },
    {
        Name = "Wings Hub(NOTE: Close the Get Key window and wait a few seconds.)",
        Icon = "◇",
        URL = "https://wings.ac/loader",
        LoadDuration = 14
    },
    {
        Name = "Makzinn Hub",
        Icon = "⚡",
        URL = "https://raw.githubusercontent.com/MagoKazinn/Makzinn_hub/main/makzinn_Hub"
    },
    {
        Name = "Allusive",
        Icon = "✧",
        Premium = true
    },
    {
        Name = "UwU",
        Icon = "♡",
        Premium = true
    }
}

local NeedKeyScripts = {
    {
        Name = "Rise Hub",
        Icon = "🔐",
        URL = "https://raw.githubusercontent.com/joshhhie/rise/refs/heads/main/loader.lua"
    }
}

--==================================================
-- SCREEN GUI
--==================================================

local gui = Instance.new("ScreenGui")
gui.Name = "BladeBallMenu"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local menuFadeGroup = Instance.new("CanvasGroup")
menuFadeGroup.Name = "MenuFadeGroup"
menuFadeGroup.Size = UDim2.fromScale(1, 1)
menuFadeGroup.BackgroundTransparency = 1
menuFadeGroup.GroupTransparency = 1
menuFadeGroup.Parent = gui

--==================================================
-- MAIN FRAME
--==================================================

local frame = Instance.new("Frame")
frame.Name = "Main"
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.Position = UDim2.fromScale(0.5, 0.5)
frame.Size = UDim2.new(0.78, 0, 0.68, 0)
frame.BackgroundColor3 = BG
frame.BorderSizePixel = 0
frame.ClipsDescendants = true
frame.Parent = menuFadeGroup

Corner(frame, 18)

local mainStroke = Stroke(
    frame,
    Color3.fromRGB(90, 125, 180),
    0.55,
    1
)

--==================================================
-- HEADER BACKGROUND
--==================================================

local headerBG = Instance.new("Frame")
headerBG.Name = "HeaderBG"
headerBG.Size = UDim2.new(1, 0, 0, 58)
headerBG.BackgroundColor3 = HEADER_BG
headerBG.BorderSizePixel = 0
headerBG.Parent = frame

local headerGradient = Instance.new("UIGradient")
headerGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 26, 37)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 18, 26))
})
headerGradient.Parent = headerBG

--==================================================
-- HEADER
--==================================================

local titleBar = Instance.new("Frame")
titleBar.Name = "Header"
titleBar.Size = UDim2.new(1, 0, 0, 58)
titleBar.BackgroundTransparency = 1
titleBar.Parent = frame

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.new(0, 18, 0, 8)
title.Size = UDim2.new(1, -100, 0, 27)
title.Font = Enum.Font.GothamBold
title.Text = "⚔️ Blade Ball Hub"
title.TextSize = 19
title.TextColor3 = TEXT
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = titleBar

local count = Instance.new("TextLabel")
count.BackgroundTransparency = 1
count.Position = UDim2.new(0, 19, 0, 33)
count.Size = UDim2.new(1, -100, 0, 15)
count.Font = Enum.Font.Gotham
count.Text = tostring(#NoKeyScripts) .. " Scripts  •  Ready"
count.TextSize = 10
count.TextColor3 = SUBTEXT
count.TextXAlignment = Enum.TextXAlignment.Left
count.Parent = titleBar

--==================================================
-- CLOSE BUTTON
--==================================================

local hideBtn = Instance.new("TextButton")
hideBtn.Size = UDim2.new(0, 32, 0, 32)
hideBtn.Position = UDim2.new(1, -43, 0, 13)
hideBtn.BackgroundColor3 = Color3.fromRGB(34, 39, 50)
hideBtn.BorderSizePixel = 0
hideBtn.Text = "×"
hideBtn.TextColor3 = TEXT
hideBtn.TextSize = 20
hideBtn.Font = Enum.Font.GothamBold
hideBtn.AutoButtonColor = false
hideBtn.Parent = titleBar

Corner(hideBtn, 9)

hideBtn.MouseEnter:Connect(function()
    Tween(hideBtn, .12, {
        BackgroundColor3 = Color3.fromRGB(65, 48, 55)
    }):Play()
end)

hideBtn.MouseLeave:Connect(function()
    Tween(hideBtn, .12, {
        BackgroundColor3 = Color3.fromRGB(34, 39, 50)
    }):Play()
end)

--==================================================
-- TAB CONTAINER
--==================================================

local tabContainer = Instance.new("Frame")
tabContainer.Name = "Tabs"
tabContainer.Position = UDim2.new(0, 14, 0, 68)
tabContainer.Size = UDim2.new(1, -28, 0, 38)
tabContainer.BackgroundColor3 = TAB_BG
tabContainer.BorderSizePixel = 0
tabContainer.Parent = frame

Corner(tabContainer, 10)

--==================================================
-- NO KEY TAB
--==================================================

local noKeyTab = Instance.new("TextButton")
noKeyTab.Size = UDim2.new(0.5, -3, 1, -6)
noKeyTab.Position = UDim2.new(0, 3, 0, 3)
noKeyTab.BackgroundColor3 = ACCENT
noKeyTab.BorderSizePixel = 0
noKeyTab.Text = "⚡  No Key"
noKeyTab.TextColor3 = Color3.fromRGB(255,255,255)
noKeyTab.TextSize = 12
noKeyTab.Font = Enum.Font.GothamBold
noKeyTab.AutoButtonColor = false
noKeyTab.Parent = tabContainer

Corner(noKeyTab, 8)

--==================================================
-- NEED KEY TAB
--==================================================

local needKeyTab = Instance.new("TextButton")
needKeyTab.Size = UDim2.new(0.5, -3, 1, -6)
needKeyTab.Position = UDim2.new(0.5, 0, 0, 3)
needKeyTab.BackgroundColor3 = Color3.fromRGB(27, 32, 42)
needKeyTab.BorderSizePixel = 0
needKeyTab.Text = "🔐  Need Key"
needKeyTab.TextColor3 = SUBTEXT
needKeyTab.TextSize = 12
needKeyTab.Font = Enum.Font.GothamBold
needKeyTab.AutoButtonColor = false
needKeyTab.Parent = tabContainer

Corner(needKeyTab, 8)

--==================================================
-- CONTENT SCROLL
--==================================================

local scroll = Instance.new("ScrollingFrame")
scroll.Name = "ScriptScroll"
scroll.Position = UDim2.new(0, 14, 0, 115)
scroll.Size = UDim2.new(1, -28, 1, -172)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = ACCENT
scroll.ScrollBarImageTransparency = 0.25
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollingDirection = Enum.ScrollingDirection.Y
scroll.Parent = frame

--==================================================
-- GRID
--==================================================

local grid = Instance.new("UIGridLayout")
grid.Name = "Grid"
grid.CellPadding = UDim2.new(0, 9, 0, 9)
grid.CellSize = UDim2.new(0.5, -5, 0, 66)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.Parent = scroll

--==================================================
-- PADDING
--==================================================

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 3)
padding.PaddingBottom = UDim.new(0, 10)
padding.PaddingLeft = UDim.new(0, 2)
padding.PaddingRight = UDim.new(0, 2)
padding.Parent = scroll

--==================================================
-- EMPTY NEED KEY MESSAGE
--==================================================

local emptyMessage = Instance.new("Frame")
emptyMessage.Name = "EmptyMessage"
emptyMessage.Size = UDim2.new(1, -28, 0, 100)
emptyMessage.Position = UDim2.new(0, 14, 0, 125)
emptyMessage.BackgroundTransparency = 1
emptyMessage.Visible = false
emptyMessage.Parent = frame

local emptyTitle = Instance.new("TextLabel")
emptyTitle.BackgroundTransparency = 1
emptyTitle.Size = UDim2.new(1, 0, 0, 25)
emptyTitle.Position = UDim2.new(0, 0, 0, 12)
emptyTitle.Text = "No scripts yet"
emptyTitle.TextColor3 = TEXT
emptyTitle.TextSize = 15
emptyTitle.Font = Enum.Font.GothamBold
emptyTitle.Parent = emptyMessage

local emptySub = Instance.new("TextLabel")
emptySub.BackgroundTransparency = 1
emptySub.Size = UDim2.new(1, 0, 0, 22)
emptySub.Position = UDim2.new(0, 0, 0, 40)
emptySub.Text = "Need Key scripts will be added soon"
emptySub.TextColor3 = SUBTEXT
emptySub.TextSize = 11
emptySub.Font = Enum.Font.Gotham
emptySub.Parent = emptyMessage

--==================================================
-- CARDS
--==================================================

local cards = {}

-- Session-only exclusion rules. Normal hubs remain usable with each other;
-- Makzinn Hub is the only mutually exclusive hub.
local sessionEnvironment = _G
pcall(function()
    if type(getgenv) == "function" then
        sessionEnvironment = getgenv()
    end
end)

local sessionState = sessionEnvironment.__BladeBallMakzinnExclusionState
if type(sessionState) ~= "table" or sessionState.Player ~= player then
    sessionState = {
        Player = player,
        MakzinnActive = false,
        MakzinnBlocked = false
    }
    sessionEnvironment.__BladeBallMakzinnExclusionState = sessionState
end

local function isScriptLocked(data)
    if not data or not data.URL then
        return false
    end

    if sessionState.MakzinnActive then
        return data.Name ~= "Makzinn Hub"
    end

    return data.Name == "Makzinn Hub" and sessionState.MakzinnBlocked
end

local function showLockedNotice(data)
    local message

    if data.Name == "Makzinn Hub" then
        message = "Makzinn Hub is disabled while another hub is running. Rejoin to use it."
    else
        message = "Cannot run: Makzinn Hub may conflict with other hubs. Rejoin first."
    end

    pcall(function()
        game.StarterGui:SetCore("SendNotification", {
            Title = "Script Unavailable",
            Text = message,
            Duration = 4
        })
    end)
end

--==================================================
-- SCRIPT LOADING SCREEN
--==================================================

local launchingScript = false

local LoadingThemes = {
    ["Makzinn Hub"] = Color3.fromRGB(95, 170, 255),
    ["Corolla Hub"] = Color3.fromRGB(90, 215, 180),
    ["Dev Hub"] = Color3.fromRGB(185, 125, 255),
    ["Zure Hub"] = Color3.fromRGB(255, 110, 140),
    ["Wings Hub"] = Color3.fromRGB(255, 190, 85),
    ["Dryx Hub"] = Color3.fromRGB(110, 210, 255)
}

local LoadingMessages = {
    "Preparing the script environment",
    "Loading required components",
    "Initializing interface modules",
    "Checking runtime compatibility",
    "Finalizing your session"
}

local function showScriptLoading(data)

    local themeColor = ACCENT

    for name, color in pairs(LoadingThemes) do
        if string.find(data.Name, name, 1, true) then
            themeColor = color
            break
        end
    end

    local loadingGui = Instance.new("ScreenGui")
    loadingGui.Name = "BladeBallLoading"
    loadingGui.IgnoreGuiInset = true
    loadingGui.ResetOnSpawn = false
    loadingGui.DisplayOrder = 100
    loadingGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    loadingGui.Parent = playerGui

    -- Background
    local overlay = Instance.new("Frame")
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.BackgroundColor3 = Color3.fromRGB(4, 7, 13)
    overlay.BackgroundTransparency = 1
    overlay.BorderSizePixel = 0
    overlay.Parent = loadingGui

    -- Glass panel
    local panel = Instance.new("Frame")
    panel.Name = "GlassPanel"
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.Position = UDim2.fromScale(0.5, 0.5)
    panel.Size = UDim2.new(0, 390, 0, 190)
    panel.BackgroundColor3 = Color3.fromRGB(24, 29, 40)
    panel.BackgroundTransparency = 1
    panel.BorderSizePixel = 0
    panel.ClipsDescendants = true
    panel.Parent = overlay

    Corner(panel, 20)
    Stroke(panel, Color3.fromRGB(255, 255, 255), 0.82, 1)

    local panelGradient = Instance.new("UIGradient")
    panelGradient.Rotation = 35
    panelGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(39, 49, 67)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(17, 21, 31))
    })
    panelGradient.Parent = panel

    -- Top accent
    local accentLine = Instance.new("Frame")
    accentLine.Size = UDim2.new(0.28, 0, 0, 2)
    accentLine.Position = UDim2.new(0.36, 0, 0, 0)
    accentLine.BackgroundColor3 = themeColor
    accentLine.BorderSizePixel = 0
    accentLine.Parent = panel
    Corner(accentLine, 3)

    -- Heading
    local heading = Instance.new("TextLabel")
    heading.BackgroundTransparency = 1
    heading.Position = UDim2.new(0, 24, 0, 19)
    heading.Size = UDim2.new(1, -48, 0, 15)
    heading.Font = Enum.Font.GothamMedium
    heading.Text = "PLEASE WAIT"
    heading.TextSize = 9
    heading.TextColor3 = Color3.fromRGB(150, 163, 184)
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.Parent = panel

    -- Script name
    local scriptName = Instance.new("TextLabel")
    scriptName.BackgroundTransparency = 1
    scriptName.Position = UDim2.new(0, 24, 0, 43)
    scriptName.Size = UDim2.new(1, -48, 0, 30)
    scriptName.Font = Enum.Font.GothamBold
    scriptName.Text = tostring(data.Icon or "◆") .. "  " .. tostring(data.Name)
    scriptName.TextSize = 17
    scriptName.TextColor3 = Color3.fromRGB(245, 247, 252)
    scriptName.TextXAlignment = Enum.TextXAlignment.Left
    scriptName.TextTruncate = Enum.TextTruncate.AtEnd
    scriptName.Parent = panel

    -- Only Makzinn Hub needs a special compatibility warning.
    if data.Name == "Makzinn Hub" then
        local warning = Instance.new("TextLabel")
        warning.Name = "MakzinnCompatibilityWarning"
        warning.BackgroundTransparency = 1
        warning.Position = UDim2.new(0, 25, 0, 76)
        warning.Size = UDim2.new(1, -50, 0, 14)
        warning.Font = Enum.Font.GothamMedium
        warning.Text = "Makzinn Hub may conflict with other hubs. Use it alone."
        warning.TextSize = 9
        warning.TextColor3 = Color3.fromRGB(255, 190, 110)
        warning.TextXAlignment = Enum.TextXAlignment.Left
        warning.TextTruncate = Enum.TextTruncate.AtEnd
        warning.Parent = panel
    end

    -- Status line
    local status = Instance.new("TextLabel")
    status.BackgroundTransparency = 1
    status.Position = UDim2.new(0, 25, 0, 91)
    status.Size = UDim2.new(1, -50, 0, 20)
    status.Font = Enum.Font.Gotham
    status.Text = ""
    status.TextSize = 10
    status.TextColor3 = Color3.fromRGB(180, 192, 210)
    status.TextXAlignment = Enum.TextXAlignment.Left
    status.TextTruncate = Enum.TextTruncate.AtEnd
    status.Parent = panel

    -- Progress background
    local barBG = Instance.new("Frame")
    barBG.Position = UDim2.new(0, 24, 0, 132)
    barBG.Size = UDim2.new(1, -48, 0, 5)
    barBG.BackgroundColor3 = Color3.fromRGB(65, 73, 89)
    barBG.BackgroundTransparency = 0.35
    barBG.BorderSizePixel = 0
    barBG.ClipsDescendants = true
    barBG.Parent = panel
    Corner(barBG, 5)

    -- Progress fill
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(0, 0, 1, 0)
    bar.BackgroundColor3 = themeColor
    bar.BorderSizePixel = 0
    bar.Parent = barBG
    Corner(bar, 5)

    -- Percentage
    local percentage = Instance.new("TextLabel")
    percentage.BackgroundTransparency = 1
    percentage.Position = UDim2.new(0, 24, 0, 146)
    percentage.Size = UDim2.new(0.5, 0, 0, 16)
    percentage.Font = Enum.Font.GothamBold
    percentage.Text = "0%"
    percentage.TextSize = 10
    percentage.TextColor3 = Color3.fromRGB(235, 240, 248)
    percentage.TextXAlignment = Enum.TextXAlignment.Left
    percentage.Parent = panel

    local stateLabel = Instance.new("TextLabel")
    stateLabel.BackgroundTransparency = 1
    stateLabel.Position = UDim2.new(0.5, 0, 0, 146)
    stateLabel.Size = UDim2.new(0.5, -24, 0, 16)
    stateLabel.Font = Enum.Font.GothamMedium
    stateLabel.Text = "LOADING"
    stateLabel.TextSize = 8
    stateLabel.TextColor3 = themeColor
    stateLabel.TextXAlignment = Enum.TextXAlignment.Right
    stateLabel.Parent = panel

    -- Fade in
    Tween(overlay, 0.25, {
        BackgroundTransparency = 0.28
    }):Play()

    Tween(panel, 0.3, {
        BackgroundTransparency = 0.16
    }):Play()

    -- Duration: default 9 seconds.
    -- Wings Hub: 14 seconds.
    -- Dryx Hub: 13 seconds.
    local duration = tonumber(data.LoadDuration) or 9

    local startedAt = os.clock()
    local lastMessage = 0
    local lastPercent = -1

    local messageDuration = duration / #LoadingMessages

    -- Smooth progress animation
    while true do
        local elapsed = os.clock() - startedAt
        local rawProgress = math.clamp(elapsed / duration, 0, 1)

        -- Smooth progression without sudden jumps.
        local progress = rawProgress

        local percent = math.floor(progress * 100)

        if percent ~= lastPercent then
            lastPercent = percent
            percentage.Text = tostring(percent) .. "%"
        end

        -- Update bar continuously for smoother movement.
        bar.Size = UDim2.new(progress, 0, 1, 0)

        -- Status messages
        local messageIndex = math.min(
            #LoadingMessages,
            math.floor(elapsed / messageDuration) + 1
        )

        if messageIndex ~= lastMessage then
            lastMessage = messageIndex
            status.TextTransparency = 1
            status.Text = LoadingMessages[messageIndex]

            Tween(status, 0.2, {
                TextTransparency = 0
            }):Play()
        end

        if rawProgress >= 1 then
            break
        end

        task.wait(0.05)
    end

    percentage.Text = "100%"
    bar.Size = UDim2.new(1, 0, 1, 0)
    stateLabel.Text = "READY"

    status.Text = "Launching " .. tostring(data.Name) .. "..."
    status.TextTransparency = 0

    task.wait(0.25)

    -- Fade out
    Tween(panel, 0.2, {
        BackgroundTransparency = 1
    }):Play()

    Tween(overlay, 0.2, {
        BackgroundTransparency = 1
    }):Play()

    task.wait(0.22)
    loadingGui:Destroy()
end

--==================================================
-- CLEAR CARDS
--==================================================

local function clearCards()
    for _, item in ipairs(cards) do
        if item.Button then
            item.Button:Destroy()
        end
    end

    table.clear(cards)
end

--==================================================
-- CREATE CARD
--==================================================

local function createCard(data, index)

    local card = Instance.new("TextButton")
    card.Name = "Card_" .. data.Name
    card.Text = ""
    card.AutoButtonColor = false
    card.BackgroundColor3 = CARD
    card.BorderSizePixel = 0
    card.LayoutOrder = index
    card.Parent = scroll

    Corner(card, 12)

    local cardStroke = Stroke(
        card,
        Color3.fromRGB(70, 78, 98),
        0.78,
        1
    )

    -- ICON BOX
    local iconBox = Instance.new("Frame")
    iconBox.Size = UDim2.new(0, 42, 0, 42)
    iconBox.Position = UDim2.new(0, 10, 0.5, -21)
    iconBox.BackgroundColor3 = ICON_BG
    iconBox.BorderSizePixel = 0
    iconBox.Parent = card

    Corner(iconBox, 11)

    local iconGradient = Instance.new("UIGradient")
    iconGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(38, 44, 58)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 32, 43))
    })
    iconGradient.Rotation = 90
    iconGradient.Parent = iconBox

    local icon = Instance.new("TextLabel")
    icon.BackgroundTransparency = 1
    icon.Size = UDim2.fromScale(1, 1)
    icon.Text = data.Icon
    icon.TextSize = 19
    icon.Font = Enum.Font.GothamBold
    icon.TextColor3 = TEXT
    icon.Parent = iconBox

    -- NAME
    local name = Instance.new("TextLabel")
    name.BackgroundTransparency = 1
    name.Position = UDim2.new(0, 62, 0, 0)
    name.Size = UDim2.new(1, -100, 1, 0)
    name.Font = Enum.Font.GothamSemibold
    name.Text = data.Name
    name.TextSize = 13
    name.TextColor3 = TEXT
    name.TextXAlignment = Enum.TextXAlignment.Left
    name.TextTruncate = Enum.TextTruncate.AtEnd
    name.Parent = card

    -- PREMIUM BADGE
    local premiumBadge

    if data.Premium then
        premiumBadge = Instance.new("TextLabel")
        premiumBadge.BackgroundTransparency = 1
        premiumBadge.AnchorPoint = Vector2.new(1, 0.5)
        premiumBadge.Position = UDim2.new(1, -32, 0.5, 0)
        premiumBadge.Size = UDim2.new(0, 52, 0, 18)
        premiumBadge.Text = "PREMIUM"
        premiumBadge.TextColor3 = Color3.fromRGB(205, 170, 255)
        premiumBadge.TextSize = 8
        premiumBadge.Font = Enum.Font.GothamBold
        premiumBadge.Parent = card
    end

    -- ARROW
    local arrow = Instance.new("TextLabel")
    arrow.BackgroundTransparency = 1
    arrow.AnchorPoint = Vector2.new(1, 0.5)
    arrow.Position = UDim2.new(1, -11, 0.5, 0)
    arrow.Size = UDim2.new(0, 20, 0, 25)
    arrow.Text = "›"
    arrow.TextColor3 = SUBTEXT
    arrow.TextSize = 20
    arrow.Font = Enum.Font.GothamBold
    arrow.Parent = card

    -- PREMIUM LOOK
    if data.Premium then
        card.BackgroundColor3 = Color3.fromRGB(30, 26, 42)

        local premiumGradient = Instance.new("UIGradient")
        premiumGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 29, 53)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 31, 46))
        })
        premiumGradient.Parent = card

        cardStroke.Color = Color3.fromRGB(175, 125, 255)
        cardStroke.Transparency = 0.65
    end

    local cardData = {
        Button = card,
        Data = data,
        Stroke = cardStroke,
        Arrow = arrow,
        IconBox = iconBox,
        Icon = icon,
        Name = name
    }

    table.insert(cards, cardData)

    local function updateScriptLockVisuals()
        for _, item in ipairs(cards) do
            local itemData = item.Data
            if itemData and itemData.URL then
                local locked = isScriptLocked(itemData)
                local isMakzinnActive = sessionState.MakzinnActive
                    and itemData.Name == "Makzinn Hub"

                item.Button.BackgroundColor3 = locked
                    and Color3.fromRGB(10, 12, 17)
                    or CARD
                item.Button.BackgroundTransparency = locked and 0.28 or 0
                item.Stroke.Transparency = locked and 0.92 or 0.78
                item.Stroke.Color = locked
                    and Color3.fromRGB(35, 39, 48)
                    or Color3.fromRGB(70, 78, 98)
                item.Icon.TextColor3 = locked
                    and Color3.fromRGB(75, 79, 88)
                    or TEXT
                item.Name.TextColor3 = locked
                    and Color3.fromRGB(82, 87, 98)
                    or TEXT
                item.Arrow.TextColor3 = locked
                    and Color3.fromRGB(65, 70, 80)
                    or SUBTEXT
                item.IconBox.BackgroundColor3 = locked
                    and Color3.fromRGB(15, 17, 22)
                    or ICON_BG

                if isMakzinnActive then
                    item.Button.BackgroundColor3 = CARD
                    item.Button.BackgroundTransparency = 0
                end
            end
        end
    end

    updateScriptLockVisuals()

    -- HOVER
    card.MouseEnter:Connect(function()
        if isScriptLocked(data) then
            return
        end

        Tween(card, .13, {
            BackgroundColor3 = data.Premium
                and Color3.fromRGB(48, 34, 62)
                or CARD_HOVER
        }):Play()

        Tween(cardStroke, .13, {
            Transparency = 0.2,
            Color = data.Premium
                and Color3.fromRGB(210, 165, 255)
                or ACCENT
        }):Play()

        Tween(iconBox, .13, {
            BackgroundColor3 = Color3.fromRGB(43, 50, 67)
        }):Play()

        Tween(arrow, .13, {
            TextColor3 = data.Premium
                and Color3.fromRGB(210, 165, 255)
                or ACCENT,
            Position = UDim2.new(1, -7, 0.5, 0)
        }):Play()
    end)

    card.MouseLeave:Connect(function()
        if isScriptLocked(data) then
            updateScriptLockVisuals()
            return
        end

        Tween(card, .13, {
            BackgroundColor3 = data.Premium
                and Color3.fromRGB(30, 26, 42)
                or CARD
        }):Play()

        Tween(cardStroke, .13, {
            Transparency = data.Premium and 0.65 or 0.78,
            Color = data.Premium
                and Color3.fromRGB(175, 125, 255)
                or Color3.fromRGB(70, 78, 98)
        }):Play()

        Tween(iconBox, .13, {
            BackgroundColor3 = ICON_BG
        }):Play()

        Tween(arrow, .13, {
            TextColor3 = SUBTEXT,
            Position = UDim2.new(1, -11, 0.5, 0)
        }):Play()
    end)

    -- CLICK
    card.Activated:Connect(function()

        if data.URL and isScriptLocked(data) then
            click(card)
            showLockedNotice(data)
            return
        end

        if data.URL and data.Name == "Makzinn Hub" and sessionState.MakzinnActive then
            click(card)
            pcall(function()
                game.StarterGui:SetCore("SendNotification", {
                    Title = "Makzinn Hub",
                    Text = "Makzinn Hub is already selected. Rejoin to reset.",
                    Duration = 4
                })
            end)
            return
        end

        if launchingScript then
            return
        end

        click(card)

        Tween(card, .07, {
            BackgroundColor3 = Color3.fromRGB(40, 46, 60)
        }):Play()

        Tween(iconBox, .07, {
            Size = UDim2.new(0, 38, 0, 38),
            Position = UDim2.new(0, 12, 0.5, -19)
        }):Play()

        task.wait(.07)

        Tween(card, .1, {
            BackgroundColor3 = data.Premium
                and Color3.fromRGB(48, 34, 62)
                or CARD_HOVER
        }):Play()

        Tween(iconBox, .1, {
            Size = UDim2.new(0, 42, 0, 42),
            Position = UDim2.new(0, 10, 0.5, -21)
        }):Play()

        -- PREMIUM
        if data.Premium then
            if setclipboard then
                setclipboard("https://www.youtube.com/@RetRt-n9d")
            end

            game.StarterGui:SetCore("SendNotification", {
                Title = "Premium",
                Text = "Follow YouTube and TikTok for update",
                Duration = 4
            })

            return
        end

        -- NORMAL SCRIPT
        if data.URL then

            if data.Name == "Makzinn Hub" then
                sessionState.MakzinnActive = true
                sessionState.MakzinnBlocked = false
            else
                -- Any regular hub disables Makzinn only; other regular hubs stay usable.
                sessionState.MakzinnBlocked = true
            end
            updateScriptLockVisuals()
            launchingScript = true

            task.spawn(function()

                local success, err = pcall(function()

                    showScriptLoading(data)

                    loadstring(game:HttpGet(data.URL))()

                end)

                if not success then
                    warn(
                        "[Blade Ball Hub] " ..
                        tostring(data.Name) ..
                        " error: " ..
                        tostring(err)
                    )

                    pcall(function()
                        game.StarterGui:SetCore("SendNotification", {
                            Title = "Script Error",
                            Text = data.Name .. " failed to load.",
                            Duration = 4
                        })
                    end)
                end

                launchingScript = false
            end)
        end
    end)
end

--==================================================
-- CREATE NO KEY CARDS
--==================================================

local function showNoKey()

    clearCards()

    emptyMessage.Visible = false
    scroll.Visible = true

    for i, data in ipairs(NoKeyScripts) do
        createCard(data, i)
    end

    task.defer(function()
        scroll.CanvasSize = UDim2.new(
            0, 0, 0, grid.AbsoluteContentSize.Y + 18
        )
    end)
end

--==================================================
-- NEED KEY
--==================================================

local function showNeedKey()

    clearCards()

    emptyMessage.Visible = false
    scroll.Visible = true

    for i, data in ipairs(NeedKeyScripts) do
        createCard(data, i)
    end

    task.defer(function()
        scroll.CanvasSize = UDim2.new(
            0, 0, 0, grid.AbsoluteContentSize.Y + 18
        )
    end)
end

--==================================================
-- TAB COLORS
--==================================================

local function activateNoKey()

    Tween(noKeyTab, .15, {
        BackgroundColor3 = ACCENT,
        TextColor3 = Color3.fromRGB(255,255,255)
    }):Play()

    Tween(needKeyTab, .15, {
        BackgroundColor3 = Color3.fromRGB(27, 32, 42),
        TextColor3 = SUBTEXT
    }):Play()

    showNoKey()
end

local function activateNeedKey()

    Tween(noKeyTab, .15, {
        BackgroundColor3 = Color3.fromRGB(27, 32, 42),
        TextColor3 = SUBTEXT
    }):Play()

    Tween(needKeyTab, .15, {
        BackgroundColor3 = ACCENT2,
        TextColor3 = Color3.fromRGB(255,255,255)
    }):Play()

    showNeedKey()
end

noKeyTab.Activated:Connect(function()
    click(noKeyTab)
    activateNoKey()
end)

needKeyTab.Activated:Connect(function()
    click(needKeyTab)
    activateNeedKey()
end)

--==================================================
-- FOOTER
--==================================================

local footerY = -38

--==================================================
-- TIKTOK
--==================================================

local tiktok = Instance.new("TextButton")
tiktok.Size = UDim2.new(0.32, -5, 0, 28)
tiktok.Position = UDim2.new(0, 10, 1, footerY)
tiktok.Text = "TikTok"
tiktok.Font = Enum.Font.GothamBold
tiktok.TextSize = 13
tiktok.TextColor3 = Color3.new(1,1,1)
tiktok.BackgroundColor3 = Color3.fromRGB(255, 0, 128)
tiktok.AutoButtonColor = false
tiktok.Parent = frame

Corner(tiktok, 8)

tiktok.MouseEnter:Connect(function()
    Tween(tiktok, .12, {
        BackgroundColor3 = Color3.fromRGB(255, 40, 155)
    }):Play()
end)

tiktok.MouseLeave:Connect(function()
    Tween(tiktok, .12, {
        BackgroundColor3 = Color3.fromRGB(255, 0, 128)
    }):Play()
end)

tiktok.Activated:Connect(function()
    click(tiktok)

    if setclipboard then
        setclipboard("www.tiktok.com/@kioro0")
    end

    game.StarterGui:SetCore("SendNotification", {
        Title = "Copied!",
        Text = "TikTok copied.",
        Duration = 4
    })
end)

--==================================================
-- YOUTUBE
--==================================================

local youtube = Instance.new("TextButton")
youtube.Size = UDim2.new(0.32, -5, 0, 28)
youtube.Position = UDim2.new(0.68, 0, 1, footerY)
youtube.Text = "YouTube"
youtube.Font = Enum.Font.GothamBold
youtube.TextSize = 13
youtube.TextColor3 = Color3.new(1,1,1)
youtube.BackgroundColor3 = Color3.fromRGB(255,0,0)
youtube.AutoButtonColor = false
youtube.Parent = frame

Corner(youtube, 8)

youtube.MouseEnter:Connect(function()
    Tween(youtube, .12, {
        BackgroundColor3 = Color3.fromRGB(255, 35, 35)
    }):Play()
end)

youtube.MouseLeave:Connect(function()
    Tween(youtube, .12, {
        BackgroundColor3 = Color3.fromRGB(255,0,0)
    }):Play()
end)

youtube.Activated:Connect(function()
    click(youtube)

    if setclipboard then
        setclipboard("https://www.youtube.com/@RetRt-n9d")
    end

    game.StarterGui:SetCore("SendNotification", {
        Title = "Copied!",
        Text = "YouTube copied.",
        Duration = 4
    })
end)

--==================================================
-- RESPONSIVE GRID
--==================================================

local function updateGrid()

    local width = frame.AbsoluteSize.X

    if width < 500 then
        grid.CellSize = UDim2.new(1, -2, 0, 66)
    elseif width < 850 then
        grid.CellSize = UDim2.new(0.5, -5, 0, 66)
    else
        grid.CellSize = UDim2.new(0.5, -5, 0, 66)
    end

    task.defer(function()
        scroll.CanvasSize = UDim2.new(
            0, 0, 0, grid.AbsoluteContentSize.Y + 18
        )
    end)
end

frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateGrid)

grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    if scroll.Visible then
        scroll.CanvasSize = UDim2.new(
            0, 0, 0, grid.AbsoluteContentSize.Y + 18
        )
    end
end)

task.defer(updateGrid)

--==================================================
-- REOPEN BUTTON
--==================================================

local reopen = Instance.new("TextButton")
reopen.Name = "Reopen"
reopen.AnchorPoint = Vector2.new(0, 0.5)
reopen.Position = UDim2.new(0, 18, 0.7, 0)
reopen.Size = UDim2.new(0, 48, 0, 48)
reopen.BackgroundColor3 = Color3.fromRGB(24,28,38)
reopen.BorderSizePixel = 0
reopen.Text = "B"
reopen.TextColor3 = TEXT
reopen.TextSize = 20
reopen.Font = Enum.Font.GothamBold
reopen.Visible = false
reopen.AutoButtonColor = false
reopen.Parent = gui

Corner(reopen, 24)

local reopenStroke = Stroke(reopen, ACCENT, 0.45, 1)

--==================================================
-- REOPEN HOVER
--==================================================

reopen.MouseEnter:Connect(function()
    Tween(reopen, .13, {
        BackgroundColor3 = Color3.fromRGB(37,44,59)
    }):Play()

    Tween(reopenStroke, .13, {
        Transparency = 0.05
    }):Play()
end)

reopen.MouseLeave:Connect(function()
    Tween(reopen, .13, {
        BackgroundColor3 = Color3.fromRGB(24,28,38)
    }):Play()

    Tween(reopenStroke, .13, {
        Transparency = 0.45
    }):Play()
end)

--==================================================
-- MINIMIZE
--==================================================

hideBtn.Activated:Connect(function()
    click(hideBtn)

    Tween(frame, .18, {
        Size = UDim2.new(
            frame.Size.X.Scale,
            frame.Size.X.Offset,
            0,
            0
        )
    }):Play()

    task.wait(.18)

    frame.Visible = false
    reopen.Visible = true
end)

--==================================================
-- REOPEN
--==================================================

reopen.Activated:Connect(function()
    click(reopen)

    reopen.Visible = false
    frame.Visible = true

    frame.Size = UDim2.new(0.78, 0, 0, 0)

    Tween(frame, .24, {
        Size = UDim2.new(0.78, 0, 0.68, 0)
    }):Play()
end)

--==================================================
-- DRAG SYSTEM
--==================================================

local dragging = false
local dragStart
local startPos

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if not dragging then
        return
    end

    if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local delta = input.Position - dragStart

    frame.Position = UDim2.new(
        startPos.X.Scale,
        startPos.X.Offset + delta.X,
        startPos.Y.Scale,
        startPos.Y.Offset + delta.Y
    )
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = false
    end
end)

--==================================================
-- REOPEN BUTTON DRAG
--==================================================

local reopenDragging = false
local reopenDragStart
local reopenStartPosition

reopen.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        reopenDragging = true
        reopenDragStart = input.Position
        reopenStartPosition = reopen.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if not reopenDragging then
        return
    end

    if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local delta = input.Position - reopenDragStart

    reopen.Position = UDim2.new(
        reopenStartPosition.X.Scale,
        reopenStartPosition.X.Offset + delta.X,
        reopenStartPosition.Y.Scale,
        reopenStartPosition.Y.Offset + delta.Y
    )
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        reopenDragging = false
    end
end)

--==================================================
-- OPEN ANIMATION
--==================================================

frame.Size = UDim2.new(0.74, 0, 0.04, 0)
frame.Position = UDim2.new(0.5, 0, 0.53, 0)

TweenService:Create(menuFadeGroup, TweenInfo.new(0.9, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    GroupTransparency = 0
}):Play()

Tween(frame, 1.05, {
    Size = UDim2.new(0.78, 0, 0.68, 0),
    Position = UDim2.fromScale(0.5, 0.5)
}):Play()

--==================================================
-- START WITH NO KEY
--==================================================

activateNoKey()

--==================================================
-- FINAL
--==================================================

print(
    "[Blade Ball Hub] UI loaded - " ..
    tostring(#NoKeyScripts) ..
    " No Key scripts"
)
