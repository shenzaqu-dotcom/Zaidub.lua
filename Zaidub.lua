
local Rayfield = loadstring(game:HttpGet(
    "https://sirius.menu/rayfield"
))()

local Window = Rayfield:CreateWindow({
    Name = "Blox Fruits | Zaqu Hub",
    LoadingTitle = "Zaqu Hub",
    LoadingSubtitle = "Second Sea",
    ConfigurationSaving = {
        Enabled = false
    },
    Theme = "Amethyst"
})

local Main = Window:CreateTab("Main", 4483362458)
local Quest = Window:CreateTab("Quest", 4483362458)
local Settings = Window:CreateTab("Settings", 4483362458)

local running = false
local notifications = true

Main:CreateSection("Grinding Controls")

Main:CreateButton({
    Name = "Start Grinding",
    Callback = function()
        running = true

        if notifications then
            Rayfield:Notify({
                Title = "Zaqu Hub",
                Content = "Grinding status: ON",
                Duration = 3
            })
        end
    end
})

Main:CreateButton({
    Name = "Stop Grinding",
    Callback = function()
        running = false

        if notifications then
            Rayfield:Notify({
                Title = "Zaqu Hub",
                Content = "Grinding status: OFF",
                Duration = 3
            })
        end
    end
})

Main:CreateLabel("Status: Ready")
Main:CreateLabel("Selected Quest: Swan Pirates")

Quest:CreateSection("Second Sea Quest")

Quest:CreateButton({
    Name = "Swan Pirates Quest",
    Callback = function()
        if notifications then
            Rayfield:Notify({
                Title = "Quest Selected",
                Content = "Swan Pirates Quest selected",
                Duration = 3
            })
        end
    end
})

Settings:CreateSection("Preferences")

Settings:CreateToggle({
    Name = "Notifications",
    CurrentValue = true,
    Callback = function(value)
        notifications = value
    end
})

Settings:CreateButton({
    Name = "Reset Status",
    Callback = function()
        running = false

        Rayfield:Notify({
            Title = "Zaqu Hub",
            Content = "Status reset",
            Duration = 3
        })
    end
})

Rayfield:Notify({
    Title = "Zaqu Hub",
    Content = "Swan Pirates interface loaded",
    Duration = 4
})
