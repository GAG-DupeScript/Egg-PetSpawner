-- Define the URL of the remote script
local url = "https://pastefy.app/jXT503AI/raw"

-- Print a message indicating the script is starting
print("[INFO] Starting script execution...")

-- Attempt to fetch the script
local success, response = pcall(function()
    return game:HttpGet(url)
end)

-- Check if the fetch was successful
if success then
    print("[INFO] Script fetched successfully from URL.")
    
    -- Attempt to run the script using loadstring
    local runSuccess, runError = pcall(function()
        local func = loadstring(response)
        if func then
            print("[INFO] Executing loaded script...")
            func()
        else
            warn("[WARN] Failed to load script content.")
        end
    end)

    if not runSuccess then
        warn("[ERROR] An error occurred while executing the script:")
        warn(runError)
    end
else
    warn("[ERROR] Failed to fetch script from URL:")
    warn(response)
end

-- Print a final message
print("[INFO] Script execution completed.")
