local HttpService = game:GetService("HttpService")

local repo = "zck1412/REPO"
local folder = "modules"

local url = "https://api.github.com/repos/"..repo.."/contents/"..folder

local response = game:HttpGet(url)
local files = HttpService:JSONDecode(response)

for _,file in ipairs(files) do

    if file.type == "file" and file.name:sub(-4) == ".lua" then

        local scriptSource = game:HttpGet(file.download_url)
        loadstring(scriptSource)()

    end

end