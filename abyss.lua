-- Auto Sell (ProximityPrompt + Keypress "1")
Tab:CreateToggle({
   Name = "Auto Sell",
   CurrentValue = false,
   Callback = function(state)
      getgenv().AutoSell = state
      while getgenv().AutoSell do
         -- Fire the proximity prompt (change path to your NPC prompt)
         local prompt = game.Workspace.NPCS.SellNPC.Head:FindFirstChildOfClass("ProximityPrompt")
         if prompt then
            fireproximityprompt(prompt)
            -- Press key "1" to trigger Sell All option
            game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.One, false, game)
            task.wait(0.1)
            game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.One, false, game)
         end
         task.wait(3) -- delay between auto sells
      end
   end,
})
