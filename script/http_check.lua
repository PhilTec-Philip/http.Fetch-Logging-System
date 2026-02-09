-- Store the original functions
local originalHttpFetch = http.Fetch
local originalHttpPost = http.Post

-- Define a function to normalize paths for better display
local function NormalizePath(path)
    return string.Replace(path, "\\", "/")
end

-- Override http.Fetch
http.Fetch = function(url, onSuccess, onFailure, headers)
    local sourceFile = NormalizePath(debug.getinfo(2, "S").short_src) -- Get and normalize the source file path
    print("[HTTP Fetch] URL:", url)
    print("Source File:", sourceFile)
    if headers then
        print("Headers:")
        PrintTable(headers)
    end
    return originalHttpFetch(url, onSuccess, onFailure, headers)
end

-- Override http.Post
http.Post = function(url, parameters, onSuccess, onFailure, headers)
    local sourceFile = NormalizePath(debug.getinfo(2, "S").short_src) -- Get and normalize the source file path
    print("[HTTP Post] URL:", url)
    print("Source File:", sourceFile)
    if parameters then
        print("Parameters:")
        PrintTable(parameters)
    end
    if headers then
        print("Headers:")
        PrintTable(headers)
    end
    return originalHttpPost(url, parameters, onSuccess, onFailure, headers)
end
