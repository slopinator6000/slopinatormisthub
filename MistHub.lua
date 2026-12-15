--[[

    Milenium Library
  
]]

-- Variables 
    local uis = game:GetService("UserInputService") 
    local players = game:GetService("Players") 
    local ws = game:GetService("Workspace")
    local rs = game:GetService("ReplicatedStorage")
    local http_service = game:GetService("HttpService")
    local gui_service = game:GetService("GuiService")
    local lighting = game:GetService("Lighting")
    local run = game:GetService("RunService")
    local stats = game:GetService("Stats")
    local coregui = game:GetService("CoreGui")
    local debris = game:GetService("Debris")
    local tween_service = game:GetService("TweenService")
    local sound_service = game:GetService("SoundService")

    local vec2 = Vector2.new
    local vec3 = Vector3.new
    local dim2 = UDim2.new
    local dim = UDim.new 
    local rect = Rect.new
    local cfr = CFrame.new
    local empty_cfr = cfr()
    local point_object_space = empty_cfr.PointToObjectSpace
    local angle = CFrame.Angles
    local dim_offset = UDim2.fromOffset

    local color = Color3.new
    local rgb = Color3.fromRGB
    local hex = Color3.fromHex
    local hsv = Color3.fromHSV
    local rgbseq = ColorSequence.new
    local rgbkey = ColorSequenceKeypoint.new
    local numseq = NumberSequence.new
    local numkey = NumberSequenceKeypoint.new

    local camera = ws.CurrentCamera
    local lp = players.LocalPlayer 
    local mouse = lp:GetMouse() 
    local gui_offset = gui_service:GetGuiInset().Y

    local max = math.max 
    local floor = math.floor 
    local min = math.min 
    local abs = math.abs 
    local noise = math.noise
    local rad = math.rad 
    local random = math.random 
    local pow = math.pow 
    local sin = math.sin 
    local pi = math.pi 
    local tan = math.tan 
    local atan2 = math.atan2 
    local clamp = math.clamp 

    local insert = table.insert 
    local find = table.find 
    local remove = table.remove
    local concat = table.concat
-- 

-- Library init
    getgenv().library = {
        directory = "milenium",
        folders = {
            "/fonts",
            "/configs",
        },
        flags = {},
        config_flags = {},
        connections = {},   
        notifications = {notifs = {}},
        current_open; 
    }

    local themes = {
        preset = {
            accent = rgb(155, 150, 219),
        }, 

        utility = {
            accent = {
                BackgroundColor3 = {}, 	
                TextColor3 = {}, 
                ImageColor3 = {}, 
                ScrollBarImageColor3 = {} 
            },
        }
    }

    local keys = {
        [Enum.KeyCode.LeftShift] = "LS",
        [Enum.KeyCode.RightShift] = "RS",
        [Enum.KeyCode.LeftControl] = "LC",
        [Enum.KeyCode.RightControl] = "RC",
        [Enum.KeyCode.Insert] = "INS",
        [Enum.KeyCode.Backspace] = "BS",
        [Enum.KeyCode.Return] = "Ent",
        [Enum.KeyCode.LeftAlt] = "LA",
        [Enum.KeyCode.RightAlt] = "RA",
        [Enum.KeyCode.CapsLock] = "CAPS",
        [Enum.KeyCode.One] = "1",
        [Enum.KeyCode.Two] = "2",
        [Enum.KeyCode.Three] = "3",
        [Enum.KeyCode.Four] = "4",
        [Enum.KeyCode.Five] = "5",
        [Enum.KeyCode.Six] = "6",
        [Enum.KeyCode.Seven] = "7",
        [Enum.KeyCode.Eight] = "8",
        [Enum.KeyCode.Nine] = "9",
        [Enum.KeyCode.Zero] = "0",
        [Enum.KeyCode.KeypadOne] = "Num1",
        [Enum.KeyCode.KeypadTwo] = "Num2",
        [Enum.KeyCode.KeypadThree] = "Num3",
        [Enum.KeyCode.KeypadFour] = "Num4",
        [Enum.KeyCode.KeypadFive] = "Num5",
        [Enum.KeyCode.KeypadSix] = "Num6",
        [Enum.KeyCode.KeypadSeven] = "Num7",
        [Enum.KeyCode.KeypadEight] = "Num8",
        [Enum.KeyCode.KeypadNine] = "Num9",
        [Enum.KeyCode.KeypadZero] = "Num0",
        [Enum.KeyCode.Minus] = "-",
        [Enum.KeyCode.Equals] = "=",
        [Enum.KeyCode.Tilde] = "~",
        [Enum.KeyCode.LeftBracket] = "[",
        [Enum.KeyCode.RightBracket] = "]",
        [Enum.KeyCode.RightParenthesis] = ")",
        [Enum.KeyCode.LeftParenthesis] = "(",
        [Enum.KeyCode.Semicolon] = ",",
        [Enum.KeyCode.Quote] = "'",
        [Enum.KeyCode.BackSlash] = "\\",
        [Enum.KeyCode.Comma] = ",",
        [Enum.KeyCode.Period] = ".",
        [Enum.KeyCode.Slash] = "/",
        [Enum.KeyCode.Asterisk] = "*",
        [Enum.KeyCode.Plus] = "+",
        [Enum.KeyCode.Period] = ".",
        [Enum.KeyCode.Backquote] = "`",
        [Enum.UserInputType.MouseButton1] = "MB1",
        [Enum.UserInputType.MouseButton2] = "MB2",
        [Enum.UserInputType.MouseButton3] = "MB3",
        [Enum.KeyCode.Escape] = "ESC",
        [Enum.KeyCode.Space] = "SPC",
    }
        
    library.__index = library

    for _, path in next, library.folders do 
        makefolder(library.directory .. path)
    end

    local flags = library.flags 
    local config_flags = library.config_flags
    local notifications = library.notifications 

    local fonts = {}; do
        function Register_Font(Name, Weight, Style, Asset)
            if not isfile(Asset.Id) then
                writefile(Asset.Id, Asset.Font)
            end

            if isfile(Name .. ".font") then
                delfile(Name .. ".font")
            end

            local Data = {
                name = Name,
                faces = {
                    {
                        name = "Normal",
                        weight = Weight,
                        style = Style,
                        assetId = getcustomasset(Asset.Id),
                    },
                },
            }

            writefile(Name .. ".font", http_service:JSONEncode(Data))

            return getcustomasset(Name .. ".font");
        end
        
        local Medium = Register_Font("Medium", 200, "Normal", {
            Id = "Medium.ttf",
            Font = game:HttpGet("https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Inter_28pt-Medium.ttf"),
        })

        local SemiBold = Register_Font("SemiBold", 200, "Normal", {
            Id = "SemiBold.ttf",
            Font = game:HttpGet("https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Inter_28pt-SemiBold.ttf"),
        })

        fonts = {
            small = Font.new(Medium, Enum.FontWeight.Regular, Enum.FontStyle.Normal);
            font = Font.new(SemiBold, Enum.FontWeight.Regular, Enum.FontStyle.Normal);
        }
    end
--

-- Library functions 
    -- Misc functions
        function library:tween(obj, properties, easing_style, time) 
            local tween = tween_service:Create(obj, TweenInfo.new(time or 0.25, easing_style or Enum.EasingStyle.Quint, Enum.EasingDirection.InOut, 0, false, 0), properties):Play()
                
            return tween
        end

        function library:resizify(frame) 
            local Frame = Instance.new("TextButton")
            Frame.Position = dim2(1, -10, 1, -10)
            Frame.BorderColor3 = rgb(0, 0, 0)
            Frame.Size = dim2(0, 10, 0, 10)
            Frame.BorderSizePixel = 0
            Frame.BackgroundColor3 = rgb(255, 255, 255)
            Frame.Parent = frame
            Frame.BackgroundTransparency = 1 
            Frame.Text = ""

            local resizing = false 
            local start_size 
            local start 
            local og_size = frame.Size  

            Frame.InputBegan:Connect(function(input)
                if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                    resizing = true
                    start = input.Position
                    start_size = frame.Size
                end
            end)

            Frame.InputEnded:Connect(function(input)
                if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                    resizing = false
                end
            end)

            library:connection(uis.InputChanged, function(input, game_event) 
                if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local viewport_x = camera.ViewportSize.X
                    local viewport_y = camera.ViewportSize.Y

                    local current_size = dim2(
                        start_size.X.Scale,
                        math.clamp(
                            start_size.X.Offset + (input.Position.X - start.X),
                            og_size.X.Offset,
                            math.max(viewport_x, og_size.X.Offset)
                        ),
                        start_size.Y.Scale,
                        math.clamp(
                            start_size.Y.Offset + (input.Position.Y - start.Y),
                            og_size.Y.Offset,
                            math.max(viewport_y, og_size.Y.Offset)
                        )
                    )

                    library:tween(frame, {Size = current_size}, Enum.EasingStyle.Linear, 0.05)
                end
            end)
        end 

        function fag(tbl)
            local Size = 0
            
            for _ in tbl do
                Size = Size + 1
            end
        
            return Size
        end
        
        function library:next_flag()
            local index = fag(library.flags) + 1;
            local str = string.format("flagnumber%s", index)
            
            return str;
        end 

        function library:mouse_in_frame(uiobject)
            local y_cond = uiobject.AbsolutePosition.Y <= mouse.Y and mouse.Y <= uiobject.AbsolutePosition.Y + uiobject.AbsoluteSize.Y
            local x_cond = uiobject.AbsolutePosition.X <= mouse.X and mouse.X <= uiobject.AbsolutePosition.X + uiobject.AbsoluteSize.X

            return (y_cond and x_cond)
        end

        function library:draggify(frame)
            local dragging = false 
            local start_size = frame.Position
            local start 

            frame.InputBegan:Connect(function(input)
                if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                    dragging = true
                    start = input.Position
                    start_size = frame.Position
                end
            end)

            frame.InputEnded:Connect(function(input)
                if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                    dragging = false
                end
            end)

            library:connection(uis.InputChanged, function(input, game_event) 
                if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local viewport_x = camera.ViewportSize.X
                    local viewport_y = camera.ViewportSize.Y

                    local current_position = dim2(
                        0,
                        clamp(
                            start_size.X.Offset + (input.Position.X - start.X),
                            0,
                            math.max(viewport_x - frame.Size.X.Offset * ((frame:FindFirstChildOfClass("UIScale") or {Scale = 1}).Scale), 0)
                        ),
                        0,
                        math.clamp(
                            start_size.Y.Offset + (input.Position.Y - start.Y),
                            0,
                            math.max(viewport_y - frame.Size.Y.Offset * ((frame:FindFirstChildOfClass("UIScale") or {Scale = 1}).Scale), 0)
                        )
                    )

                    library:tween(frame, {Position = current_position}, Enum.EasingStyle.Linear, 0.05)
                    library:close_element()
                end
            end)
        end 

        function library:convert(str)
            local values = {}

            for value in string.gmatch(str, "[^,]+") do
                insert(values, tonumber(value))
            end
            
            if #values == 4 then              
                return unpack(values)
            else 
                return
            end
        end
        
        function library:convert_enum(enum)
            local enum_parts = {}
        
            for part in string.gmatch(enum, "[%w_]+") do
                insert(enum_parts, part)
            end
        
            local enum_table = Enum
            for i = 2, #enum_parts do
                local enum_item = enum_table[enum_parts[i]]
        
                enum_table = enum_item
            end
        
            return enum_table
        end

        local config_holder;
        function library:update_config_list() 
            if not config_holder then 
                return 
            end
            
            local list = {}
            
            for idx, file in listfiles(library.directory .. "/configs") do
                -- works with both "/" and "\\" path separators (mobile executors use "/")
                local name = tostring(file):match("([^/\\]+)$") or tostring(file)
                if name:lower():sub(-4) == ".cfg" then
                    list[#list + 1] = name:sub(1, -5)
                end
            end

            config_holder.refresh_options(list)
        end 

        function library:get_config()
            local Config = {}
            
            for _, v in next, flags do
                if type(v) == "table" and v.key then
                    Config[_] = {active = v.active, mode = v.mode, key = tostring(v.key)}
                elseif type(v) == "table" and v["Transparency"] and v["Color"] then
                    Config[_] = {Transparency = v["Transparency"], Color = v["Color"]:ToHex()}
                else
                    Config[_] = v
                end
            end 
            
            return http_service:JSONEncode(Config)
        end

        function library:load_config(config_json) 
            local config = http_service:JSONDecode(config_json)
            
            for _, v in config do 
                local function_set = library.config_flags[_]
                
                if _ == "config_name_list" then 
                    continue 
                end

                if function_set then 
                    pcall(function()
                        if type(v) == "table" and v["Transparency"] and v["Color"] then
                            function_set(hex(v["Color"]), v["Transparency"])
                        else
                            function_set(v)
                        end
                    end)
                end 
            end 
        end 
        
        function library:round(number, float) 
            local multiplier = 1 / (float or 1)

            return floor(number * multiplier + 0.5) / multiplier
        end 

        function library:apply_theme(instance, theme, property) 
            insert(themes.utility[theme][property], instance)
        end

        function library:update_theme(theme, color)
            for _, property in themes.utility[theme] do 

                for m, object in property do 
                    if object[_] == themes.preset[theme] then 
                        object[_] = color 
                    end 
                end 
            end 

            themes.preset[theme] = color 
        end 

        function library:connection(signal, callback)
            local connection = signal:Connect(callback)
            
            insert(library.connections, connection)

            return connection 
        end

        function library:close_element(new_path) 
            local open_element = library.current_open

            if open_element and new_path ~= open_element then
                open_element.set_visible(false)
                open_element.open = false;
            end 

            if new_path ~= open_element then 
                library.current_open = new_path or nil;
            end
        end 

        function library:create(instance, options)
            local ins = Instance.new(instance) 
            
            for prop, value in options do 
                ins[prop] = value
            end
            
            return ins 
        end

        function library:unload_menu() 
            if library[ "items" ] then 
                library[ "items" ]:Destroy()
            end

            if library[ "other" ] then 
                library[ "other" ]:Destroy()
            end 
            
            for index, connection in library.connections do 
                connection:Disconnect() 
                connection = nil 
            end
            
            library = nil 
        end 
    --
    
    -- Library element functions
        function library:window(properties)
            local cfg = { 
                suffix = properties.suffix or properties.Suffix or "tech";
                name = properties.name or properties.Name or "nebula";
                game_name = properties.gameInfo or properties.game_info or properties.GameInfo or "Milenium for Counter-Strike: Global Offensive";
                size = properties.size or properties.Size or dim2(0, 700, 0, 565);
                selected_tab;
                items = {};

                tween;
            }
            
            library[ "items" ] = library:create( "ScreenGui" , {
                Parent = coregui;
                Name = "\0";
                Enabled = true;
                ZIndexBehavior = Enum.ZIndexBehavior.Global;
                IgnoreGuiInset = true;
            });
            
            library[ "other" ] = library:create( "ScreenGui" , {
                Parent = coregui;
                Name = "\0";
                Enabled = false;
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
                IgnoreGuiInset = true;
            }); 

            local items = cfg.items; do
                items[ "main" ] = library:create( "Frame" , {
                    Parent = library[ "items" ];
                    Size = cfg.size;
                    Name = "\0";
                    Position = dim2(0.5, -cfg.size.X.Offset / 2, 0.5, -cfg.size.Y.Offset / 2);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(14, 14, 16)
                }); items[ "main" ].Position = dim2(0, items[ "main" ].AbsolutePosition.X, 0, items[ "main" ].AbsolutePosition.Y)
                
                library:create( "UICorner" , {
                    Parent = items[ "main" ];
                    CornerRadius = dim(0, 10)
                });
                
                library:create( "UIStroke" , {
                    Color = rgb(23, 23, 29);
                    Parent = items[ "main" ];
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                });
                
                items[ "side_frame" ] = library:create( "Frame" , {
                    Parent = items[ "main" ];
                    BackgroundTransparency = 1;
                    Name = "\0";
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 196, 1, -25);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(14, 14, 16)
                });
                
                library:create( "Frame" , {
                    AnchorPoint = vec2(1, 0);
                    Parent = items[ "side_frame" ];
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 1, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(21, 21, 23)
                });
                
                items[ "button_holder" ] = library:create( "Frame" , {
                    Parent = items[ "side_frame" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0, 60);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 1, -60);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); cfg.button_holder = items[ "button_holder" ];
                
                library:create( "UIListLayout" , {
                    Parent = items[ "button_holder" ];
                    Padding = dim(0, 5);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UIPadding" , {
                    PaddingTop = dim(0, 16);
                    PaddingBottom = dim(0, 36);
                    Parent = items[ "button_holder" ];
                    PaddingRight = dim(0, 11);
                    PaddingLeft = dim(0, 10)
                });

                local accent = themes.preset.accent
                items[ "title" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = name;
                    Parent = items[ "side_frame" ];
                    Name = "\0";
                    Text = string.format('<u>%s</u><font color = "rgb(255, 255, 255)">%s</font>', cfg.name, cfg.suffix);
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 70);
                    TextColor3 = themes.preset.accent;
                    BorderSizePixel = 0;
                    RichText = true;
                    TextSize = 30;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); library:apply_theme(items[ "title" ], "accent", "TextColor3");
                
                items[ "multi_holder" ] = library:create( "Frame" , {
                    Parent = items[ "main" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 196, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -196, 0, 56);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); cfg.multi_holder = items[ "multi_holder" ];
                
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "multi_holder" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(21, 21, 23)
                });
                
                items[ "shadow" ] = library:create( "ImageLabel" , {
                    ImageColor3 = rgb(0, 0, 0);
                    ScaleType = Enum.ScaleType.Slice;
                    Parent = items[ "main" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Name = "\0";
                    BackgroundColor3 = rgb(255, 255, 255);
                    Size = dim2(1, 75, 1, 75);
                    AnchorPoint = vec2(0.5, 0.5);
                    Image = "rbxassetid://112971167999062";
                    BackgroundTransparency = 1;
                    Position = dim2(0.5, 0, 0.5, 0);
                    SliceScale = 0.75;
                    ZIndex = -100;
                    BorderSizePixel = 0;
                    SliceCenter = rect(vec2(112, 112), vec2(147, 147))
                });
                
                items[ "global_fade" ] = library:create( "Frame" , {
                    Parent = items[ "main" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 196, 0, 56);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -196, 1, -81);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(14, 14, 16);
                    ZIndex = 2;
                });                

                library:create( "UICorner" , {
                    Parent = items[ "shadow" ];
                    CornerRadius = dim(0, 5)
                });
                
                items[ "info" ] = library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "main" ];
                    Name = "\0";
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 25);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(23, 23, 25)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "info" ];
                    CornerRadius = dim(0, 10)
                });
                
                items[ "grey_fill" ] = library:create( "Frame" , {
                    Name = "\0";
                    Parent = items[ "info" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 6);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(23, 23, 25)
                });
                
                items[ "game" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    Parent = items[ "info" ];
                    TextColor3 = rgb(72, 72, 73);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.game_name;
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    AnchorPoint = vec2(0, 0.5);
                    Position = dim2(0, 10, 0.5, -1);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); 
                
                items[ "other_info" ] = library:create( "TextLabel" , {
                    Parent = items[ "info" ];
                    RichText = true;
                    Name = "\0";
                    TextColor3 = themes.preset.accent;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = '<font color="rgb(72, 72, 73)">32 days left, </font>' .. cfg.name .. cfg.suffix;
                    Size = dim2(1, 0, 0, 0);
                    Position = dim2(0, -10, 0.5, -1);
                    AnchorPoint = vec2(0, 0.5);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Right;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    FontFace = fonts.font;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); library:apply_theme(items[ "other_info" ], "accent", "TextColor3");        
            end 

            do -- Other
                library:draggify(items[ "main" ])
                library:resizify(items[ "main" ])
            end 

            function cfg.toggle_menu(bool) 
                -- WIP 
                -- if cfg.tween then 
                --     cfg.tween:Cancel()
                -- end 

                -- items[ "main" ].Size = dim2(items[ "main" ].Size.Scale.X, items[ "main" ].Size.Offset.X - 20, items[ "main" ].Size.Scale.Y, items[ "main" ].Size.Offset.Y - 20)
                -- library:tween(items[ "tab_holder" ], {Size = dim2(1, -196, 1, -81)}, Enum.EasingStyle.Quad, 0.4)
                -- cfg.tween = 
                
                library[ "items" ].Enabled = bool
            end 
                
            return setmetatable(cfg, library)
        end 

        function library:tab(properties)
            local cfg = {
                name = properties.name or properties.Name or "visuals"; 
                icon = properties.icon or properties.Icon or "http://www.roblox.com/asset/?id=6034767608";
                
                -- multi 
                tabs = properties.tabs or properties.Tabs or {"Main", "Misc.", "Settings"};
                pages = {}; -- data store for multi sections
                current_multi; 
                
                items = {};
            } 

            local items = cfg.items; do 
                items[ "tab_holder" ] = library:create( "Frame" , {
                    Parent = library.cache;
                    Name = "\0";
                    Visible = false;
                    BackgroundTransparency = 1;
                    Position = dim2(0, 196, 0, 56);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -216, 1, -101);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                -- Tab buttons 
                    items[ "button" ] = library:create( "TextButton" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(255, 255, 255);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        Parent = self.items[ "button_holder" ];
                        AutoButtonColor = false;
                        BackgroundTransparency = 1;
                        Name = "\0";
                        Size = dim2(1, 0, 0, 35);
                        BorderSizePixel = 0;
                        TextSize = 16;
                        BackgroundColor3 = rgb(29, 29, 29)
                    });
                    
                    items[ "icon" ] = library:create( "ImageLabel" , {
                        ImageColor3 = rgb(72, 72, 73);
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = items[ "button" ];
                        AnchorPoint = vec2(0, 0.5);
                        Image = "http://www.roblox.com/asset/?id=6034767608";
                        BackgroundTransparency = 1;
                        Position = dim2(0, 10, 0.5, 0);
                        Name = "\0";
                        Size = dim2(0, 22, 0, 22);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    }); library:apply_theme(items[ "icon" ], "accent", "ImageColor3");
                    
                    items[ "name" ] = library:create( "TextLabel" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(72, 72, 73);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = cfg.name;
                        Parent = items[ "button" ];
                        Name = "\0";
                        Size = dim2(0, 0, 1, 0);
                        Position = dim2(0, 40, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.X;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIPadding" , {
                        Parent = items[ "name" ];
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "button" ];
                        CornerRadius = dim(0, 7)
                    });
                    
                    library:create( "UIStroke" , {
                        Color = rgb(23, 23, 29);
                        Parent = items[ "button" ];
                        Enabled = false;
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    });
                -- 

                -- Multi Sections
                    items[ "multi_section_button_holder" ] = library:create( "Frame" , {
                        Parent = library.cache;
                        BackgroundTransparency = 1;
                        Name = "\0";
                        Visible = false;
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIListLayout" , {
                        Parent = items[ "multi_section_button_holder" ];
                        Padding = dim(0, 7);
                        SortOrder = Enum.SortOrder.LayoutOrder;
                        FillDirection = Enum.FillDirection.Horizontal
                    });
                    
                    library:create( "UIPadding" , {
                        PaddingTop = dim(0, 8);
                        PaddingBottom = dim(0, 7);
                        Parent = items[ "multi_section_button_holder" ];
                        PaddingRight = dim(0, 7);
                        PaddingLeft = dim(0, 7)
                    });                        

                    for _, section in cfg.tabs do
                        local data = {items = {}} 

                        local multi_items = data.items; do 
                            -- Button
                                multi_items[ "button" ] = library:create( "TextButton" , {
                                    FontFace = fonts.font;
                                    TextColor3 = rgb(255, 255, 255);
                                    BorderColor3 = rgb(0, 0, 0);
                                    AutoButtonColor = false;
                                    Text = "";
                                    Parent = items[ "multi_section_button_holder" ];
                                    Name = "\0";
                                    Size = dim2(0, 0, 0, 39);
                                    BackgroundTransparency = 1;
                                    ClipsDescendants = true;
                                    BorderSizePixel = 0;
                                    AutomaticSize = Enum.AutomaticSize.X;
                                    TextSize = 16;
                                    BackgroundColor3 = rgb(25, 25, 29)
                                });
                                
                                multi_items[ "name" ] = library:create( "TextLabel" , {
                                    FontFace = fonts.font;
                                    TextColor3 = rgb(62, 62, 63);
                                    BorderColor3 = rgb(0, 0, 0);
                                    Text = section;
                                    Parent = multi_items[ "button" ];
                                    Name = "\0";
                                    Size = dim2(0, 0, 1, 0);
                                    BackgroundTransparency = 1;
                                    TextXAlignment = Enum.TextXAlignment.Left;
                                    BorderSizePixel = 0;
                                    AutomaticSize = Enum.AutomaticSize.XY;
                                    TextSize = 16;
                                    BackgroundColor3 = rgb(255, 255, 255)
                                });
                                
                                library:create( "UIPadding" , {
                                    Parent = multi_items[ "name" ];
                                    PaddingRight = dim(0, 5);
                                    PaddingLeft = dim(0, 5)
                                });
                                
                                multi_items[ "accent" ] = library:create( "Frame" , {
                                    BorderColor3 = rgb(0, 0, 0);
                                    AnchorPoint = vec2(0, 1);
                                    Parent = multi_items[ "button" ];
                                    BackgroundTransparency = 1;
                                    Position = dim2(0, 10, 1, 4);
                                    Name = "\0";
                                    Size = dim2(1, -20, 0, 6);
                                    BorderSizePixel = 0;
                                    BackgroundColor3 = themes.preset.accent
                                }); library:apply_theme(multi_items[ "accent" ], "accent", "BackgroundColor3");
                                
                                library:create( "UICorner" , {
                                    Parent = multi_items[ "accent" ];
                                    CornerRadius = dim(0, 999)
                                });
                                
                                library:create( "UIPadding" , {
                                    Parent = multi_items[ "button" ];
                                    PaddingRight = dim(0, 10);
                                    PaddingLeft = dim(0, 10)
                                });
                                
                                library:create( "UICorner" , {
                                    Parent = multi_items[ "button" ];
                                    CornerRadius = dim(0, 7)
                                }); 
                            --

                            -- Tab 
                                multi_items[ "tab" ] = library:create( "Frame" , {
                                    Parent = library.cache;
                                    BackgroundTransparency = 1;
                                    Name = "\0";
                                    BorderColor3 = rgb(0, 0, 0);
                                    Size = dim2(1, -20, 1, -20);
                                    BorderSizePixel = 0;
                                    Visible = false;
                                    BackgroundColor3 = rgb(255, 255, 255)
                                });
                                
                                library:create( "UIListLayout" , {
                                    FillDirection = Enum.FillDirection.Vertical;
                                    HorizontalFlex = Enum.UIFlexAlignment.Fill;
                                    Parent = multi_items[ "tab" ];
                                    Padding = dim(0, 7);
                                    SortOrder = Enum.SortOrder.LayoutOrder;
                                    VerticalFlex = Enum.UIFlexAlignment.Fill
                                });
                                
                                library:create( "UIPadding" , {
                                    PaddingTop = dim(0, 7);
                                    PaddingBottom = dim(0, 7);
                                    Parent = multi_items[ "tab" ];
                                    PaddingRight = dim(0, 7);
                                    PaddingLeft = dim(0, 7)
                                });
                            --
                        end

                        data.text = multi_items[ "name" ]
                        data.accent = multi_items[ "accent" ]
                        data.button = multi_items[ "button" ]
                        data.page = multi_items[ "tab" ]
                        data.parent = setmetatable(data, library):sub_tab({}).items[ "tab_parent" ]
                        
                        -- Old column code
                        -- data.left = multi_items[ "left" ]
                        -- data.right = multi_items[ "right" ]

						function data.open_page()
							local page = cfg.current_multi; 
                            
                            if page and page.text ~= data.text then 
                                self.items[ "global_fade" ].BackgroundTransparency = 0
                                library:tween(self.items[ "global_fade" ], {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, 0.4)
                                
                                local old_size = page.page.Size
                                page.page.Size = dim2(1, -20, 1, -20)
                            end

                            if page then
                                library:tween(page.text, {TextColor3 = rgb(62, 62, 63)})
                                library:tween(page.accent, {BackgroundTransparency = 1})
                                library:tween(page.button, {BackgroundTransparency = 1})

                                page.page.Visible = false
                                page.page.Parent = library[ "cache" ] 
                            end 
                            
                            library:tween(data.text, {TextColor3 = rgb(255, 255, 255)})
                            library:tween(data.accent, {BackgroundTransparency = 0})
                            library:tween(data.button, {BackgroundTransparency = 0})
                            library:tween(data.page, {Size = dim2(1, 0, 1, 0)}, Enum.EasingStyle.Quad, 0.4)

                            data.page.Visible = true
                            data.page.Parent = items["tab_holder"]

                            cfg.current_multi = data

                            library:close_element()
						end

						multi_items[ "button" ].MouseButton1Down:Connect(function()
							data.open_page() 
						end)

						cfg.pages[#cfg.pages + 1] = setmetatable(data, library)
                    end 

                    cfg.pages[1].open_page()
                --
            end 

            function cfg.open_tab() 
                local selected_tab = self.selected_tab
                
                if selected_tab then 
                    if selected_tab[ 4 ] ~= items[ "tab_holder" ] then 
                        self.items[ "global_fade" ].BackgroundTransparency = 0
                        
                        library:tween(self.items[ "global_fade" ], {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, 0.4)
                        selected_tab[ 4 ].Size = dim2(1, -216, 1, -101)
                    end

                    library:tween(selected_tab[ 1 ], {BackgroundTransparency = 1})
                    library:tween(selected_tab[ 2 ], {ImageColor3 = rgb(72, 72, 73)})
                    library:tween(selected_tab[ 3 ], {TextColor3 = rgb(72, 72, 73)})

                    selected_tab[ 4 ].Visible = false
                    selected_tab[ 4 ].Parent = library[ "cache" ]
                    selected_tab[ 5 ].Visible = false
                    selected_tab[ 5 ].Parent = library[ "cache" ]
                end

                library:tween(items[ "button" ], {BackgroundTransparency = 0})
                library:tween(items[ "icon" ], {ImageColor3 = themes.preset.accent})
                library:tween(items[ "name" ], {TextColor3 = rgb(255, 255, 255)})
                library:tween(items[ "tab_holder" ], {Size = dim2(1, -196, 1, -81)}, Enum.EasingStyle.Quad, 0.4)
                
                items[ "tab_holder" ].Visible = true 
                items[ "tab_holder" ].Parent = self.items[ "main" ]
                items[ "multi_section_button_holder" ].Visible = true 
                items[ "multi_section_button_holder" ].Parent = self.items[ "multi_holder" ]

                self.selected_tab = {
                    items[ "button" ];
                    items[ "icon" ];
                    items[ "name" ];
                    items[ "tab_holder" ];
                    items[ "multi_section_button_holder" ];
                }

                library:close_element()
            end

            items[ "button" ].MouseButton1Down:Connect(function()
                cfg.open_tab()
            end)
            
            if not self.selected_tab then 
                cfg.open_tab(true) 
            end

            return unpack(cfg.pages)
        end

        function library:seperator(properties)
            local cfg = {items = {}, name = properties.Name or properties.name or "General"}

            local items = cfg.items do 
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(72, 72, 73);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = self.items[ "button_holder" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    Position = dim2(0, 40, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0; 
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "name" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });                
            end;    

            return setmetatable(cfg, library)
        end 

        -- Miscellaneous 
            function library:column(properties) 
                local cfg = {items = {}, size = properties.size or 1}

                local items = cfg.items; do     
                    items[ "column" ] = library:create( "Frame" , {
                        Parent = self[ "parent" ] or self.items["tab_parent"];
                        BackgroundTransparency = 1;
                        Name = "\0";
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 0, cfg.size, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIPadding" , {
                        PaddingBottom = dim(0, 10);
                        Parent = items[ "column" ]
                    });
                    
                    library:create( "UIListLayout" , {
                        Parent = items[ "column" ];
                        HorizontalFlex = Enum.UIFlexAlignment.Fill;
                        Padding = dim(0, 10);
                        FillDirection = Enum.FillDirection.Vertical;
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                end 

                return setmetatable(cfg, library)
            end 

            function library:sub_tab(properties) 
                local cfg = {items = {}, order = properties.order or 0; size = properties.size or 1}

                local items = cfg.items; do 
                    items[ "tab_parent" ] = library:create( "Frame" , {
                        Parent = self.items[ "tab" ];
                        BackgroundTransparency = 1;
                        Name = "\0";
                        Size = dim2(0,0,cfg.size,0);
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        Visible = true;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIListLayout" , {
                        FillDirection = Enum.FillDirection.Horizontal;
                        HorizontalFlex = Enum.UIFlexAlignment.Fill;
                        VerticalFlex = Enum.UIFlexAlignment.Fill;
                        Parent = items[ "tab_parent" ];
                        Padding = dim(0, 7);
                        SortOrder = Enum.SortOrder.LayoutOrder;
                    });
                end

                return setmetatable(cfg, library)
            end 
        --

        function library:section(properties)
            local cfg = {
                name = properties.name or properties.Name or "section"; 
                side = properties.side or properties.Side or "left";
                default = properties.default or properties.Default or false;
                size = properties.size or properties.Size or self.size or 0.5; 
                icon = properties.icon or properties.Icon or "http://www.roblox.com/asset/?id=6022668898";
                fading_toggle = properties.fading or properties.Fading or false;
                items = {};
            };
            
            local items = cfg.items; do 
                items[ "outline" ] = library:create( "Frame" , {
                    Name = "\0";
                    Parent = self.items[ "column" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, cfg.size, -3);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(25, 25, 29)
                });

                library:create( "UICorner" , {
                    Parent = items[ "outline" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "inline" ] = library:create( "Frame" , {
                    Parent = items[ "outline" ];
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(22, 22, 24)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "inline" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "scrolling" ] = library:create( "ScrollingFrame" , {
                    ScrollBarImageColor3 = rgb(44, 44, 46);
                    Active = true;
                    AutomaticCanvasSize = Enum.AutomaticSize.Y;
                    ScrollBarThickness = 2;
                    Parent = items[ "inline" ];
                    Name = "\0";
                    Size = dim2(1, 0, 1, -40);
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0, 35);
                    BackgroundColor3 = rgb(255, 255, 255);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    CanvasSize = dim2(0, 0, 0, 0)
                });
                
                items[ "elements" ] = library:create( "Frame" , {
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = items[ "scrolling" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 10, 0, 10);
                    Size = dim2(1, -20, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "elements" ];
                    Padding = dim(0, 10);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UIPadding" , {
                    PaddingBottom = dim(0, 15);
                    Parent = items[ "elements" ]
                });
                
                items[ "button" ] = library:create( "TextButton" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(255, 255, 255);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    AutoButtonColor = false;
                    Parent = items[ "outline" ];
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    Size = dim2(1, -2, 0, 35);
                    BorderSizePixel = 0;
                    TextSize = 16;
                    BackgroundColor3 = rgb(19, 19, 21)
                });
                
                library:create( "UIStroke" , {
                    Color = rgb(23, 23, 29);
                    Parent = items[ "button" ];
                    Enabled = false;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "button" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "Icon" ] = library:create( "ImageLabel" , {
                    ImageColor3 = themes.preset.accent;
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = items[ "button" ];
                    AnchorPoint = vec2(0, 0.5);
                    Image = cfg.icon;
                    BackgroundTransparency = 1;
                    Position = dim2(0, 10, 0.5, 0);
                    Name = "\0";
                    Size = dim2(0, 22, 0, 22);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); library:apply_theme(items[ "Icon" ], "accent", "ImageColor3");
                
                items[ "section_title" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(255, 255, 255);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "button" ];
                    Name = "\0";
                    Size = dim2(0, 0, 1, 0);
                    Position = dim2(0, 40, 0, -1);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.X;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "button" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(36, 36, 37)
                });
                
                if cfg.fading_toggle then 
                    items[ "toggle" ] = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        AutoButtonColor = false;
                        Text = "";
                        AnchorPoint = vec2(1, 0.5);
                        Parent = items[ "button" ];
                        Name = "\0";
                        Position = dim2(1, -9, 0.5, 0);
                        Size = dim2(0, 36, 0, 18);
                        BorderSizePixel = 0;
                        TextSize = 14;
                        BackgroundColor3 = rgb(58, 58, 62)
                    });  library:apply_theme(items[ "toggle" ], "accent", "BackgroundColor3");
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle" ];
                        CornerRadius = dim(0, 999)
                    });
                    
                    items[ "toggle_outline" ] = library:create( "Frame" , {
                        Parent = items[ "toggle" ];
                        Size = dim2(1, -2, 1, -2);
                        Name = "\0";
                        BorderMode = Enum.BorderMode.Inset;
                        BorderColor3 = rgb(0, 0, 0);
                        Position = dim2(0, 1, 0, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(50, 50, 50)
                    });  library:apply_theme(items[ "toggle_outline" ], "accent", "BackgroundColor3");
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle_outline" ];
                        CornerRadius = dim(0, 999)
                    });
                    
                    library:create( "UIGradient" , {
                        Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))};
                        Parent = items[ "toggle_outline" ]
                    });
                    
                    items[ "toggle_circle" ] = library:create( "Frame" , {
                        Parent = items[ "toggle_outline" ];
                        Name = "\0";
                        Position = dim2(0, 2, 0, 2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 12, 0, 12);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(86, 86, 88)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle_circle" ];
                        CornerRadius = dim(0, 999)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "outline" ];
                        CornerRadius = dim(0, 7)
                    });
                
                    items[ "fade" ] = library:create( "Frame" , {
                        Parent = items[ "outline" ];
                        BackgroundTransparency = 0.800000011920929;
                        Name = "\0";
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "fade" ];
                        CornerRadius = dim(0, 7)
                    });
                end 
            end;

            if cfg.fading_toggle then
                items[ "button" ].MouseButton1Click:Connect(function()
                    cfg.default = not cfg.default 
                    cfg.toggle_section(cfg.default) 
                end)

                function cfg.toggle_section(bool)
                    library:tween(items[ "toggle" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(58, 58, 62)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "toggle_outline" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(50, 50, 50)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "toggle_circle" ], {BackgroundColor3 = bool and rgb(255, 255, 255) or rgb(86, 86, 88), Position = bool and dim2(1, -14, 0, 2) or dim2(0, 2, 0, 2)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "fade" ], {BackgroundTransparency = bool and 1 or 0.8}, Enum.EasingStyle.Quad)
                end 
            end 

            return setmetatable(cfg, library)
        end  

        function library:toggle(options) 
            local rand = math.random(1, 2) 
            local cfg = {
                enabled = options.enabled or nil,
                name = options.name or "Toggle",
                info = options.info or nil,
                flag = options.flag or library:next_flag(),
                
                type = options.type and string.lower(options.type) or rand == 1 and "toggle" or "checkbox"; -- "toggle", "checkbox"

                default = options.default or false,
                folding = options.folding or false, 
                callback = options.callback or function() end,

                items = {};
                seperator = options.seperator or options.Seperator or false;
            }

            flags[cfg.flag] = cfg.default

            local items = cfg.items; do
                items[ "toggle" ] = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    Parent = self.items[ "elements" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(245, 245, 245);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "toggle" ];
                    Name = "\0";
                    Size = dim2(1, -56, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextWrapped = true;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                if cfg.info then 
                    items[ "info" ] = library:create( "TextLabel" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(130, 130, 130);
                        BorderColor3 = rgb(0, 0, 0);
                        TextWrapped = true;
                        Text = cfg.info;
                        Parent = items[ "toggle" ];
                        Name = "\0";
                        Position = dim2(0, 5, 0, 17);
                        Size = dim2(1, -10, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                end 
                
                library:create( "UIPadding" , {
                    Parent = items[ "name" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });
                
                items[ "right_components" ] = library:create( "Frame" , {
                    Parent = items[ "toggle" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    FillDirection = Enum.FillDirection.Horizontal;
                    HorizontalAlignment = Enum.HorizontalAlignment.Right;
                    Parent = items[ "right_components" ];
                    Padding = dim(0, 9);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                -- Toggle
                    if cfg.type == "checkbox" then 
                        items[ "toggle_button" ] = library:create( "TextButton" , {
                            FontFace = fonts.small;
                            TextColor3 = rgb(0, 0, 0);
                            BorderColor3 = rgb(0, 0, 0);
                            Text = "";
                            LayoutOrder = 2;
                            AutoButtonColor = false;
                            AnchorPoint = vec2(1, 0);
                            Parent = items[ "right_components" ];
                            Name = "\0";
                            Position = dim2(1, 0, 0, 0);
                            Size = dim2(0, 16, 0, 16);
                            BorderSizePixel = 0;
                            TextSize = 14;
                            BackgroundColor3 = rgb(67, 67, 68)
                        }); library:apply_theme(items[ "toggle_button" ], "accent", "BackgroundColor3");
                        
                        library:create( "UICorner" , {
                            Parent = items[ "toggle_button" ];
                            CornerRadius = dim(0, 4)
                        });
                        
                        items[ "outline" ] = library:create( "Frame" , {
                            Parent = items[ "toggle_button" ];
                            Size = dim2(1, -2, 1, -2);
                            Name = "\0";
                            BorderMode = Enum.BorderMode.Inset;
                            BorderColor3 = rgb(0, 0, 0);
                            Position = dim2(0, 1, 0, 1);
                            BorderSizePixel = 0;
                            BackgroundColor3 = rgb(22, 22, 24)
                        }); library:apply_theme(items[ "outline" ], "accent", "BackgroundColor3");
                        
                        items[ "tick" ] = library:create( "ImageLabel" , {
                            ImageTransparency = 1;
                            BorderColor3 = rgb(0, 0, 0);
                            Image = "rbxassetid://111862698467575";
                            BackgroundTransparency = 1;
                            Position = dim2(0, -1, 0, 0);
                            Parent = items[ "outline" ];
                            Size = dim2(1, 2, 1, 2);
                            BorderSizePixel = 0;
                            BackgroundColor3 = rgb(255, 255, 255);
                            ZIndex = 1;
                        });

                        library:create( "UICorner" , {
                            Parent = items[ "outline" ];
                            CornerRadius = dim(0, 4)
                        });
                        
                        library:create( "UIGradient" , {
                            Enabled = false;
                            Parent = items[ "outline" ];
                            Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))}
                        });  
                    else 
                        items[ "toggle_button" ] = library:create( "TextButton" , {
                            FontFace = fonts.font;
                            TextColor3 = rgb(0, 0, 0);
                            BorderColor3 = rgb(0, 0, 0);
                            Text = "";
                            LayoutOrder = 2;
                            AnchorPoint = vec2(1, 0.5);
                            Parent = items[ "right_components" ];
                            Name = "\0";
                            Position = dim2(1, -9, 0.5, 0);
                            Size = dim2(0, 36, 0, 18);
                            BorderSizePixel = 0;
                            TextSize = 14;
                            BackgroundColor3 = themes.preset.accent
                        }); library:apply_theme(items[ "toggle_button" ], "accent", "BackgroundColor3");
                        
                        library:create( "UICorner" , {
                            Parent = items[ "toggle_button" ];
                            CornerRadius = dim(0, 999)
                        });
                        
                        items[ "inline" ] = library:create( "Frame" , {
                            Parent = items[ "toggle_button" ];
                            Size = dim2(1, -2, 1, -2);
                            Name = "\0";
                            BorderMode = Enum.BorderMode.Inset;
                            BorderColor3 = rgb(0, 0, 0);
                            Position = dim2(0, 1, 0, 1);
                            BorderSizePixel = 0;
                            BackgroundColor3 = themes.preset.accent
                        }); library:apply_theme(items[ "inline" ], "accent", "BackgroundColor3");
                        
                        library:create( "UICorner" , {
                            Parent = items[ "inline" ];
                            CornerRadius = dim(0, 999)
                        });
                        
                        library:create( "UIGradient" , {
                            Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))};
                            Parent = items[ "inline" ]
                        });
                        
                        items[ "circle" ] = library:create( "Frame" , {
                            Parent = items[ "inline" ];
                            Name = "\0";
                            Position = dim2(1, -14, 0, 2);
                            BorderColor3 = rgb(0, 0, 0);
                            Size = dim2(0, 12, 0, 12);
                            BorderSizePixel = 0;
                            BackgroundColor3 = rgb(255, 255, 255)
                        });
                        
                        library:create( "UICorner" , {
                            Parent = items[ "circle" ];
                            CornerRadius = dim(0, 999)
                        });                        
                    end 
                --                
            end;
            
            function cfg.set(bool)
                if cfg.type == "checkbox" then 
                    library:tween(items[ "tick" ], {Rotation = bool and 0 or 45, ImageTransparency = bool and 0 or 1})
                    library:tween(items[ "toggle_button" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(67, 67, 68)})
                    library:tween(items[ "outline" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(22, 22, 24)})
                else
                    library:tween(items[ "toggle_button" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(58, 58, 62)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "inline" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(50, 50, 50)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "circle" ], {BackgroundColor3 = bool and rgb(255, 255, 255) or rgb(86, 86, 88), Position = bool and dim2(1, -14, 0, 2) or dim2(0, 2, 0, 2)}, Enum.EasingStyle.Quad)
                end

                cfg.callback(bool)

                if cfg.folding then 
                    elements.Visible = bool
                end

                flags[cfg.flag] = bool
            end 
            
            items[ "toggle" ].MouseButton1Click:Connect(function()
                cfg.enabled = not cfg.enabled 
                cfg.set(cfg.enabled)
            end)

            items[ "toggle_button" ].MouseButton1Click:Connect(function()
                cfg.enabled = not cfg.enabled 
                cfg.set(cfg.enabled)
            end)
            
            if cfg.seperator then -- ok bro my lua either sucks or this was a pain in the ass to make (simple if statement aswell 💔)
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = self.items[ "elements" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 1, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(36, 36, 37)
                });
            end

            cfg.set(cfg.default)

            config_flags[cfg.flag] = cfg.set

            return setmetatable(cfg, library)
        end 
        
        function library:slider(options) 
            local cfg = {
                name = options.name or nil,
                suffix = options.suffix or "",
                flag = options.flag or library:next_flag(),
                callback = options.callback or function() end, 
                info = options.info or nil; 

                -- value settings
                min = options.min or options.minimum or 0,
                max = options.max or options.maximum or 100,
                intervals = options.interval or options.decimal or 1,
                default = options.default or 10,
                value = options.default or 10, 
                seperator = options.seperator or options.Seperator or true;

                dragging = false,
                items = {}
            } 

            flags[cfg.flag] = cfg.default

            local items = cfg.items; do
                items[ "slider_object" ] = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    Parent = self.items[ "elements" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(245, 245, 245);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "slider_object" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                if cfg.info then 
                    items[ "info" ] = library:create( "TextLabel" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(130, 130, 130);
                        BorderColor3 = rgb(0, 0, 0);
                        TextWrapped = true;
                        Text = cfg.info;
                        Parent = items[ "slider_object" ];
                        Name = "\0";
                        Position = dim2(0, 5, 0, 37);
                        Size = dim2(1, -10, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                end 

                library:create( "UIPadding" , {
                    Parent = items[ "name" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });
                
                items[ "right_components" ] = library:create( "Frame" , {
                    Parent = items[ "slider_object" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 4, 0, 23);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 12);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "right_components" ];
                    Padding = dim(0, 7);
                    SortOrder = Enum.SortOrder.LayoutOrder;
                    FillDirection = Enum.FillDirection.Horizontal
                });
                
                items[ "slider" ] = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    AutoButtonColor = false;
                    AnchorPoint = vec2(1, 0);
                    Parent = items[ "right_components" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    Size = dim2(1, -4, 0, 4);
                    BorderSizePixel = 0;
                    TextSize = 14;
                    BackgroundColor3 = rgb(33, 33, 35)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "slider" ];
                    CornerRadius = dim(0, 999)
                });
                
                items[ "fill" ] = library:create( "Frame" , {
                    Name = "\0";
                    Parent = items[ "slider" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0.5, 0, 0, 4);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.accent
                });  library:apply_theme(items[ "fill" ], "accent", "BackgroundColor3");
                
                library:create( "UICorner" , {
                    Parent = items[ "fill" ];
                    CornerRadius = dim(0, 999)
                });
                
                items[ "circle" ] = library:create( "Frame" , {
                    AnchorPoint = vec2(0.5, 0.5);
                    Parent = items[ "fill" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0.5, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 12, 0, 12);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(244, 244, 244)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "circle" ];
                    CornerRadius = dim(0, 999)
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "right_components" ];
                    PaddingTop = dim(0, 4)
                });
                
                items[ "value" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(72, 72, 73);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "50%";
                    Parent = items[ "slider_object" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    Position = dim2(0, 6, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Right;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "value" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });                
            end 

            function cfg.set(value)
                cfg.value = clamp(library:round(value, cfg.intervals), cfg.min, cfg.max)

                library:tween(items[ "fill" ], {Size = dim2((cfg.value - cfg.min) / (cfg.max - cfg.min), cfg.value == cfg.min and 0 or -4, 0, 2)}, Enum.EasingStyle.Linear, 0.05)
                items[ "value" ].Text = tostring(cfg.value) .. cfg.suffix

                flags[cfg.flag] = cfg.value
                cfg.callback(flags[cfg.flag])
            end

            -- big invisible touch target around the thin 4px bar
            local hit = Instance.new("TextButton")
            hit.Name = "\0"
            hit.Text = ""
            hit.AutoButtonColor = false
            hit.BackgroundTransparency = 1
            hit.AnchorPoint = vec2(0, 0.5)
            hit.Position = dim2(0, -6, 0.5, 0)
            hit.Size = dim2(1, 12, 0, 32)
            hit.ZIndex = 50
            hit.Parent = items[ "slider" ]

            local locked_scrollers = {}
            local function lock_scroll(state)
                if state then
                    local p = items[ "slider" ].Parent
                    while p do
                        if p:IsA("ScrollingFrame") and p.ScrollingEnabled then
                            p.ScrollingEnabled = false
                            locked_scrollers[#locked_scrollers + 1] = p
                        end
                        p = p.Parent
                    end
                else
                    for _, p in ipairs(locked_scrollers) do p.ScrollingEnabled = true end
                    table.clear(locked_scrollers)
                end
            end

            local function slider_from_x(x)
                local size_x = (x - items[ "slider" ].AbsolutePosition.X) / items[ "slider" ].AbsoluteSize.X
                cfg.set(((cfg.max - cfg.min) * size_x) + cfg.min)
            end

            local function begin_drag(x)
                cfg.dragging = true
                lock_scroll(true)
                library:tween(items[ "value" ], {TextColor3 = rgb(255, 255, 255)}, Enum.EasingStyle.Quad, 0.2)
                if x then slider_from_x(x) end
            end

            items[ "slider" ].MouseButton1Down:Connect(function(x) begin_drag(x) end)
            hit.MouseButton1Down:Connect(function(x) begin_drag(x) end)

            library:connection(uis.InputChanged, function(input)
                if cfg.dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then 
                    slider_from_x(input.Position.X)
                end
            end)

            library:connection(uis.InputEnded, function(input)
                if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                    cfg.dragging = false
                    lock_scroll(false)
                    library:tween(items[ "value" ], {TextColor3 = rgb(72, 72, 73)}, Enum.EasingStyle.Quad, 0.2) 
                end 
            end)

            if cfg.seperator then 
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = self.items[ "elements" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 1, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(36, 36, 37)
                });
            end 

            cfg.set(cfg.default)
            config_flags[cfg.flag] = cfg.set

            return setmetatable(cfg, library)
        end 

        function library:dropdown(options) 
            local cfg = {
                name = options.name or nil;
                info = options.info or nil;
                flag = options.flag or library:next_flag();
                options = options.items or {""};
                callback = options.callback or function() end;
                multi = options.multi or false;
                scrolling = options.scrolling or false;

                width = options.width or 130;

                -- Ignore these 
                open = false;
                option_instances = {};
                multi_items = {};
                ignore = options.ignore or false;
                items = {};
                y_size;
                seperator = options.seperator or options.Seperator or true;
            }   

            cfg.default = options.default or (cfg.multi and {cfg.items[1]}) or cfg.items[1] or "None"
            flags[cfg.flag] = cfg.default

            local items = cfg.items; do 
                -- Element
                    items[ "dropdown_object" ] = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        Parent = self.items[ "elements" ];
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Size = dim2(1, 0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    items[ "name" ] = library:create( "TextLabel" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(245, 245, 245);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "Dropdown";
                        Parent = items[ "dropdown_object" ];
                        Name = "\0";
                        Size = dim2(1, 0, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    if cfg.info then 
                        items[ "info" ] = library:create( "TextLabel" , {
                            FontFace = fonts.small;
                            TextColor3 = rgb(130, 130, 130);
                            BorderColor3 = rgb(0, 0, 0);
                            TextWrapped = true;
                            Text = cfg.info;
                            Parent = items[ "dropdown_object" ];
                            Name = "\0";
                            Position = dim2(0, 5, 0, 17);
                            Size = dim2(1, -10, 0, 0);
                            BackgroundTransparency = 1;
                            TextXAlignment = Enum.TextXAlignment.Left;
                            BorderSizePixel = 0;
                            AutomaticSize = Enum.AutomaticSize.XY;
                            TextSize = 16;
                            BackgroundColor3 = rgb(255, 255, 255)
                        });
                    end 

                    library:create( "UIPadding" , {
                        Parent = items[ "name" ];
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });
                    
                    items[ "right_components" ] = library:create( "Frame" , {
                        Parent = items[ "dropdown_object" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIListLayout" , {
                        FillDirection = Enum.FillDirection.Horizontal;
                        HorizontalAlignment = Enum.HorizontalAlignment.Right;
                        Parent = items[ "right_components" ];
                        Padding = dim(0, 7);
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                    
                    items[ "dropdown" ] = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        AnchorPoint = vec2(1, 0);
                        Parent = items[ "right_components" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        Size = dim2(0, cfg.width, 0, 16);
                        BorderSizePixel = 0;
                        TextSize = 14;
                        BackgroundColor3 = rgb(33, 33, 35)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "dropdown" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    items[ "sub_text" ] = library:create( "TextLabel" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(86, 86, 87);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "awdawdawdawdawdawdawdaw";
                        Parent = items[ "dropdown" ];
                        Name = "\0";
                        Size = dim2(1, -12, 0, 0);
                        BorderSizePixel = 0;
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        TextTruncate = Enum.TextTruncate.AtEnd;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIPadding" , {
                        Parent = items[ "sub_text" ];
                        PaddingTop = dim(0, 1);
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });
                    
                    items[ "indicator" ] = library:create( "ImageLabel" , {
                        ImageColor3 = rgb(86, 86, 87);
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = items[ "dropdown" ];
                        AnchorPoint = vec2(1, 0.5);
                        Image = "rbxassetid://101025591575185";
                        BackgroundTransparency = 1;
                        Position = dim2(1, -5, 0.5, 0);
                        Name = "\0";
                        Size = dim2(0, 12, 0, 12);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                -- 

                -- Element Holder
                    items[ "dropdown_holder" ] = library:create( "Frame" , {
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = library[ "items" ];
                        Name = "\0";
                        Visible = true;
                        BackgroundTransparency = 1;
                        Size = dim2(0, 0, 0, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0);
                        ZIndex = 10;
                    });
                    
                    items[ "outline" ] = library:create( "Frame" , {
                        Parent = items[ "dropdown_holder" ];
                        Size = dim2(1, 0, 1, 0);
                        ClipsDescendants = true;
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(33, 33, 35);
                        ZIndex = 10;
                    });
                    
                    library:create( "UIPadding" , {
                        PaddingBottom = dim(0, 6);
                        PaddingTop = dim(0, 3);
                        PaddingLeft = dim(0, 3);
                        Parent = items[ "outline" ]
                    });
                    
                    library:create( "UIListLayout" , {
                        Parent = items[ "outline" ];
                        Padding = dim(0, 5);
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "outline" ];
                        CornerRadius = dim(0, 4)
                    });
                -- 
            end 

            function cfg.render_option(text)
                local button = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(72, 72, 73);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = text;
                    Parent = items[ "outline" ];
                    Name = "\0";
                    Size = dim2(1, -12, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255);
                    ZIndex = 10;
                }); library:apply_theme(button, "accent", "TextColor3");
                
                library:create( "UIPadding" , {
                    Parent = button;
                    PaddingTop = dim(0, 1);
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });
                
                return button
            end
            
            function cfg.set_visible(bool)
                local a = bool and cfg.y_size or 0
                library:tween(items[ "dropdown_holder" ], {Size = dim_offset(items[ "dropdown" ].AbsoluteSize.X, a)})

                items[ "dropdown_holder" ].Position = dim2(0, items[ "dropdown" ].AbsolutePosition.X, 0, items[ "dropdown" ].AbsolutePosition.Y + 80)
                if not (self.sanity and library.current_open == self) then 
                    library:close_element(cfg)
                end
            end
            
            function cfg.set(value)
                local selected = {}
                local isTable = type(value) == "table"

                for _, option in cfg.option_instances do 
                    if option.Text == value or (isTable and find(value, option.Text)) then 
                        insert(selected, option.Text)
                        cfg.multi_items = selected
                        option.TextColor3 = themes.preset.accent
                    else
                        option.TextColor3 = rgb(72, 72, 73)
                    end
                end

                items[ "sub_text" ].Text = isTable and concat(selected, ", ") or selected[1] or ""
                flags[cfg.flag] = isTable and selected or selected[1]
                
                cfg.callback(flags[cfg.flag]) 
            end
            
            function cfg.refresh_options(list) 
                cfg.y_size = 0

                for _, option in cfg.option_instances do 
                    option:Destroy() 
                end
                
                cfg.option_instances = {} 

                for _, option in list do 
                    local button = cfg.render_option(option)
                    cfg.y_size += button.AbsoluteSize.Y + 6 -- super annoying manual sizing but oh well
                    insert(cfg.option_instances, button)
                    
                    button.MouseButton1Down:Connect(function()
                        if cfg.multi then 
                            local selected_index = find(cfg.multi_items, button.Text)
                            
                            if selected_index then 
                                remove(cfg.multi_items, selected_index)
                            else
                                insert(cfg.multi_items, button.Text)
                            end
                            
                            cfg.set(cfg.multi_items) 				
                        else 
                            cfg.set_visible(false)
                            cfg.open = false 
                            
                            cfg.set(button.Text)
                        end
                    end)
                end
            end

            items[ "dropdown" ].MouseButton1Click:Connect(function()
                cfg.open = not cfg.open 
                
                cfg.set_visible(cfg.open)
            end)

            if cfg.seperator then 
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = self.items[ "elements" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 1, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(36, 36, 37)
                });
            end 

            flags[cfg.flag] = {} 
            config_flags[cfg.flag] = cfg.set
            
            cfg.refresh_options(cfg.options)
            cfg.set(cfg.default)
                
            return setmetatable(cfg, library)
        end

        function library:label(options)
            local cfg = {
                enabled = options.enabled or nil,
                name = options.name or "Toggle",
                seperator = options.seperator or options.Seperator or false;
                info = options.info or nil; 

                items = {};
            }

            local items = cfg.items; do 
                items[ "label" ] = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    Parent = self.items[ "elements" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(245, 245, 245);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "label" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                if cfg.info then 
                    items[ "info" ] = library:create( "TextLabel" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(130, 130, 130);
                        BorderColor3 = rgb(0, 0, 0);
                        TextWrapped = true;
                        Text = cfg.info;
                        Parent = items[ "label" ];
                        Name = "\0";
                        Position = dim2(0, 5, 0, 17);
                        Size = dim2(1, -10, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                end 
                
                library:create( "UIPadding" , {
                    Parent = items[ "name" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });
                
                items[ "right_components" ] = library:create( "Frame" , {
                    Parent = items[ "label" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    FillDirection = Enum.FillDirection.Horizontal;
                    HorizontalAlignment = Enum.HorizontalAlignment.Right;
                    Parent = items[ "right_components" ];
                    Padding = dim(0, 9);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });                
            end 

            if cfg.seperator then 
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = self.items[ "elements" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 1, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(36, 36, 37)
                });
            end 

            return setmetatable(cfg, library)
        end 
        
        function library:colorpicker(options) 
            local cfg = {
                name = options.name or "Color", 
                flag = options.flag or library:next_flag(),

                color = options.color or color(1, 1, 1), -- Default to white color if not provided
                alpha = options.alpha and 1 - options.alpha or 0,
                
                open = false, 
                callback = options.callback or function() end,
                items = {};

                seperator = options.seperator or options.Seperator or false;
            }

            local dragging_sat = false 
            local dragging_hue = false 
            local dragging_alpha = false 

            local h, s, v = cfg.color:ToHSV() 
            local a = cfg.alpha 

            flags[cfg.flag] = {Color = cfg.color, Transparency = cfg.alpha}

            local label; 
            if not self.items.right_components then 
                label = self:label({name = cfg.name, seperator = cfg.seperator})
            end

            local items = cfg.items; do 
                -- Component
                    items[ "colorpicker" ] = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        AnchorPoint = vec2(1, 0);
                        Parent = label and label.items.right_components or self.items[ "right_components" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        Size = dim2(0, 16, 0, 16);
                        BorderSizePixel = 0;
                        TextSize = 14;
                        BackgroundColor3 = rgb(54, 31, 184)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "colorpicker" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    items[ "colorpicker_inline" ] = library:create( "Frame" , {
                        Parent = items[ "colorpicker" ];
                        Size = dim2(1, -2, 1, -2);
                        Name = "\0";
                        BorderMode = Enum.BorderMode.Inset;
                        BorderColor3 = rgb(0, 0, 0);
                        Position = dim2(0, 1, 0, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(54, 31, 184)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "colorpicker_inline" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    library:create( "UIGradient" , {
                        Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))};
                        Parent = items[ "colorpicker_inline" ]
                    });         
                --
                
                -- Colorpicker
                    items[ "colorpicker_holder" ] = library:create( "Frame" , {
                        Parent = library[ "other" ];
                        Name = "\0";
                        Position = dim2(0.20000000298023224, 20, 0.296999990940094, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 166, 0, 197);
                        BorderSizePixel = 0;
                        Visible = true;
                        BackgroundColor3 = rgb(25, 25, 29)
                    });

                    items[ "colorpicker_fade" ] = library:create( "Frame" , {
                        Parent = items[ "colorpicker_holder" ];
                        Name = "\0";
                        BackgroundTransparency = 0;
                        Position = dim2(0, 0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        ZIndex = 100;
                        BackgroundColor3 = rgb(25, 25, 29)
                    });
                    
                    items[ "colorpicker_components" ] = library:create( "Frame" , {
                        Parent = items[ "colorpicker_holder" ];
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(22, 22, 24)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "colorpicker_components" ];
                        CornerRadius = dim(0, 6)
                    });
                    
                    items[ "saturation_holder" ] = library:create( "Frame" , {
                        Parent = items[ "colorpicker_components" ];
                        Name = "\0";
                        Position = dim2(0, 7, 0, 7);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -14, 1, -80);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 39, 39)
                    });
                    
                    items[ "sat" ] = library:create( "TextButton" , {
                        Parent = items[ "saturation_holder" ];
                        Name = "\0";
                        Size = dim2(1, 0, 1, 0);
                        Text = "";
                        AutoButtonColor = false;
                        BorderColor3 = rgb(0, 0, 0);
                        ZIndex = 2;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "sat" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    library:create( "UIGradient" , {
                        Rotation = 270;
                        Transparency = numseq{numkey(0, 0), numkey(1, 1)};
                        Parent = items[ "sat" ];
                        Color = rgbseq{rgbkey(0, rgb(0, 0, 0)), rgbkey(1, rgb(0, 0, 0))}
                    });
                    
                    items[ "val" ] = library:create( "Frame" , {
                        Name = "\0";
                        Parent = items[ "saturation_holder" ];
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIGradient" , {
                        Parent = items[ "val" ];
                        Transparency = numseq{numkey(0, 0), numkey(1, 1)}
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "val" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "saturation_holder" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    items[ "satvalpicker" ] = library:create( "TextButton" , {
                        BorderColor3 = rgb(0, 0, 0);
                        AutoButtonColor = false;
                        Text = "";
                        AnchorPoint = vec2(0, 1);
                        Parent = items[ "saturation_holder" ];
                        Name = "\0";
                        Position = dim2(0, 0, 4, 0);
                        Size = dim2(0, 8, 0, 8);
                        ZIndex = 5;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 0, 0)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "satvalpicker" ];
                        CornerRadius = dim(0, 9999)
                    });
                    
                    library:create( "UIStroke" , {
                        Color = rgb(255, 255, 255);
                        Parent = items[ "satvalpicker" ];
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    });
                    
                    items[ "hue_gradient" ] = library:create( "TextButton" , {
                        Parent = items[ "colorpicker_components" ];
                        Name = "\0";
                        Position = dim2(0, 10, 1, -64);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -20, 0, 8);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255);
                        AutoButtonColor = false;
                        Text = "";
                    });
                    
                    library:create( "UIGradient" , {
                        Color = rgbseq{rgbkey(0, rgb(255, 0, 0)), rgbkey(0.17, rgb(255, 255, 0)), rgbkey(0.33, rgb(0, 255, 0)), rgbkey(0.5, rgb(0, 255, 255)), rgbkey(0.67, rgb(0, 0, 255)), rgbkey(0.83, rgb(255, 0, 255)), rgbkey(1, rgb(255, 0, 0))};
                        Parent = items[ "hue_gradient" ]
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "hue_gradient" ];
                        CornerRadius = dim(0, 6)
                    });
                    
                    items[ "hue_picker" ] = library:create( "TextButton" , {
                        BorderColor3 = rgb(0, 0, 0);
                        AutoButtonColor = false;
                        Text = "";
                        AnchorPoint = vec2(0, 0.5);
                        Parent = items[ "hue_gradient" ];
                        Name = "\0";
                        Position = dim2(0, 0, 0.5, 0);
                        Size = dim2(0, 8, 0, 8);
                        ZIndex = 5;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 0, 0)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "hue_picker" ];
                        CornerRadius = dim(0, 9999)
                    });
                    
                    library:create( "UIStroke" , {
                        Color = rgb(255, 255, 255);
                        Parent = items[ "hue_picker" ];
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    });
                    
                    items[ "alpha_gradient" ] = library:create( "TextButton" , {
                        Parent = items[ "colorpicker_components" ];
                        Name = "\0";
                        Position = dim2(0, 10, 1, -46);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -20, 0, 8);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(25, 25, 29);
                        AutoButtonColor = false;
                        Text = "";
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "alpha_gradient" ];
                        CornerRadius = dim(0, 6)
                    });
                    
                    items[ "alpha_picker" ] = library:create( "TextButton" , {
                        BorderColor3 = rgb(0, 0, 0);
                        AutoButtonColor = false;
                        Text = "";
                        AnchorPoint = vec2(0, 0.5);
                        Parent = items[ "alpha_gradient" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0.5, 0);
                        Size = dim2(0, 8, 0, 8);
                        ZIndex = 5;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 0, 0)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "alpha_picker" ];
                        CornerRadius = dim(0, 9999)
                    });
                    
                    library:create( "UIStroke" , {
                        Color = rgb(255, 255, 255);
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                        Parent = items[ "alpha_picker" ]
                    });
                    
                    library:create( "UIGradient" , {
                        Color = rgbseq{rgbkey(0, rgb(0, 0, 0)), rgbkey(1, rgb(255, 255, 255))};
                        Parent = items[ "alpha_gradient" ]
                    });
                    
                    items[ "alpha_indicator" ] = library:create( "ImageLabel" , {
                        ScaleType = Enum.ScaleType.Tile;
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = items[ "alpha_gradient" ];
                        Image = "rbxassetid://18274452449";
                        BackgroundTransparency = 1;
                        Name = "\0";
                        Size = dim2(1, 0, 1, 0);
                        TileSize = dim2(0, 6, 0, 6);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    library:create( "UIGradient" , {
                        Color = rgbseq{rgbkey(0, rgb(112, 112, 112)), rgbkey(1, rgb(255, 0, 0))};
                        Transparency = numseq{numkey(0, 0.8062499761581421), numkey(1, 0)};
                        Parent = items[ "alpha_indicator" ]
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "alpha_indicator" ];
                        CornerRadius = dim(0, 6)
                    });
                    
                    library:create( "UIGradient" , {
                        Rotation = 90;
                        Parent = items[ "colorpicker_components" ];
                        Color = rgbseq{rgbkey(0, rgb(255, 255, 255)), rgbkey(1, rgb(66, 66, 66))}
                    });

                    items[ "input" ] = library:create( "TextBox" , {
                        FontFace = fonts.font;
                        AnchorPoint = vec2(1, 1);
                        Text = "";
                        Parent = items[ "colorpicker_components" ];
                        Name = "\0";
                        TextTruncate = Enum.TextTruncate.AtEnd;
                        BorderSizePixel = 0;
                        PlaceholderColor3 = rgb(255, 255, 255);
                        CursorPosition = -1;
                        ClearTextOnFocus = false;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255);
                        TextColor3 = rgb(72, 72, 72);
                        BorderColor3 = rgb(0, 0, 0);
                        Position = dim2(1, -8, 1, -11);
                        Size = dim2(1, -16, 0, 18);
                        BackgroundColor3 = rgb(33, 33, 35)
                    }); 
                    
                    library:create( "UICorner" , {
                        Parent = items[ "input" ];
                        CornerRadius = dim(0, 3)
                    });
                    
                    items[ "UICorenr" ] = library:create( "UICorner" , { -- fire misstypo (im not fixing this RAWR)
                        Parent = items[ "colorpicker_holder" ];
                        Name = "\0";
                        CornerRadius = dim(0, 4)
                    });
                --                  
            end;

            function cfg.set_visible(bool)
                items[ "colorpicker_fade" ].BackgroundTransparency = 0
                items[ "colorpicker_holder" ].Parent = bool and library[ "items" ] or library[ "other" ]
                items[ "colorpicker_holder" ].Position = dim_offset(items[ "colorpicker" ].AbsolutePosition.X, items[ "colorpicker" ].AbsolutePosition.Y + items[ "colorpicker" ].AbsoluteSize.Y + 45)

                library:tween(items[ "colorpicker_fade" ], {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, 0.4)
                library:tween(items[ "colorpicker_holder" ], {Position = items[ "colorpicker_holder" ].Position + dim_offset(0, 20)}) -- p100 check
                
                if not (self.sanity and library.current_open == self and self.open) then 
                    library:close_element(cfg)
                end
            end

            function cfg.set(color, alpha)
                if type(color) == "boolean" then 
                    return
                end 

                if color then 
                    h, s, v = color:ToHSV()
                end
                
                if alpha then 
                    a = alpha
                end 
                
                local Color = hsv(h, s, v)

                -- Ok so quick story, should I cache any of this? no...?? anyways I know this code is very bad but its your fault for buying a ui with animations (on a serious note im too lazy to make this look nice)
                -- Also further note, yeah I kind of did this scale_factor * size-valuesize.plane because then I would have to do tomfoolery to make it clip properly.
                library:tween(items[ "hue_picker" ], {Position = dim2(0, (items[ "hue_gradient" ].AbsoluteSize.X - items[ "hue_picker" ].AbsoluteSize.X) * h, 0.5, 0)}, Enum.EasingStyle.Linear, 0.05)
                library:tween(items[ "alpha_picker" ], {Position = dim2(0, (items[ "alpha_gradient" ].AbsoluteSize.X - items[ "alpha_picker" ].AbsoluteSize.X) * (1 - a), 0.5, 0)}, Enum.EasingStyle.Linear, 0.05)
                library:tween(items[ "satvalpicker" ], {Position = dim2(0, s * (items[ "saturation_holder" ].AbsoluteSize.X - items[ "satvalpicker" ].AbsoluteSize.X), 1, 1 - v * (items[ "saturation_holder" ].AbsoluteSize.Y - items[ "satvalpicker" ].AbsoluteSize.Y))}, Enum.EasingStyle.Linear, 0.05)

                items[ "alpha_indicator" ]:FindFirstChildOfClass("UIGradient").Color = rgbseq{rgbkey(0, rgb(112, 112, 112)), rgbkey(1, hsv(h, 1, 1))}; -- shit code
                
                items[ "colorpicker" ].BackgroundColor3 = Color
                items[ "colorpicker_inline" ].BackgroundColor3 = Color
                items[ "saturation_holder" ].BackgroundColor3 = hsv(h, 1, 1)

                items[ "hue_picker" ].BackgroundColor3 = hsv(h, 1, 1)
                items[ "alpha_picker" ].BackgroundColor3 = hsv(h, 1, 1 - a)
                items[ "satvalpicker" ].BackgroundColor3 = hsv(h, s, v)

                flags[cfg.flag] = {
                    Color = Color;
                    Transparency = a 
                }
                
                local color = items[ "colorpicker" ].BackgroundColor3
                items[ "input" ].Text = string.format("%s, %s, %s, ", library:round(color.R * 255), library:round(color.G * 255), library:round(color.B * 255))
                items[ "input" ].Text ..= library:round(1 - a, 0.01)
                
                cfg.callback(Color, a)
            end
            
            function cfg.update_color(pos) 
                local offset
                if pos then
                    offset = vec2(pos.X, pos.Y)
                else
                    local mouse = uis:GetMouseLocation() 
                    offset = vec2(mouse.X, mouse.Y - gui_offset) 
                end

                if dragging_sat then	
                    s = math.clamp((offset - items["sat"].AbsolutePosition).X / items["sat"].AbsoluteSize.X, 0, 1)
                    v = 1 - math.clamp((offset - items["sat"].AbsolutePosition).Y / items["sat"].AbsoluteSize.Y, 0, 1)
                elseif dragging_hue then
                    h = math.clamp((offset - items[ "hue_gradient" ].AbsolutePosition).X / items[ "hue_gradient" ].AbsoluteSize.X, 0, 1)
                elseif dragging_alpha then
                    a = 1 - math.clamp((offset - items[ "alpha_gradient" ].AbsolutePosition).X / items[ "alpha_gradient" ].AbsoluteSize.X, 0, 1)
                end

                cfg.set()
            end

            items[ "colorpicker" ].MouseButton1Click:Connect(function()
                cfg.open = not cfg.open 

                cfg.set_visible(cfg.open)            
            end)

            uis.InputChanged:Connect(function(input)
                if (dragging_sat or dragging_hue or dragging_alpha) and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    cfg.update_color(input.Position) 
                end
            end)

            library:connection(uis.InputEnded, function(input)
                if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                    dragging_sat = false
                    dragging_hue = false
                    dragging_alpha = false
                end
            end)    

            items[ "alpha_gradient" ].MouseButton1Down:Connect(function()
                dragging_alpha = true 
            end)
            
            items[ "hue_gradient" ].MouseButton1Down:Connect(function()
                dragging_hue = true 
            end)
            
            items[ "sat" ].MouseButton1Down:Connect(function()
                dragging_sat = true  
            end)

            items[ "input" ].FocusLost:Connect(function()
                local text = items[ "input" ].Text
                local r, g, b, a = library:convert(text)
                
                if r and g and b and a then 
                    cfg.set(rgb(r, g, b), 1 - a)
                end 
            end)

            items[ "input" ].Focused:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = rgb(245, 245, 245)})
            end)

            items[ "input" ].FocusLost:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = rgb(72, 72, 72)})
            end)
            
            cfg.set(cfg.color, cfg.alpha)
            config_flags[cfg.flag] = cfg.set

            return setmetatable(cfg, library)
        end 

        function library:textbox(options) 
            local cfg = {
                name = options.name or "TextBox",
                placeholder = options.placeholder or options.placeholdertext or options.holder or options.holdertext or "type here...",
                default = options.default or "",
                flag = options.flag or library:next_flag(),
                callback = options.callback or function() end,
                visible = options.visible or true,
                items = {};
            }

            flags[cfg.flag] = cfg.default

            local items = cfg.items; do 
                items[ "textbox" ] = library:create( "TextButton" , {
                    LayoutOrder = -1;
                    FontFace = fonts.font;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    Parent = self.items[ "elements" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(245, 245, 245);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "textbox" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "name" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });
                
                items[ "right_components" ] = library:create( "Frame" , {
                    Parent = items[ "textbox" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 4, 0, 19);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 12);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "right_components" ];
                    Padding = dim(0, 7);
                    SortOrder = Enum.SortOrder.LayoutOrder;
                    FillDirection = Enum.FillDirection.Horizontal
                });
                
                items[ "input" ] = library:create( "TextBox" , {
                    FontFace = fonts.font;
                    Text = "";
                    Parent = items[ "right_components" ];
                    Name = "\0";
                    TextTruncate = Enum.TextTruncate.AtEnd;
                    BorderSizePixel = 0;
                    PlaceholderColor3 = rgb(255, 255, 255);
                    CursorPosition = -1;
                    ClearTextOnFocus = false;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255);
                    TextColor3 = rgb(72, 72, 72);
                    BorderColor3 = rgb(0, 0, 0);
                    Position = dim2(1, 0, 0, 0);
                    Size = dim2(1, -4, 0, 30);
                    BackgroundColor3 = rgb(33, 33, 35)
                }); 

                library:create( "UICorner" , {
                    Parent = items[ "input" ];
                    CornerRadius = dim(0, 3)
                });                
                
                library:create( "UIPadding" , {
                    Parent = items[ "right_components" ];
                    PaddingTop = dim(0, 4);
                    PaddingRight = dim(0, 4)
                });
            end 
            
            function cfg.set(text) 
                flags[cfg.flag] = text

                items[ "input" ].Text = text

                cfg.callback(text)
            end 
            
            items[ "input" ]:GetPropertyChangedSignal("Text"):Connect(function()
                cfg.set(items[ "input" ].Text) 
            end)

            items[ "input" ].Focused:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = rgb(245, 245, 245)})
            end)

            items[ "input" ].FocusLost:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = rgb(72, 72, 72)})
            end)
                
            if cfg.default then 
                cfg.set(cfg.default) 
            end

            config_flags[cfg.flag] = cfg.set

            return setmetatable(cfg, library)
        end

        function library:keybind(options) 
            local cfg = {
                flag = options.flag or library:next_flag(),
                callback = options.callback or function() end,
                name = options.name or nil, 
                ignore_key = options.ignore or false, 

                key = options.key or nil, 
                mode = options.mode or "Toggle",
                active = options.default or false, 

                open = false,
                binding = nil, 

                hold_instances = {},
                items = {};
            }

            flags[cfg.flag] = {
                mode = cfg.mode,
                key = cfg.key, 
                active = cfg.active
            }

            local items = cfg.items; do 
                -- Component
                    items[ "keybind_element" ] = library:create( "TextButton" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        Parent = self.items[ "elements" ];
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Size = dim2(1, 0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    items[ "name" ] = library:create( "TextLabel" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(245, 245, 245);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = cfg.name;
                        Parent = items[ "keybind_element" ];
                        Name = "\0";
                        Size = dim2(1, 0, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIPadding" , {
                        Parent = items[ "name" ];
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });
                    
                    items[ "right_components" ] = library:create( "Frame" , {
                        Parent = items[ "keybind_element" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIListLayout" , {
                        FillDirection = Enum.FillDirection.Horizontal;
                        HorizontalAlignment = Enum.HorizontalAlignment.Right;
                        Parent = items[ "right_components" ];
                        Padding = dim(0, 7);
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                    
                    items[ "keybind_holder" ] = library:create( "TextButton" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        Parent = items[ "right_components" ];
                        AutoButtonColor = false;
                        AnchorPoint = vec2(1, 0);
                        Size = dim2(0, 0, 0, 16);
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.X;
                        TextSize = 14;
                        BackgroundColor3 = rgb(33, 33, 35)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "keybind_holder" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    items[ "key" ] = library:create( "TextLabel" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(86, 86, 87);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "LSHIFT";
                        Parent = items[ "keybind_holder" ];
                        Name = "\0";
                        Size = dim2(1, -12, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIPadding" , {
                        Parent = items[ "key" ];
                        PaddingTop = dim(0, 1);
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });                                  
                -- 
                
                -- Mode Holder
                    items[ "dropdown" ] = library:create( "Frame" , {
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = library.items;
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Position = dim2(0, 0, 0, 0);
                        Size = dim2(0, 0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.X;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    items[ "inline" ] = library:create( "Frame" , {
                        Parent = items[ "dropdown" ];
                        Size = dim2(1, 0, 1, 0);
                        Name = "\0";
                        ClipsDescendants = true;
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(22, 22, 24)
                    });
                    
                    library:create( "UIPadding" , {
                        PaddingBottom = dim(0, 6);
                        PaddingTop = dim(0, 3);
                        PaddingLeft = dim(0, 3);
                        Parent = items[ "inline" ]
                    });
                    
                    library:create( "UIListLayout" , {
                        Parent = items[ "inline" ];
                        Padding = dim(0, 5);
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "inline" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    local options = {"Hold", "Toggle", "Always"}
                    
                    cfg.y_size = 20
                    for _, option in options do                        
                        local name = library:create( "TextButton" , {
                            FontFace = fonts.font;
                            TextColor3 = rgb(72, 72, 73);
                            BorderColor3 = rgb(0, 0, 0);
                            Text = option;
                            Parent = items[ "inline" ];
                            Name = "\0";
                            Size = dim2(0, 0, 0, 0);
                            BackgroundTransparency = 1;
                            TextXAlignment = Enum.TextXAlignment.Left;
                            BorderSizePixel = 0;
                            AutomaticSize = Enum.AutomaticSize.XY;
                            TextSize = 14;
                            BackgroundColor3 = rgb(255, 255, 255)
                        }); cfg.hold_instances[option] = name
                        library:apply_theme(name, "accent", "TextColor3")
                        
                        cfg.y_size += name.AbsoluteSize.Y

                        library:create( "UIPadding" , {
                            Parent = name;
                            PaddingTop = dim(0, 1);
                            PaddingRight = dim(0, 5);
                            PaddingLeft = dim(0, 5)
                        });

                        name.MouseButton1Click:Connect(function()
                            cfg.set(option)

                            cfg.set_visible(false)

                            cfg.open = false
                        end)
                    end
                -- 
            end 
            
            function cfg.modify_mode_color(path) -- ts so frikin tuff 💀
                for _, v in cfg.hold_instances do 
                    v.TextColor3 = rgb(72, 72, 72)
                end 

                cfg.hold_instances[path].TextColor3 = themes.preset.accent
            end

            function cfg.set_mode(mode) 
                cfg.mode = mode 

                if mode == "Always" then
                    cfg.set(true)
                elseif mode == "Hold" then
                    cfg.set(false)
                end

                flags[cfg.flag]["mode"] = mode
                cfg.modify_mode_color(mode)
            end 

            function cfg.set(input)
                if type(input) == "boolean" then 
                    cfg.active = input

                    if cfg.mode == "Always" then 
                        cfg.active = true
                    end
                elseif tostring(input):find("Enum") then 
                    input = input.Name == "Escape" and "NONE" or input
                    
                    cfg.key = input or "NONE"	
                elseif find({"Toggle", "Hold", "Always"}, input) then 
                    if input == "Always" then 
                        cfg.active = true 
                    end 

                    cfg.mode = input
                    cfg.set_mode(cfg.mode) 
                elseif type(input) == "table" then 
                    input.key = type(input.key) == "string" and input.key ~= "NONE" and library:convert_enum(input.key) or input.key
                    input.key = input.key == Enum.KeyCode.Escape and "NONE" or input.key

                    cfg.key = input.key or "NONE"
                    cfg.mode = input.mode or "Toggle"

                    if input.active then
                        cfg.active = input.active
                    end

                    cfg.set_mode(cfg.mode) 
                end 

                cfg.callback(cfg.active)

                local text = tostring(cfg.key) ~= "Enums" and (keys[cfg.key] or tostring(cfg.key):gsub("Enum.", "")) or nil
                local __text = text and (tostring(text):gsub("KeyCode.", ""):gsub("UserInputType.", ""))
                
                items[ "key" ].Text = __text

                flags[cfg.flag] = {
                    mode = cfg.mode,
                    key = cfg.key, 
                    active = cfg.active
                }
            end

            function cfg.set_visible(bool)
                local size = bool and cfg.y_size or 0
                library:tween(items[ "dropdown" ], {Size = dim_offset(items[ "keybind_holder" ].AbsoluteSize.X, size)})

                items[ "dropdown" ].Position = dim_offset(items[ "keybind_holder" ].AbsolutePosition.X, items[ "keybind_holder" ].AbsolutePosition.Y + items[ "keybind_holder" ].AbsoluteSize.Y + 60)
            end
        
            items[ "keybind_holder" ].MouseButton1Down:Connect(function()
                task.wait()
                items[ "key" ].Text = "..."	

                cfg.binding = library:connection(uis.InputBegan, function(keycode, game_event)  
                    cfg.set(keycode.KeyCode ~= Enum.KeyCode.Unknown and keycode.KeyCode or keycode.UserInputType)
                    
                    cfg.binding:Disconnect() 
                    cfg.binding = nil
                end)
            end)

            items[ "keybind_holder" ].MouseButton2Down:Connect(function()
                cfg.open = not cfg.open 

                cfg.set_visible(cfg.open)
            end)

            library:connection(uis.InputBegan, function(input, game_event) 
                if not game_event then
                    local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType

                    if selected_key == cfg.key then 
                        if cfg.mode == "Toggle" then 
                            cfg.active = not cfg.active
                            cfg.set(cfg.active)
                        elseif cfg.mode == "Hold" then 
                            cfg.set(true)
                        end
                    end
                end
            end)    

            library:connection(uis.InputEnded, function(input, game_event) 
                if game_event then 
                    return 
                end 

                local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType
    
                if selected_key == cfg.key then
                    if cfg.mode == "Hold" then 
                        cfg.set(false)
                    end
                end
            end)
            
            cfg.set({mode = cfg.mode, active = cfg.active, key = cfg.key})           
            config_flags[cfg.flag] = cfg.set

            return setmetatable(cfg, library)
        end

        function library:button(options) 
            local cfg = {
                name = options.name or "TextBox",
                callback = options.callback or function() end,
                items = {};
            }
            
            local items = cfg.items; do 
                items[ "button_element" ] = library:create( "Frame" , {
                    Parent = self.items[ "elements" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                items[ "button" ] = library:create( "TextButton" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    AutoButtonColor = false;
                    AnchorPoint = vec2(1, 0);
                    Parent = items[ "button_element" ];
                    Name = "\0";
                    Position = dim2(1, -4, 0, 0);
                    Size = dim2(1, -8, 0, 30);
                    BorderSizePixel = 0;
                    TextSize = 14;
                    BackgroundColor3 = rgb(33, 33, 35)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "button" ];
                    CornerRadius = dim(0, 3)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(245, 245, 245);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "button" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 1, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); library:apply_theme(items[ "name" ], "accent", "BackgroundColor3");                            
            end 

            items[ "button" ].MouseButton1Click:Connect(function()
                cfg.callback()

                items[ "name" ].TextColor3 = themes.preset.accent 
                library:tween(items[ "name" ], {TextColor3 = rgb(245, 245, 245)})
            end)
            
            return setmetatable(cfg, library)
        end 

        function library:settings(options)  
            local cfg = {
                open = false; 
                items = {}; 
                sanity = true; -- made this for my own sanity.
            }

            local items = cfg.items; do 
                items[ "outline" ] = library:create( "Frame" , {
                    Name = "\0";
                    Visible = true;
                    Parent = library[ "items" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 0, 0);
                    ClipsDescendants = true;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(25, 25, 29)
                });
                
                items[ "inline" ] = library:create( "Frame" , {
                    Parent = items[ "outline" ];
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(22, 22, 24)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "inline" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "elements" ] = library:create( "Frame" , {
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = items[ "inline" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 10, 0, 10);
                    Size = dim2(1, -20, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "elements" ];
                    Padding = dim(0, 10);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UIPadding" , {
                    PaddingBottom = dim(0, 15);
                    Parent = items[ "elements" ]
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "outline" ];
                    CornerRadius = dim(0, 7)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "fade" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "tick" ] = library:create( "ImageButton" , {
                    Image = "rbxassetid://128797200442698";
                    Name = "\0";
                    AutoButtonColor = false;
                    Parent = self.items[ "right_components" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 16, 0, 16);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });                
            end 

            function cfg.set_visible(bool)                 
                library:tween(items[ "outline" ], {Size = dim_offset(bool and 240 or 0, 0)})
                items[ "outline" ].Position = dim_offset(items[ "tick" ].AbsolutePosition.X, items[ "tick" ].AbsolutePosition.Y + 90)
                library:close_element(cfg)
            end
            
            items[ "tick" ].MouseButton1Click:Connect(function()
                cfg.open = not cfg.open

                cfg.set_visible(cfg.open)
            end)

            return setmetatable(cfg, library)
        end 

        function library:list(properties) 
            local cfg = {
                items = {};
                options = properties.options or {"1", "2", "3"};
                flag = properties.flag or library:next_flag();    
                callback = properties.callback or function() end;
                data_store = {};        
                current_element;
            }

            local items = cfg.items; do
                items[ "list" ] = library:create( "Frame" , {
                    Parent = self.items[ "elements" ];
                    BackgroundTransparency = 1;
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "list" ];
                    Padding = dim(0, 10);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "list" ];
                    PaddingRight = dim(0, 4);
                    PaddingLeft = dim(0, 4)
                });
            end 

            function cfg.refresh_options(options_to_refresh) -- ignore goofy parameter
                for _,option in cfg.data_store do 
                    option:Destroy()
                end

                for _, option_data in options_to_refresh do -- haha u skids no next >_<
                    local button = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        AnchorPoint = vec2(1, 0);
                        Parent = items[ "list" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        Size = dim2(1, 0, 0, 30);
                        BorderSizePixel = 0;
                        TextSize = 14;
                        BackgroundColor3 = rgb(33, 33, 35)
                    }); cfg.data_store[#cfg.data_store + 1] = button;

                    local name = library:create( "TextLabel" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(72, 72, 73);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = option_data;
                        Parent = button;
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = button;
                        CornerRadius = dim(0, 3)
                    });     

                    button.MouseButton1Click:Connect(function()
                        local current = cfg.current_element 
                        if current and current ~= name then 
                            library:tween(current, {TextColor3 = rgb(72, 72, 72)})
                        end

                        flags[cfg.flag] = option_data
                        cfg.callback(option_data)
                        library:tween(name, {TextColor3 = rgb(245, 245, 245)})
                        cfg.current_element = name
                    end)

                    name.MouseEnter:Connect(function()
                        if cfg.current_element == name then 
                            return 
                        end 

                        library:tween(name, {TextColor3 = rgb(140, 140, 140)})
                    end)

                    name.MouseLeave:Connect(function()
                        if cfg.current_element == name then 
                            return 
                        end 

                        library:tween(name, {TextColor3 = rgb(72, 72, 72)})
                    end)
                end
            end

            cfg.refresh_options(cfg.options)

            return setmetatable(cfg, library)
        end 

        function library:init_config(window) 
            window:seperator({name = "Settings"})
            local main = window:tab({name = "Configs", tabs = {"Main"}})
            
            local column = main:column({})
            local section = column:section({name = "Configs", size = 1, default = true, icon = "rbxassetid://139628202576511"})
            config_holder = section:list({options = {"Report", "This", "Error", "To", "Finobe"}, callback = function(option) end, flag = "config_name_list"}); library:update_config_list()
            
            local column = main:column({})
            local section = column:section({name = "Settings", side = "right", size = 1, default = true, icon = "rbxassetid://129380150574313"})
            section:textbox({name = "Config name:", flag = "config_name_text"})
            local function cfg_path(name)
                return library.directory .. "/configs/" .. name .. ".cfg"
            end
            local function clean_name(name)
                name = tostring(name or ""):gsub("[^%w _%-]", ""):gsub("^%s+", ""):gsub("%s+$", "")
                return name
            end
            local function notify(info)
                pcall(function() notifications:create_notification({name = "Configs", info = info}) end)
            end

            section:button({name = "Save", callback = function()
                local name = clean_name(flags["config_name_text"])
                if name == "" then name = clean_name(flags["config_name_list"]) end
                if name == "" then notify("Type a config name first") return end
                local ok = pcall(function() writefile(cfg_path(name), library:get_config()) end)
                library:update_config_list()
                notify(ok and ("Saved config:\n" .. name) or "Couldn't save config")
            end})
            section:button({name = "Load", callback = function()
                local name = clean_name(flags["config_name_list"])
                if name == "" then notify("Select a config first") return end
                local ok, err = pcall(function() library:load_config(readfile(cfg_path(name))) end)
                notify(ok and ("Loaded config:\n" .. name) or "Couldn't load config")
            end})
            section:button({name = "Delete", callback = function()
                local name = clean_name(flags["config_name_list"])
                if name == "" then return end
                pcall(function() delfile(cfg_path(name)) end)
                library:update_config_list()
                notify("Deleted config:\n" .. name)
            end})
            section:colorpicker({name = "Menu Accent", callback = function(color, alpha) library:update_theme("accent", color) end, color = themes.preset.accent})
            section:keybind({name = "Menu Bind", callback = function(bool) window.toggle_menu(bool) end, default = true})
        end
    --

    -- Notification Library
        function notifications:refresh_notifs() 
            local offset = 50

            for i, v in notifications.notifs do
                local Position = vec2(20, offset)
                library:tween(v, {Position = dim_offset(Position.X, Position.Y)}, Enum.EasingStyle.Quad, 0.4)
                offset += (v.AbsoluteSize.Y + 10)
            end

            return offset
        end
        
        function notifications:fade(path, is_fading)
            local fading = is_fading and 1 or 0 
            
            library:tween(path, {BackgroundTransparency = fading}, Enum.EasingStyle.Quad, 1)

            for _, instance in path:GetDescendants() do 
                if not instance:IsA("GuiObject") then 
                    if instance:IsA("UIStroke") then
                        library:tween(instance, {Transparency = fading}, Enum.EasingStyle.Quad, 1)
                    end
        
                    continue
                end 
        
                if instance:IsA("TextLabel") then
                    library:tween(instance, {TextTransparency = fading})
                elseif instance:IsA("Frame") then
                    library:tween(instance, {BackgroundTransparency = instance.Transparency and 0.6 and is_fading and 1 or 0.6}, Enum.EasingStyle.Quad, 1)
                end
            end
        end 
        
        function notifications:create_notification(options)
            local cfg = {
                name = options.name or "This is a title!";
                info = options.info or "This is extra info!";
                lifetime = options.lifetime or 3;
                items = {};
                outline;
            }

            local items = cfg.items; do 
                items[ "notification" ] = library:create( "Frame" , {
                    Parent = library[ "items" ];
                    Size = dim2(0, 210, 0, 53);
                    Name = "\0";
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    AnchorPoint = vec2(1, 0);
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(14, 14, 16)
                });
                
                library:create( "UIStroke" , {
                    Color = rgb(23, 23, 29);
                    Parent = items[ "notification" ];
                    Transparency = 1;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                });
                
                items[ "title" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(255, 255, 255);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "notification" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 7, 0, 6);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "notification" ];
                    CornerRadius = dim(0, 3)
                });
                
                items[ "info" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(145, 145, 145);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.info;
                    Parent = items[ "notification" ];
                    Name = "\0";
                    Position = dim2(0, 9, 0, 22);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    TextWrapped = true;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIPadding" , {
                    PaddingBottom = dim(0, 17);
                    PaddingRight = dim(0, 8);
                    Parent = items[ "info" ]
                });
                
                items[ "bar" ] = library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "notification" ];
                    Name = "\0";
                    Position = dim2(0, 8, 1, -6);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 0, 5);
                    BackgroundTransparency = 1;
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.accent
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "bar" ];
                    CornerRadius = dim(0, 999)
                });
                
                library:create( "UIPadding" , {
                    PaddingRight = dim(0, 8);
                    Parent = items[ "notification" ]
                });
            end
            
            local index = #notifications.notifs + 1
            notifications.notifs[index] = items[ "notification" ]

            notifications:fade(items[ "notification" ], false)
            
            local offset = notifications:refresh_notifs()

            items[ "notification" ].Position = dim_offset(20, offset)

            library:tween(items[ "notification" ], {AnchorPoint = vec2(0, 0)}, Enum.EasingStyle.Quad, 1)
            library:tween(items[ "bar" ], {Size = dim2(1, -8, 0, 5)}, Enum.EasingStyle.Quad, cfg.lifetime)

            task.spawn(function()
                task.wait(cfg.lifetime)
                
                notifications.notifs[index] = nil
                
                notifications:fade(items[ "notification" ], true)
                
                library:tween(items[ "notification" ], {AnchorPoint = vec2(1, 0)}, Enum.EasingStyle.Quad, 1)

                task.wait(1)
        
                items[ "notification" ]:Destroy() 
            end)
        end
    --
--

-- ============================================================
-- Object ESP (wired into the Milenium UI)
-- ============================================================
local function run_object_esp(lib)
    local Players = game:GetService("Players")
    local UIS = game:GetService("UserInputService")
    local CoreGui = game:GetService("CoreGui")
    local RunService = game:GetService("RunService")

    local LocalPlayer = Players.LocalPlayer

    -- ===== Remove previous instance if re-executed =====
    local function getGuiParent()
        if typeof(gethui) == "function" then
            local ok, ui = pcall(gethui)
            if ok and ui then return ui end
        end
        local ok = pcall(function() return CoreGui.Name end)
        if ok then return CoreGui end
        return LocalPlayer:WaitForChild("PlayerGui")
    end

    local GUI_PARENT = getGuiParent()
    local GUI_NAME = "ObjectESP_GUI"

    if getgenv then
        local env = getgenv()
        if env.ObjectESP_Cleanup then pcall(env.ObjectESP_Cleanup) end
    end
    local old = GUI_PARENT:FindFirstChild(GUI_NAME)
    if old then old:Destroy() end

    -- ===== Targets =====
    -- folder = ancestor folder name, name = object name to highlight
    local TARGETS = {
        {
            label = "Exit Gate (VFX)",
            folder = "Exit_Gates",
            name = "VFX", -- the VFX model inside Exit_Gates/*/Interactable/*
            displayName = "Exit Gate",
            hasLabels = true,
            style = "both",
            color = Color3.fromRGB(0, 255, 120),
            opacity = 0.5,
            enabled = false,
        },
        {
            label = "Generators",
            folder = "Spawned_Generators",
            name = "Generator",
            displayName = "Generator",
            showProgress = true, -- label also shows the generator's repair progress (Progress / Needed attributes)
            hasLabels = true,
            style = "both", -- box overlay too: Roblox only draws ~31 Highlights at once, boxes keep every generator visible,
            color = Color3.fromRGB(255, 220, 0),
            opacity = 0.5,
            enabled = false,
        },
        {
            label = "MistEscape",
            folder = "Debris",
            name = "MistEscape",
            displayName = "MistEscape",
            hasLabels = true,
            style = "both", -- highlight + box overlay (box works even on invisible parts)
            color = Color3.fromRGB(80, 170, 255),
            opacity = 0.5,
            enabled = false,
        },
        {
            -- every "VaultIndicator" inside a folder named "Map" (Workspace.Map_Holder.Game_Map.Map)
            label = "Vaults",
            folder = "Map",
            folders = { "Map", "Vault Indicator", "Vaultsies", "barriers" }, -- variant 1: inside "Map" (highlights parent Model); variant 2: inside the "Vault Indicator" folder (highlights the VaultIndicator mesh itself); variant 3: inside the "Vaultsies" folder; variant 4: inside the "barriers" folder
            name = "VaultIndicator",
            useParentModel = true, -- highlight the whole Model that contains the VaultIndicator
            selfParents = { "Game_Map" }, -- VaultIndicators sitting directly inside these (Model) parents highlight themselves, NOT the parent (it would be the whole map)
            partOnly = true,       -- box overlay only on the VaultIndicator itself
            displayName = "Vault",
            -- extra scan: highlights the mesh named "Meshes/clothsim3" that sits inside a Model named "Model" within the "Map" folder
            modelScans = {
                { folder = "Map", modelName = "Model", meshName = "Meshes/clothsim3" },
                -- same mesh, but when it sits inside a MeshPart named "MeshPart" (every clothsim3 inside it gets highlighted)
                { folder = "Map", modelName = "MeshPart", containerClass = "BasePart", meshName = "Meshes/clothsim3" },
                -- the meshes sit directly inside the "Map" folder (Map_Holder.Game_Map.Map), no container
                { folder = "Map", meshName = "Meshes/clothsim3" },
                -- other maps name their vaults "Towel" (also directly inside the "Map" folder)
                { folder = "Map", meshName = "Towel" },
                -- VaultIndicator mesh itself (not its Model) inside the "Vaults" folder under Game_Map
                { folder = "Vaults", meshName = "VaultIndicator" },
                -- VaultIndicator mesh itself inside the "The vaults yass" folder under Game_Map
                { folder = "The vaults yass", meshName = "VaultIndicator" },
                -- VaultIndicator mesh itself inside a Model that sits directly under Game_Map
                { folder = "Game_Map", modelName = "Model", containerParent = "Game_Map", meshName = "VaultIndicator" },
            },
            hasLabels = true,
            style = "both", -- model highlight + box on the indicator
            color = Color3.fromRGB(190, 110, 255),
            opacity = 0.5,
            enabled = false,
        },
        {
            -- players whose Team is "Killer"
            label = "Killers",
            kind = "team",
            teamName = "Killer",
            hasLabels = true,
            style = "highlight",
            color = Color3.fromRGB(255, 0, 0),
            opacity = 0.5,
            enabled = false,
        },
        {
            -- players whose Team is "Survivor"
            label = "Survivors",
            kind = "team",
            teamName = "Survivor",
            hasLabels = true,
            style = "highlight",
            color = Color3.fromRGB(255, 255, 255),
            opacity = 0.5,
            enabled = false,
        },
    }

    local connections = {}
    local function connect(signal, fn)
        local c = signal:Connect(fn)
        table.insert(connections, c)
        return c
    end

    -- ===== GUI root =====
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = GUI_NAME
    screenGui.ResetOnSpawn = false
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screenGui.Parent = GUI_PARENT

    local highlightFolder = Instance.new("Folder")
    highlightFolder.Name = "Highlights"
    highlightFolder.Parent = screenGui

    -- ===== Highlight management =====
    local function applyStyle(target, v)
        if v:IsA("Highlight") then
            v.Enabled = target.enabled
            v.FillColor = target.color
            v.OutlineColor = target.color
            v.FillTransparency = 1 - target.opacity
            v.OutlineTransparency = (1 - target.opacity) * 0.5
        elseif v:IsA("BillboardGui") then
            v.Enabled = target.enabled and target.showLabels
            local lbl = v:FindFirstChildOfClass("TextLabel")
            if lbl then
                lbl.TextColor3 = target.color
                lbl.TextTransparency = 1 - target.labelOpacity
                lbl.TextStrokeTransparency = 1 - target.labelOpacity * 0.7
            end
        else -- BoxHandleAdornment
            v.Visible = target.enabled
            v.Color3 = target.color
            v.Transparency = math.clamp(1 - target.opacity, 0, 1)
        end
    end

    local function refreshTarget(target)
        for _, list in pairs(target.entries) do
            for _, v in ipairs(list) do
                applyStyle(target, v)
            end
        end
    end

    local function hasAncestorNamed(obj, folderName)
        local p = obj.Parent
        while p and p ~= workspace and p ~= game do
            if p.Name == folderName then return true end
            p = p.Parent
        end
        return false
    end

    for _, t in ipairs(TARGETS) do
        t.entries = {}
        t.labels = {}
        if t.showLabels == nil then t.showLabels = true end
        t.labelOpacity = 1
    end

    -- Every name that can possibly match a target. Anything else is rejected with one table lookup,
    -- so scans / DescendantAdded never run the (expensive) ancestor-walking match logic on unrelated objects.
    local relevantNames, prefilter = {}, true
    for _, t in ipairs(TARGETS) do
        if t.kind ~= "team" then
            if t.parentName then prefilter = false end -- parentName targets match on the parent, not the object name
            if t.name then relevantNames[t.name] = true end
            if t.modelScans then
                for _, sc in ipairs(t.modelScans) do relevantNames[sc.meshName] = true end
            end
        end
    end

    -- true if obj is the mesh named scan.meshName that sits inside a Model named scan.modelName (inside scan.folder)
    local function scanMatch(t, obj)
        if not t.modelScans or not obj:IsA("BasePart") then return false end
        for _, sc in ipairs(t.modelScans) do
            if obj.Name == sc.meshName and not sc.modelName then
                -- no container required: the mesh just has to be somewhere inside sc.folder (e.g. a direct child of "Map")
                if not sc.folder or hasAncestorNamed(obj, sc.folder) then return true end
            elseif obj.Name == sc.meshName then
                local m = obj.Parent
                while m and m ~= workspace and not (m:IsA(sc.containerClass or "Model") and m.Name == sc.modelName) do
                    m = m.Parent
                end
                if m and m ~= workspace and (not sc.folder or hasAncestorNamed(m, sc.folder))
                    and (not sc.containerParent or (m.Parent and m.Parent.Name == sc.containerParent)) then
                    return true
                end
            end
        end
        return false
    end

    -- true if obj is a VaultIndicator sitting directly inside one of t.selfParents (e.g. Workspace.Map_Holder.Game_Map)
    local function selfParentMatch(t, obj)
        if not t.selfParents or obj.Name ~= t.name or not obj.Parent then return false end
        for _, n in ipairs(t.selfParents) do
            if obj.Parent.Name == n then return true end
        end
        return false
    end

    local function matches(t, obj)
        if t.kind == "team" then return false end -- player targets are handled separately
        if scanMatch(t, obj) then return true end
        if selfParentMatch(t, obj) then return true end
        if t.parentName then
            -- object sits directly inside a folder named parentName (optionally inside t.folder)
            if t.requireClass and not obj:IsA(t.requireClass) then return false end
            return obj.Parent ~= nil
                and obj.Parent.Name == t.parentName
                and (not t.folder or hasAncestorNamed(obj.Parent, t.folder))
        end
        if t.folders then
            if obj.Name ~= t.name then return false end
            for _, f in ipairs(t.folders) do
                if hasAncestorNamed(obj, f) then return true end
            end
            return false
        end
        return obj.Name == t.name and hasAncestorNamed(obj, t.folder)
    end

    local function makeHighlight(obj)
        local hl = Instance.new("Highlight")
        hl.Name = "ESP_Highlight"
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Adornee = obj
        hl.Parent = highlightFolder
        return hl
    end

    local function makeBox(part)
        local box = Instance.new("BoxHandleAdornment")
        box.Name = "ESP_Box"
        box.Adornee = part
        box.Size = part.Size
        box.AlwaysOnTop = true
        box.ZIndex = 10
        box.Parent = highlightFolder
        local sizeConn = part:GetPropertyChangedSignal("Size"):Connect(function()
            box.Size = part.Size
        end)
        box.Destroying:Connect(function() sizeConn:Disconnect() end)
        return box
    end

    local function firstPart(obj)
        if obj:IsA("BasePart") then return obj end
        for _, p in ipairs(obj:GetDescendants()) do
            if p:IsA("BasePart") then return p end
        end
        return nil
    end

    local function makeLabel(part, t, obj, customText)
        local gui = Instance.new("BillboardGui")
        gui.Name = "ESP_Label"
        gui.Adornee = part
        gui.AlwaysOnTop = true
        gui.Size = UDim2.new(0, 170, 0, t.showProgress and 58 or 40)
        gui.StudsOffset = Vector3.new(0, 3, 0)
        gui.Parent = highlightFolder

        local lbl = Instance.new("TextLabel")
        lbl.BackgroundTransparency = 1
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 14
        lbl.TextStrokeTransparency = 0.3
        lbl.TextColor3 = t.color
        lbl.Text = customText or t.displayName or obj.Name
        lbl.Parent = gui

        table.insert(t.labels, { gui = gui, label = lbl, part = part, text = customText or t.displayName or obj.Name, progressObj = t.showProgress and obj or nil })
        return gui
    end

    -- which instance actually gets the highlight (for Vaults: the Model that holds the VaultIndicator)
    local function mainOf(t, obj)
        if scanMatch(t, obj) then return obj end -- highlight the mesh itself, not its Model
        if selfParentMatch(t, obj) then return obj end -- direct child of Game_Map: highlight the indicator itself
        if t.useParentModel and obj.Parent and obj.Parent:IsA("Model") then
            return obj.Parent
        end
        return obj
    end

    local function tryAdd(obj)
        if prefilter and not relevantNames[obj.Name] then return end
        if not obj.Parent then return end
        if not (obj:IsA("Model") or obj:IsA("BasePart")) then return end
        for _, t in ipairs(TARGETS) do
            local main = matches(t, obj) and mainOf(t, obj)
            if main and not t.entries[main] then
                local list = {}
                if t.style == "box" or t.style == "both" then
                    local parts = {}
                    if obj:IsA("BasePart") then table.insert(parts, obj) end
                    if not t.partOnly then
                        for _, p in ipairs(obj:GetDescendants()) do
                            if p:IsA("BasePart") then table.insert(parts, p) end
                        end
                    end
                    for i = 1, math.min(#parts, 12) do
                        table.insert(list, makeBox(parts[i]))
                    end
                end
                if t.style ~= "box" then
                    table.insert(list, makeHighlight(main))
                end
                if t.hasLabels then
                    local lp = (t.partOnly and obj:IsA("BasePart")) and obj or firstPart(main)
                    if lp then table.insert(list, makeLabel(lp, t, main)) end
                end
                t.entries[main] = list
                for _, v in ipairs(list) do applyStyle(t, v) end
            end
        end
    end

    local function destroyEntry(t, key)
        local list = t.entries[key]
        if list then
            for _, v in ipairs(list) do v:Destroy() end
            t.entries[key] = nil
        end
    end

    -- runs for every Workspace removal, so it must not allocate
    local function tryRemove(obj)
        for i = 1, #TARGETS do
            local t = TARGETS[i]
            destroyEntry(t, obj)
            if t.useParentModel and obj.Name == t.name then
                local par = obj.Parent
                if par then destroyEntry(t, par) end
            end
        end
    end

    -- ===== Player (team) ESP =====
    local function clearPlayer(plr)
        for _, t in ipairs(TARGETS) do
            local list = t.entries[plr]
            if list then
                for _, v in ipairs(list) do v:Destroy() end
                t.entries[plr] = nil
            end
        end
    end

    local function refreshPlayer(plr)
        clearPlayer(plr)
        if plr == LocalPlayer then return end
        local char = plr.Character
        local team = plr.Team and plr.Team.Name
        if not (char and team) then return end

        for _, t in ipairs(TARGETS) do
            if t.kind == "team" and team:lower() == t.teamName:lower() then
                local list = { makeHighlight(char) }
                local head = char:FindFirstChild("Head") or firstPart(char)
                if head then
                    table.insert(list, makeLabel(head, t, char, plr.DisplayName .. " [" .. team .. "]"))
                end
                t.entries[plr] = list
                for _, v in ipairs(list) do applyStyle(t, v) end
            end
        end
    end

    local function hookPlayer(plr)
        connect(plr:GetPropertyChangedSignal("Team"), function() refreshPlayer(plr) end)
        connect(plr.CharacterAdded, function(char)
            task.spawn(function()
                char:WaitForChild("Head", 5)
                refreshPlayer(plr)
            end)
        end)
        connect(plr.CharacterRemoving, function() clearPlayer(plr) end)
        refreshPlayer(plr)
    end

    for _, p in ipairs(Players:GetPlayers()) do hookPlayer(p) end
    connect(Players.PlayerAdded, hookPlayer)
    connect(Players.PlayerRemoving, clearPlayer)

    -- distance updater for name labels: only touches targets whose labels are visible, only rewrites a label's
    -- text when the rounded distance changed, and sweeps dead labels about once a second
    local lastUpdate, lastClean = 0, 0
    connect(RunService.Heartbeat, function()
        local now = os.clock()
        if now - lastUpdate < 0.1 then return end
        lastUpdate = now

        local doClean = now - lastClean > 1
        if doClean then lastClean = now end

        local anyActive = false
        for i = 1, #TARGETS do
            local t = TARGETS[i]
            if t.enabled and t.showLabels then
                anyActive = true
                break
            end
        end
        if not anyActive and not doClean then return end

        local origin
        if anyActive then
            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local cam = workspace.CurrentCamera
            origin = (root and root.Position) or (cam and cam.CFrame.Position)
        end

        for i = 1, #TARGETS do
            local t = TARGETS[i]
            local active = origin ~= nil and t.enabled and t.showLabels
            if active or doClean then
                local labels = t.labels
                for j = #labels, 1, -1 do
                    local e = labels[j]
                    if not e.gui.Parent or not e.part.Parent then
                        table.remove(labels, j)
                    elseif active then
                        local dist = math.floor((e.part.Position - origin).Magnitude + 0.5)
                        local pct
                        local pobj = e.progressObj
                        if pobj then
                            local prog = pobj:GetAttribute("Progress")
                            if type(prog) == "number" then
                                local needed = pobj:GetAttribute("Needed")
                                if type(needed) ~= "number" or needed <= 0 then needed = 100 end
                                pct = math.clamp(math.floor(prog / needed * 100), 0, 100)
                            end
                        end
                        if dist ~= e.dist or pct ~= e.pct then
                            e.dist, e.pct = dist, pct
                            local txt = string.format("%s\n[%d studs]", e.text, dist)
                            if pct then txt = txt .. string.format("\nProgress: %d%%", pct) end
                            e.label.Text = txt
                        end
                    end
                end
            end
        end
    end)

    -- scans a whole tree for target candidates, yielding every few thousand instances so it never causes a frame spike
    local function scanRoot(root)
        local list = root:GetDescendants()
        for i = 1, #list do
            local d = list[i]
            if not prefilter or relevantNames[d.Name] then tryAdd(d) end
            if i % 3000 == 0 then
                task.wait()
                if not screenGui.Parent then return end
            end
        end
    end

    -- new Workspace descendants are queued and handled a few thousand per frame (instead of one deferred thread each)
    local addQueue, qHead, qTail = {}, 1, 0
    connect(workspace.DescendantAdded, function(d)
        qTail += 1
        addQueue[qTail] = d
    end)
    connect(RunService.Heartbeat, function()
        if qHead > qTail then return end
        local n = 0
        while qHead <= qTail and n < 3000 do
            local d = addQueue[qHead]
            addQueue[qHead] = nil
            qHead += 1
            n += 1
            if not prefilter or relevantNames[d.Name] then pcall(tryAdd, d) end
        end
        if qHead > qTail then qHead, qTail = 1, 0 end
    end)

    task.spawn(scanRoot, workspace) -- initial scan (chunked)

    -- periodic safety-net rescan (map can stream in or be rebuilt). Game_Map is scanned once (it contains the Map, Vaults,
    -- "The vaults yass", etc. folders); the few folders that can live elsewhere are cached instead of being searched for
    -- through the entire Workspace every time. tryAdd still decides what actually matches.
    local EXTRA_FOLDERS = { "Spawned_Generators", "Vault Indicator", "barriers", "Vaultsies" }
    local folderCache, missUntil = {}, {}
    local function findFolder(name)
        local f = folderCache[name]
        if f and f:IsDescendantOf(workspace) then return f end
        folderCache[name] = nil
        if (missUntil[name] or 0) > os.clock() then return nil end
        f = workspace:FindFirstChild(name, true)
        if f then folderCache[name] = f else missUntil[name] = os.clock() + 9 end
        return f
    end

    task.spawn(function()
        while screenGui.Parent do
            task.wait(3)
            local holder = workspace:FindFirstChild("Map_Holder")
            local gameMap = holder and holder:FindFirstChild("Game_Map")
            if gameMap then scanRoot(gameMap) end
            for _, name in ipairs(EXTRA_FOLDERS) do
                local f = findFolder(name)
                if f and not (gameMap and f:IsDescendantOf(gameMap)) then scanRoot(f) end
            end
        end
    end)
    connect(workspace.DescendantRemoving, tryRemove)


    -- ===== Milenium UI =====
    local int_fmt = function(v) return tostring(math.floor(v + 0.5)) end

    local window = lib:window({
        name = "Mist",
        suffix = "Hub",
        gameInfo = "MistHub",
    })

    local objectsPage, mapPage, playersPage = window:tab({
        name = "ESP",
        tabs = {"Objects", "Map", "Players"},
    })

    local function buildSection(page, column, side, t)
        local section = column:section({
            name = t.label,
            side = side,
            size = 1,
            default = true,
            icon = "rbxassetid://139628202576511",
        })

        local toggle = section:toggle({
            name = "Enabled",
            type = "toggle",
            flag = "esp_" .. t.label .. "_enabled",
            default = t.enabled,
            callback = function(state)
                t.enabled = state
                refreshTarget(t)
            end,
        })

        toggle:colorpicker({
            name = t.label .. " Color",
            flag = "esp_" .. t.label .. "_color",
            color = t.color,
            callback = function(c)
                t.color = c
                refreshTarget(t)
            end,
        })

        section:slider({
            name = "Opacity",
            flag = "esp_" .. t.label .. "_opacity",
            suffix = "%",
            min = 0,
            max = 100,
            default = math.floor(t.opacity * 100 + 0.5),
            interval = 1,
            callback = function(v)
                t.opacity = v / 100
                refreshTarget(t)
            end,
        })

        if t.hasLabels then
            section:toggle({
                name = "Name + Distance",
                type = "toggle",
                flag = "esp_" .. t.label .. "_labels",
                default = t.showLabels,
                callback = function(state)
                    t.showLabels = state
                    refreshTarget(t)
                end,
            })

            section:slider({
                name = "Label Opacity",
                flag = "esp_" .. t.label .. "_labelopacity",
                suffix = "%",
                min = 0,
                max = 100,
                default = math.floor(t.labelOpacity * 100 + 0.5),
                interval = 1,
                callback = function(v)
                    t.labelOpacity = v / 100
                    refreshTarget(t)
                end,
            })
        end
    end

    -- Objects page: Exit Gate + Generators
    do
        local left = objectsPage:column({})
        local right = objectsPage:column({})
        for _, t in ipairs(TARGETS) do
            if t.label == "Exit Gate (VFX)" then buildSection(objectsPage, left, "left", t)
            elseif t.label == "Generators" then buildSection(objectsPage, right, "right", t) end
        end
    end

    -- Map page: MistEscape + Vaults
    do
        local left = mapPage:column({})
        local right = mapPage:column({})
        for _, t in ipairs(TARGETS) do
            if t.label == "MistEscape" then buildSection(mapPage, left, "left", t)
            elseif t.label == "Vaults" then buildSection(mapPage, right, "right", t) end
        end
    end

    -- Players page: one column per team
    do
        local left = playersPage:column({})
        local right = playersPage:column({})
        local n = 0
        for _, t in ipairs(TARGETS) do
            if t.kind == "team" then
                n += 1
                local odd = (n % 2 == 1)
                buildSection(playersPage, odd and left or right, odd and "left" or "right", t)
            end
        end
    end

    -- ===== Player tab: Infinite Stamina =====
    -- Refills any stamina value/attribute it can find, and keeps your sprint WalkSpeed while Shift is held and
    -- you're moving, even after the game's stamina runs out. Animations are not touched.
    do
        local playerPage = window:tab({ name = "Player", tabs = { "Main" } })
        local pcol = playerPage:column({})
        local psec = pcol:section({
            name = "Movement",
            side = "left",
            size = 1,
            default = true,
            icon = "rbxassetid://139628202576511",
        })

        local infStamina = false
        local baseSpeed, sprintSpeed = nil, nil -- normal / sprint WalkSpeed (declared up here so the toggle callback can reset it)
        local staminaValues = {}   -- NumberValue / IntValue objects with "stamina" in the name
        local staminaHolders = {}  -- instances that may carry a "stamina" attribute
        local peaks = setmetatable({}, { __mode = "k" }) -- highest value seen per value object / attribute

        -- memoised name check: 0 = not stamina, 1 = stamina, 2 = stamina "max" (never refilled)
        local nameKind = {}
        local function kindOf(n)
            local k = nameKind[n]
            if k == nil then
                local l = string.lower(n)
                if string.find(l, "stamina", 1, true) then
                    k = string.find(l, "max", 1, true) and 2 or 1
                else
                    k = 0
                end
                nameKind[n] = k
            end
            return k
        end
        local function isStamina(n) return kindOf(n) > 0 end

        -- Instant revert: the moment the game lowers a stamina value/attribute, put it straight back (so the HUD
        -- percentage never gets a chance to show the drop). Also keeps the peak up to date.
        local hookConns = {}
        local function hookStamina()
            for _, c in ipairs(hookConns) do c:Disconnect() end
            hookConns = {}

            for _, v in ipairs(staminaValues) do
                table.insert(hookConns, v.Changed:Connect(function()
                    local cur, peak = v.Value, peaks[v]
                    if not peak or cur > peak then
                        peaks[v] = cur
                    elseif infStamina and cur < peak then
                        v.Value = peak
                    end
                end))
            end

            for _, h in ipairs(staminaHolders) do
                for name, val in pairs(h:GetAttributes()) do
                    if type(val) == "number" and kindOf(name) == 1 then
                        table.insert(hookConns, h:GetAttributeChangedSignal(name):Connect(function()
                            local cur = h:GetAttribute(name)
                            if type(cur) ~= "number" then return end
                            local hp = peaks[h]
                            if not hp then hp = {}; peaks[h] = hp end
                            local peak = hp[name]
                            if not peak or cur > peak then
                                hp[name] = cur
                            elseif infStamina and cur < peak then
                                h:SetAttribute(name, peak)
                            end
                        end))
                    end
                end
            end
        end

        local function rescanStamina()
            local vals, holders = {}, {}
            local char = LocalPlayer.Character

            local function considerValue(d)
                if (d:IsA("NumberValue") or d:IsA("IntValue")) and isStamina(d.Name) then
                    table.insert(vals, d)
                end
            end
            local function considerHolder(d)
                if next(d:GetAttributes()) ~= nil then table.insert(holders, d) end
            end

            -- the player: skip the whole PlayerGui subtree (UI) instead of testing every descendant against it
            table.insert(holders, LocalPlayer)
            for _, c in ipairs(LocalPlayer:GetChildren()) do
                considerValue(c)
                considerHolder(c)
                if not c:IsA("PlayerGui") then
                    for _, d in ipairs(c:GetDescendants()) do considerValue(d) end
                end
            end

            if char then
                table.insert(holders, char)
                for _, c in ipairs(char:GetChildren()) do considerHolder(c) end
                for _, d in ipairs(char:GetDescendants()) do
                    considerValue(d)
                    if d:IsA("Humanoid") then considerHolder(d) end
                end
            end
            staminaValues, staminaHolders = vals, holders
            hookStamina()
        end

        local function tick()
            -- value objects
            for _, v in ipairs(staminaValues) do
                if v.Parent then
                    local peak = math.max(peaks[v] or 0, v.Value)
                    peaks[v] = peak
                    if infStamina and v.Value < peak then v.Value = peak end
                end
            end
            -- attributes
            for _, h in ipairs(staminaHolders) do
                if h.Parent then
                    for name, val in pairs(h:GetAttributes()) do
                        if type(val) == "number" and kindOf(name) == 1 then
                            peaks[h] = peaks[h] or {}
                            local peak = math.max(peaks[h][name] or 0, val)
                            -- prefer an explicit max attribute (e.g. "MaxStamina") when the game provides one
                            local maxAttr = h:GetAttribute("Max" .. name) or h:GetAttribute("MaxStamina") or h:GetAttribute(name .. "Max")
                            if type(maxAttr) == "number" then peak = math.max(peak, maxAttr) end
                            peaks[h][name] = peak
                            if infStamina and val < peak then h:SetAttribute(name, peak) end
                        end
                    end
                end
            end
        end

        psec:toggle({
            name = "Infinite Stamina",
            type = "toggle",
            flag = "player_infinite_stamina",
            default = false,
            callback = function(state)
                infStamina = state
                if state then
                    sprintSpeed = nil -- relearn the sprint speed from your next sprint
                    rescanStamina()
                    -- (no warning needed if no stamina value exists: the sprint lock below handles that case)
                end
            end,
        })

        -- keep the stamina list fresh (respawns, late-loading values) and keep refilling
        task.spawn(function()
            while screenGui.Parent do
                task.wait(infStamina and 5 or 3)
                if infStamina or #staminaValues == 0 then pcall(rescanStamina) end
            end
        end)
        -- refilling runs 20x/sec while on; while the toggle is off it only keeps learning the peak values, so 4x/sec is plenty
        local lastTick = 0
        connect(RunService.Heartbeat, function()
            local now = os.clock()
            if not infStamina and now - lastTick < 0.25 then return end
            lastTick = now
            pcall(tick)
        end)
        connect(LocalPlayer.CharacterAdded, function() task.wait(1) pcall(rescanStamina) end)
        pcall(rescanStamina)

        -- ===== Keep sprint speed after stamina runs out =====
        -- No stamina value is exposed in this game, so instead of refilling it we override what running out does:
        -- while Shift is held and you're moving, WalkSpeed is kept at the sprint speed seen while you still had stamina.
        -- (Animations are left alone, the game / Animate script handles those.)
        local UIS = game:GetService("UserInputService")

        -- Mobile: holding the on-screen sprint button (PlayerGui.HUD.Abilities.Sprint.Button) counts as holding Shift
        local mobileSprintHeld = false
        local sprintInput = nil        -- the touch/click currently holding the button
        local sprintBtn, sprintBtnConn1, sprintBtnConn2

        local function releaseMobileSprint()
            mobileSprintHeld, sprintInput = false, nil
        end

        local function findSprintButton()
            local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
            local hud = pg and pg:FindFirstChild("HUD")
            local abilities = hud and hud:FindFirstChild("Abilities")
            local sprint = abilities and abilities:FindFirstChild("Sprint")
            local btn = sprint and sprint:FindFirstChild("Button")
            if btn and btn:IsA("GuiObject") then return btn end
        end

        local function hookSprintButton(btn)
            if sprintBtnConn1 then sprintBtnConn1:Disconnect() end
            if sprintBtnConn2 then sprintBtnConn2:Disconnect() end
            sprintBtn = btn
            releaseMobileSprint()
            sprintBtnConn1 = btn.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                    mobileSprintHeld, sprintInput = true, input
                end
            end)
            -- released anywhere (even if the finger slid off the button)
            sprintBtnConn2 = UIS.InputEnded:Connect(function(input)
                if input == sprintInput then releaseMobileSprint() end
            end)
            table.insert(connections, sprintBtnConn1)
            table.insert(connections, sprintBtnConn2)
        end

        task.spawn(function()
            while screenGui.Parent do
                task.wait(1)
                if UIS.TouchEnabled then
                    local btn = findSprintButton()
                    if btn and btn ~= sprintBtn then pcall(hookSprintButton, btn) end
                    if sprintBtn and not sprintBtn:IsDescendantOf(game) then sprintBtn = nil; releaseMobileSprint() end
                end
            end
        end)

        local function sprintHeld()
            return mobileSprintHeld or UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.RightShift)
        end

        local forcedSprint = false -- true while we're overriding WalkSpeed
        local forcedAt = 0         -- os.clock() when the current override started
        local customSpeedOn, customSpeed, appliedSpeed = false, 16, nil -- WalkSpeed slider (appliedSpeed = the value we last wrote)

        local cachedHum
        local function getHum()
            local char = LocalPlayer.Character
            if not char then return nil end
            local hum = cachedHum
            if not hum or hum.Parent ~= char then
                hum = char:FindFirstChildOfClass("Humanoid")
                cachedHum = hum
            end
            return hum
        end

        local function keepSprint()
            local hum = getHum()
            if not hum or hum.Health <= 0 then return end

            local ws = hum.WalkSpeed
            local ours = appliedSpeed ~= nil and ws == appliedSpeed -- WalkSpeed currently holds the slider value we wrote, not the game's

            if not sprintHeld() then
                -- Shift released: put the normal walk speed back if we had overridden it
                if forcedSprint then
                    forcedSprint = false
                    if baseSpeed then
                        hum.WalkSpeed = baseSpeed
                        ws, ours = baseSpeed, false
                    end
                end
                if not ours then baseSpeed = ws end -- normal walk speed (never learn our own slider value)
                if customSpeedOn then
                    if hum.WalkSpeed ~= customSpeed then hum.WalkSpeed = customSpeed end
                    appliedSpeed = customSpeed
                end
                return
            end

            -- learn the sprint speed while the game still lets you sprint
            if baseSpeed and not ours and ws > baseSpeed + 0.5 then
                sprintSpeed = math.max(sprintSpeed or 0, ws)
            end

            if infStamina and sprintSpeed and hum.MoveDirection.Magnitude >= 0.1 and hum.WalkSpeed < sprintSpeed then
                if not forcedSprint then forcedAt = os.clock() end
                hum.WalkSpeed = sprintSpeed
                forcedSprint = true
            end

            -- WalkSpeed slider: never slower than the slider while sprinting either (a faster game sprint is left alone)
            if customSpeedOn then
                if hum.WalkSpeed < customSpeed then hum.WalkSpeed = customSpeed end
                appliedSpeed = customSpeed
            end
        end

        -- ===== Skip the out-of-stamina animation =====
        -- While Infinite Stamina is on, the game's "tired" animation is stopped the moment it starts.
        -- It is recognised by (1) its known ID, (2) common names,
        -- or (3) learned: a never-before-seen animation that starts right when the game takes your sprint away.
        -- Turn on "Log Animations" to print every animation that starts to the console (F9) and find the exact one.
        lib.animSettings = lib.animSettings or { log = false, block = "" }
        local animSettings = lib.animSettings

        local TIRED_WORDS = { "tired", "exhaust", "stamina", "pant", "fatigue", "gasp", "winded", "outofbreath", "catchbreath" }
        local TIRED_IDS = { "92659901025951" } -- ReplicatedStorage.Animations.No_Stamina
        local tiredIds, seenIds = {}, {}
        local verdict = setmetatable({}, { __mode = "k" }) -- track -> false once it has been checked and is fine
        local hooked = {} -- Animator -> connection

        local function trackKey(track)
            local a = track.Animation
            return a and a.AnimationId or track.Name
        end

        local function squash(str) return (string.lower(str):gsub("[%s_%-%.]", "")) end

        local function nameLooksTired(track)
            local key = tostring(trackKey(track))
            for _, id in ipairs(TIRED_IDS) do
                if string.find(key, id, 1, true) then return true end
            end
            local n = squash(track.Name .. (track.Animation and track.Animation.Name or ""))
            for _, w in ipairs(TIRED_WORDS) do
                if string.find(n, w, 1, true) then return true end
            end
            return false
        end

        -- matches the user's comma separated list against the track's name / animation name / animation id
        local function inBlockList(track, key)
            local list = animSettings.block
            if type(list) ~= "string" or list == "" then return false end
            local hay = squash(track.Name .. "|" .. (track.Animation and track.Animation.Name or "") .. "|" .. tostring(key))
            for entry in string.gmatch(list, "[^,;\n]+") do
                local e = squash((string.gsub(entry, "rbxassetid://", "")))
                if e ~= "" and string.find(hay, e, 1, true) then return true end
            end
            return false
        end

        -- fresh = the track just started (only then is the "learn it" rule allowed to apply)
        local function killIfTired(track, fresh)
            if not fresh and verdict[track] == false then return end -- already checked, nothing to do
            local key = trackKey(track)

            if fresh and animSettings.log then
                local hum = getHum()
                print(string.format("[MistHub anim] name=%s | id=%s | priority=%s | looped=%s | shift=%s | moving=%s | forced=%s",
                    tostring(track.Name), tostring(key), tostring(track.Priority), tostring(track.Looped),
                    tostring(sprintHeld()), tostring(hum ~= nil and hum.MoveDirection.Magnitude >= 0.1), tostring(forcedSprint)))
            end

            if infStamina then
                local tired = tiredIds[key] or inBlockList(track, key) or nameLooksTired(track)
                if not tired and fresh and forcedSprint and not seenIds[key] and os.clock() - forcedAt < 0.6 then
                    tired = true
                end
                if tired then
                    if not tiredIds[key] then
                        tiredIds[key] = true
                        verdict = setmetatable({}, { __mode = "k" })
                        print("[MistHub] Blocked out-of-stamina animation: " .. tostring(track.Name) .. " (" .. tostring(key) .. ")")
                    end
                    track:Stop(0)
                    return
                end
            end
            if fresh and not forcedSprint then seenIds[key] = true end
            if not fresh then verdict[track] = false end
        end

        -- hook the character's Animators. A full scan only happens when the character spawns; the rest of
        -- the time we just check the Humanoid's own Animator, so nothing heavy runs every frame.
        local function hookAnimator(d)
            if hooked[d] then return end
            local c = d.AnimationPlayed:Connect(function(track) pcall(killIfTired, track, true) end)
            hooked[d] = c
            table.insert(connections, c)
            for _, t in ipairs(d:GetPlayingAnimationTracks()) do seenIds[trackKey(t)] = true end
        end

        local function hookAll()
            local char = LocalPlayer.Character
            if not char then return end
            for _, d in ipairs(char:GetDescendants()) do
                if d:IsA("Animator") then hookAnimator(d) end
            end
        end

        local function hookQuick()
            local hum = getHum()
            local animator = hum and hum:FindFirstChildOfClass("Animator")
            if animator then hookAnimator(animator) end
            for a, c in pairs(hooked) do
                if not a:IsDescendantOf(game) then c:Disconnect(); hooked[a] = nil end
            end
        end

        local function sweepTracks()
            for a in pairs(hooked) do
                for _, t in ipairs(a:GetPlayingAnimationTracks()) do killIfTired(t, false) end
            end
        end

        local lastHook = 0
        connect(RunService.RenderStepped, function()
            if not infStamina then return end -- nothing to do while the toggle is off
            local now = os.clock()
            if now - lastHook > 1 then
                lastHook = now
                pcall(hookQuick)
            end
            pcall(sweepTracks)
        end)
        connect(LocalPlayer.CharacterAdded, function()
            task.wait(2)
            pcall(hookAll)
        end)
        pcall(hookAll)

        -- ===== Stamina bar: keep it full while Infinite Stamina is on =====
        -- The game drains/refills its own hidden stamina and animates the HUD bar (HUD > Stamina > Stamina), which
        -- makes the bar jump around. We learn the bar's full size and hold it there while the toggle is on.
        local barObj, barConn, peakSize
        local lastBarCheck, lastLearn = 0, 0

        local function findBar()
            local pg = LocalPlayer:FindFirstChild("PlayerGui")
            local hud = pg and pg:FindFirstChild("HUD")
            local holder = hud and hud:FindFirstChild("Stamina")
            local bar = holder and holder:FindFirstChild("Stamina")
            if bar and bar:IsA("GuiObject") then return bar end
        end

        local function learnBar()
            local sz = barObj.Size
            if not peakSize then
                peakSize = { sz.X.Scale, sz.X.Offset, sz.Y.Scale, sz.Y.Offset }
            else
                peakSize[1] = math.max(peakSize[1], sz.X.Scale)
                peakSize[2] = math.max(peakSize[2], sz.X.Offset)
                peakSize[3] = math.max(peakSize[3], sz.Y.Scale)
                peakSize[4] = math.max(peakSize[4], sz.Y.Offset)
            end
        end

        local function pinBar()
            if not (infStamina and barObj and peakSize) then return end
            local want = UDim2.new(peakSize[1], peakSize[2], peakSize[3], peakSize[4])
            if barObj.Size ~= want then barObj.Size = want end
        end

        connect(RunService.RenderStepped, function()
            local now = os.clock()
            if not barObj or not barObj.Parent then
                if now - lastBarCheck < 1 then return end
                lastBarCheck = now
                local b = findBar()
                if not b then return end
                barObj, peakSize = b, nil
                if barConn then barConn:Disconnect() end
                barConn = b:GetPropertyChangedSignal("Size"):Connect(function() pcall(pinBar) end) -- re-pin the instant the game moves it
                table.insert(connections, barConn)
            end
            if infStamina then
                pcall(learnBar)
                pcall(pinBar)
            elseif now - lastLearn > 0.25 then
                lastLearn = now
                pcall(learnBar) -- keep learning the full size while the toggle is off
            end
        end)

        connect(RunService.Stepped, function() pcall(keepSprint) end)
        connect(RunService.Heartbeat, function() pcall(keepSprint) end)
        connect(LocalPlayer.CharacterAdded, function()
            baseSpeed, sprintSpeed = nil, nil
            forcedSprint = false
            appliedSpeed = nil
        end)

        -- ===== WalkSpeed slider =====
        -- (the slider only takes effect while its toggle is on, so the game's own speed is untouched otherwise)
        psec:toggle({
            name = "Custom WalkSpeed",
            type = "toggle",
            flag = "player_walkspeed_enabled",
            default = false,
            callback = function(state)
                customSpeedOn = state
                if not state then
                    appliedSpeed = nil
                    local hum = getHum()
                    if hum and baseSpeed and not sprintHeld() then hum.WalkSpeed = baseSpeed end
                end
            end,
        })
        psec:slider({
            name = "WalkSpeed",
            flag = "player_walkspeed",
            suffix = "",
            min = 8,
            max = 200,
            default = 16,
            interval = 1,
            callback = function(v) customSpeed = v end,
        })

        -- ===== FOV slider =====
        local fovOn, fovValue, origFov = false, 70, nil
        pcall(function() RunService:UnbindFromRenderStep("ObjectESP_FOV") end)
        RunService:BindToRenderStep("ObjectESP_FOV", Enum.RenderPriority.Last.Value, function()
            if not fovOn then return end
            local cam = workspace.CurrentCamera
            if cam and cam.FieldOfView ~= fovValue then cam.FieldOfView = fovValue end
        end)
        psec:toggle({
            name = "Custom FOV",
            type = "toggle",
            flag = "player_fov_enabled",
            default = false,
            callback = function(state)
                local cam = workspace.CurrentCamera
                if state and not fovOn then
                    origFov = cam and cam.FieldOfView or 70
                elseif not state and fovOn and cam and origFov then
                    cam.FieldOfView = origFov
                end
                fovOn = state
            end,
        })
        psec:slider({
            name = "FOV",
            flag = "player_fov",
            suffix = "°",
            min = 30,
            max = 120,
            default = 70,
            interval = 1,
            callback = function(v) fovValue = v end,
        })

        -- ===== Auto Skill Check (Player tab) =====
        -- PlayerGui.HUD.Skillcheck: the bar has an "Indicator" that slides along the line and a "Safe" zone with a
        -- "Perfect" frame inside it. Two modes (only one can be on at a time):
        --   Legit   : taps Spacebar as soon as the Indicator reaches the Perfect frame
        --   Perfect : taps Spacebar when the Indicator's centre crosses the middle of the Perfect frame
        local okVIM, VIM = pcall(function() return game:GetService("VirtualInputManager") end)
        if not okVIM then VIM = nil end

        local autoLegit, autoPerfect = false, false
        local LEAD = 0.04      -- seconds to press early, to make up for input latency (the "Press Lead" slider)
        local COOLDOWN = 0.6   -- seconds between presses on the same skill check
        local lastX, lastT, lastSide, lastPress = nil, 0, nil, 0

        local UIS = game:GetService("UserInputService")
        local GuiService = game:GetService("GuiService")
        local isMobile = UIS.TouchEnabled and not UIS.KeyboardEnabled

        -- PC: tap Spacebar
        local function tapSpace()
            task.spawn(function()
                local ok = VIM and pcall(function() VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game) end)
                if not ok and keypress then pcall(keypress, 0x20) end
                task.wait(0.03)
                local ok2 = VIM and pcall(function() VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game) end)
                if not ok2 and keyrelease then pcall(keyrelease, 0x20) end
            end)
        end

        -- Mobile: tap the skill check's "Btn" (the TAP HERE button).
        -- The mobile UI has its own "Skillcheck" frame holding Btn, which can be a different frame from the one
        -- holding the Indicator, so Btn is looked for in every visible HUD.Skillcheck.
        local function findBtn()
            local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
            local hud = pg and pg:FindFirstChild("HUD")
            if not hud then return nil end
            local fallback
            for _, sc in ipairs(hud:GetChildren()) do
                if sc.Name == "Skillcheck" then
                    local b = sc:FindFirstChild("Btn", true)
                    if b and b:IsA("GuiObject") then
                        if sc:IsA("GuiObject") and sc.Visible and b.Visible and b.AbsoluteSize.X > 0 then return b end
                        fallback = fallback or b
                    end
                end
            end
            return fallback
        end

        local usedPath = nil
        local function notePath(btn, path)
            if usedPath ~= path then
                usedPath = path
                print(("[MistHub] mobile tap on %s (%s) via: %s"):format(btn:GetFullName(), btn.ClassName, path))
            end
        end

        local function fakeInput(state, pos)
            return {
                UserInputType = Enum.UserInputType.Touch,
                UserInputState = state,
                KeyCode = Enum.KeyCode.Unknown,
                Position = Vector3.new(pos.X, pos.Y, 0),
                Delta = Vector3.new(0, 0, 0),
            }
        end

        -- run the connections that are actually attached to a signal (so only what the game listens to is triggered)
        local function runConnections(signal, ...)
            if not getconnections then return 0 end
            local ok, conns = pcall(getconnections, signal)
            if not ok or type(conns) ~= "table" then return 0 end
            local n = 0
            for _, c in ipairs(conns) do
                local args = table.pack(...)
                local fired = pcall(function()
                    if c.Function then c.Function(table.unpack(args, 1, args.n)) else c:Fire(table.unpack(args, 1, args.n)) end
                end)
                if fired then n += 1 end
            end
            return n
        end

        local touchCount = 0
        local function tapBtn(btn)
            local pos = btn.AbsolutePosition + btn.AbsoluteSize / 2
            local gui = btn:FindFirstAncestorOfClass("ScreenGui")
            local inset = (gui and gui.IgnoreGuiInset) and Vector2.zero or GuiService:GetGuiInset()

            -- 1) the button's own click events (Btn itself, or a button inside it)
            local targets = { btn }
            for _, d in ipairs(btn:GetDescendants()) do
                if d:IsA("GuiObject") then table.insert(targets, d) end
            end
            for _, t in ipairs(targets) do
                if t:IsA("GuiButton") then
                    if runConnections(t.Activated, fakeInput(Enum.UserInputState.Begin, pos), 1) > 0 then notePath(t, "Activated") return end
                    if runConnections(t.MouseButton1Click) > 0 then notePath(t, "MouseButton1Click") return end
                    if runConnections(t.MouseButton1Down, pos.X, pos.Y) > 0 then
                        runConnections(t.MouseButton1Up, pos.X, pos.Y)
                        notePath(t, "MouseButton1Down") return
                    end
                end
                if runConnections(t.TouchTap, { Vector2.new(pos.X, pos.Y) }, false) > 0 then notePath(t, "TouchTap") return end
            end

            -- 2) a Frame that listens to raw input
            for _, t in ipairs(targets) do
                local n = runConnections(t.InputBegan, fakeInput(Enum.UserInputState.Begin, pos), false)
                if n > 0 then
                    task.wait(0.03)
                    runConnections(t.InputEnded, fakeInput(Enum.UserInputState.End, pos), false)
                    notePath(t, "InputBegan") return
                end
            end

            -- 3) a real tap on screen
            if VIM and VIM.SendTouchEvent then
                touchCount += 1
                local id = 800 + touchCount % 100
                local p = pos + inset
                local ok = pcall(function()
                    VIM:SendTouchEvent(id, 0, p.X, p.Y)
                    task.wait(0.03)
                    VIM:SendTouchEvent(id, 2, p.X, p.Y)
                end)
                if ok then notePath(btn, "touch tap at " .. math.floor(p.X) .. "," .. math.floor(p.Y)) return end
            end
            if firesignal and btn:IsA("GuiButton") then
                pcall(firesignal, btn.Activated)
                notePath(btn, "firesignal Activated")
            end
        end

        local function tapSkill()
            if isMobile then
                local btn = findBtn()
                if btn then
                    task.spawn(tapBtn, btn)
                    return
                end
            end
            tapSpace()
        end

        local function activeSkillcheck()
            local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
            local hud = pg and pg:FindFirstChild("HUD")
            if not hud then return nil end
            for _, sc in ipairs(hud:GetChildren()) do
                if sc.Name == "Skillcheck" and sc:IsA("GuiObject") and sc.Visible then
                    local ind = sc:FindFirstChild("Indicator")
                    local safe = sc:FindFirstChild("Safe")
                    local perfect = safe and safe:FindFirstChild("Perfect")
                    if ind and perfect and ind:IsA("GuiObject") and perfect:IsA("GuiObject") and perfect.Visible then
                        return ind, perfect, sc
                    end
                end
            end
            return nil
        end

        local function stepSkill()
            if not autoLegit and not autoPerfect then lastX, lastSide = nil, nil return end
            local ind, perfect, sc = activeSkillcheck()
            if not ind then lastX, lastSide = nil, nil return end

            local now = os.clock()
            local cx = ind.AbsolutePosition.X + ind.AbsoluteSize.X / 2
            local vx = 0
            if lastX and now > lastT then vx = (cx - lastX) / (now - lastT) end
            lastX, lastT = cx, now

            local px = perfect.AbsolutePosition.X
            local pw = perfect.AbsoluteSize.X
            local predicted = cx + vx * LEAD

            if autoPerfect then
                -- press the moment the (predicted) indicator centre crosses the middle of the Perfect frame
                local side = predicted - (px + pw / 2)
                local crossed = lastSide ~= nil and lastSide ~= 0 and (side == 0 or (lastSide < 0) ~= (side < 0))
                lastSide = side
                if crossed and math.abs(side) <= pw and now - lastPress > COOLDOWN then
                    lastPress = now
                    tapSkill()
                end
            elseif predicted >= px and predicted <= px + pw and now - lastPress > COOLDOWN then
                lastPress = now
                tapSkill()
            end
        end

        -- UI: its own section on the Player page (right column)
        local skillCol = playerPage:column({})
        local skillSec = skillCol:section({
            name = "Auto Skill Check",
            side = "right",
            size = 1,
            default = true,
            icon = "rbxassetid://139628202576511",
        })

        local legitToggle, perfectToggle -- forward-declared so each callback can switch the other one off

        legitToggle = skillSec:toggle({
            name = "Legit",
            type = "toggle",
            flag = "player_skillcheck_legit",
            default = false,
            callback = function(state)
                autoLegit = state
                lastX, lastSide = nil, nil
                if state and perfectToggle and perfectToggle.enabled then
                    perfectToggle.enabled = false
                    perfectToggle.set(false)
                end
            end,
        })

        perfectToggle = skillSec:toggle({
            name = "Perfect",
            type = "toggle",
            flag = "player_skillcheck_perfect",
            default = false,
            callback = function(state)
                autoPerfect = state
                lastX, lastSide = nil, nil
                if state and legitToggle and legitToggle.enabled then
                    legitToggle.enabled = false
                    legitToggle.set(false)
                end
            end,
        })

        skillSec:slider({
            name = "Press Lead",
            flag = "player_skillcheck_lead",
            suffix = " ms",
            min = 0,
            max = 250,
            default = 40,
            interval = 1,
            callback = function(v) LEAD = v / 1000 end,
        })

        connect(RunService.RenderStepped, function() pcall(stepSkill) end)

        -- ===== Visuals: Full Bright + Anti Lag =====
        local Lighting = game:GetService("Lighting")
        local Workspace = game:GetService("Workspace")

        local visCol = playerPage:column({})
        local visSec = visCol:section({
            name = "Visuals",
            side = "left",
            size = 0.5,
            default = true,
            icon = "rbxassetid://139628202576511",
        })

        local fullBright, antiLag = false, false
        local WHITE = Color3.new(1, 1, 1)

        -- ---------- Lighting (shared by both features) ----------
        -- What each feature forces on Lighting (nil = leave it alone).
        local function forcedValue(k)
            if fullBright then
                if k == "Brightness" then return 2
                elseif k == "ClockTime" then return 14
                elseif k == "FogEnd" then return 1e6
                elseif k == "GlobalShadows" then return false
                elseif k == "Ambient" or k == "OutdoorAmbient" then return WHITE end
            end
            if antiLag and k == "GlobalShadows" then return false end
            return nil
        end

        local LIGHT_PROPS = { "Brightness", "ClockTime", "FogEnd", "GlobalShadows", "Ambient", "OutdoorAmbient" }
        local gameLighting = {} -- the value the GAME wants for each prop (kept up to date even while we override it)
        local touched = {}      -- props we are currently overriding
        for _, k in ipairs(LIGHT_PROPS) do
            gameLighting[k] = Lighting[k]
            connect(Lighting:GetPropertyChangedSignal(k), function()
                local v, f = Lighting[k], forcedValue(k)
                if f ~= nil and v == f then return end -- that's our own write
                gameLighting[k] = v
            end)
        end

        local atmosSaved = {}
        local function applyLighting()
            for _, k in ipairs(LIGHT_PROPS) do
                local f = forcedValue(k)
                if f ~= nil then
                    touched[k] = true
                    if Lighting[k] ~= f then Lighting[k] = f end
                elseif touched[k] then
                    touched[k] = nil
                    Lighting[k] = gameLighting[k] -- put back whatever the game currently has
                end
            end

            if fullBright then
                for _, a in ipairs(Lighting:GetChildren()) do
                    if a:IsA("Atmosphere") then
                        if not atmosSaved[a] then atmosSaved[a] = { a.Density, a.Haze } end
                        if a.Density ~= 0 then a.Density = 0 end
                        if a.Haze ~= 0 then a.Haze = 0 end
                    end
                end
            elseif next(atmosSaved) then
                for a, v in pairs(atmosSaved) do
                    if a.Parent then a.Density, a.Haze = v[1], v[2] end
                end
                atmosSaved = {}
            end
        end

        local function refreshLighting() pcall(applyLighting) end

        -- re-apply every frame while a feature is on (the game may keep resetting lighting)
        connect(RunService.RenderStepped, function()
            if fullBright or antiLag then refreshLighting() end
        end)

        -- ---------- Full Bright ----------
        visSec:toggle({
            name = "Full Bright",
            type = "toggle",
            flag = "visuals_fullbright",
            default = false,
            callback = function(state)
                fullBright = state
                refreshLighting() -- on: apply, off: restore
            end,
        })

        -- ---------- Anti Lag ----------
        local alSaved = {}      -- instance -> { prop = original value }
        local alQuality = nil
        local alConn = nil
        local alToken = 0

        local function alRemember(inst, prop)
            local t = alSaved[inst]
            if not t then t = {}; alSaved[inst] = t end
            if t[prop] == nil then t[prop] = inst[prop] end
        end

        local function isCharacterPart(inst)
            local m = inst:FindFirstAncestorOfClass("Model")
            return m ~= nil and m:FindFirstChildOfClass("Humanoid") ~= nil
        end

        local function alProcess(inst)
            if inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Beam")
                or inst:IsA("Smoke") or inst:IsA("Fire") or inst:IsA("Sparkles")
                or inst:IsA("PostEffect") or inst:IsA("BlurEffect") or inst:IsA("SunRaysEffect")
                or inst:IsA("BloomEffect") or inst:IsA("DepthOfFieldEffect") then
                alRemember(inst, "Enabled")
                inst.Enabled = false
            elseif inst:IsA("BasePart") then
                alRemember(inst, "CastShadow")
                inst.CastShadow = false
                if not isCharacterPart(inst) and not inst:IsA("Terrain") then
                    alRemember(inst, "Material")
                    alRemember(inst, "Reflectance")
                    inst.Material = Enum.Material.SmoothPlastic
                    inst.Reflectance = 0
                end
            elseif inst:IsA("Decal") or inst:IsA("Texture") then
                if not isCharacterPart(inst) then
                    alRemember(inst, "Transparency")
                    inst.Transparency = 1
                end
            end
        end

        local function alEnable()
            alToken += 1
            local token = alToken

            -- engine quality
            pcall(function()
                local r = settings().Rendering
                if alQuality == nil then alQuality = r.QualityLevel end
                r.QualityLevel = Enum.QualityLevel.Level01
            end)

            -- anything new that spawns while it's on
            if alConn then alConn:Disconnect() end
            alConn = Workspace.DescendantAdded:Connect(function(d)
                if antiLag then pcall(alProcess, d) end
            end)
            table.insert(connections, alConn)

            -- existing stuff, in chunks so it doesn't freeze the game
            task.spawn(function()
                local n = 0
                for _, d in ipairs(Workspace:GetDescendants()) do
                    if not antiLag or token ~= alToken then return end
                    pcall(alProcess, d)
                    n += 1
                    if n % 400 == 0 then task.wait() end
                end
                for _, d in ipairs(Lighting:GetDescendants()) do
                    if not antiLag or token ~= alToken then return end
                    pcall(alProcess, d)
                end
            end)
        end

        local function alDisable()
            alToken += 1 -- stops any scan still running
            if alConn then alConn:Disconnect(); alConn = nil end

            if alQuality ~= nil then
                pcall(function() settings().Rendering.QualityLevel = alQuality end)
                alQuality = nil
            end

            -- put every changed instance back exactly as it was (in chunks)
            local list = {}
            for inst, props in pairs(alSaved) do list[#list + 1] = { inst, props } end
            alSaved = {}
            task.spawn(function()
                for i, e in ipairs(list) do
                    local inst, props = e[1], e[2]
                    if inst.Parent then
                        for prop, val in pairs(props) do pcall(function() inst[prop] = val end) end
                    end
                    if i % 400 == 0 then task.wait() end
                end
            end)
        end

        visSec:toggle({
            name = "Anti Lag",
            type = "toggle",
            flag = "visuals_antilag",
            default = false,
            callback = function(state)
                antiLag = state
                if state then alEnable() else alDisable() end
                refreshLighting() -- on: shadows off, off: restore the game's shadow setting
            end,
        })

        -- ---------- Animations (used by Infinite Stamina's tired-animation blocker) ----------
        local animSec = visCol:section({
            name = "Animations",
            side = "left",
            size = 0.5,
            default = true,
            icon = "rbxassetid://139628202576511",
        })
        lib.animSettings = lib.animSettings or { log = false, block = "" }

        animSec:toggle({
            name = "Log Animations",
            type = "toggle",
            flag = "anim_log",
            default = false,
            callback = function(state) lib.animSettings.log = state end,
        })
    end

    -- Settings tab (config list, menu accent, menu keybind)
    lib:init_config(window)

    -- ===== Mobile support =====
    local UserInputService = game:GetService("UserInputService")
    local isMobile = UserInputService.TouchEnabled

    -- shrink the window to fit small screens (phones are short in landscape)
    local mainFrame = window.items["main"]
    local uiScale = Instance.new("UIScale")
    uiScale.Parent = mainFrame
    local function fitWindow()
        local cam = workspace.CurrentCamera
        if not cam then return end
        local vp = cam.ViewportSize
        local s = math.clamp(math.min(vp.X / 760, vp.Y / 620), 0.4, 1)
        if not isMobile then s = 1 end
        uiScale.Scale = s
        -- keep the window on screen
        local w, h = 700 * s, 565 * s
        local px = math.clamp(mainFrame.Position.X.Offset, 0, math.max(vp.X - w, 0))
        local py = math.clamp(mainFrame.Position.Y.Offset, 0, math.max(vp.Y - h, 0))
        mainFrame.Position = UDim2.new(0, px, 0, py)
    end
    fitWindow()
    if isMobile then
        -- centre it the first time
        local vp = workspace.CurrentCamera.ViewportSize
        mainFrame.Position = UDim2.new(0, (vp.X - 700 * uiScale.Scale) / 2, 0, (vp.Y - 565 * uiScale.Scale) / 2)
        connect(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), fitWindow)
    end

    -- on-screen button to open/close the menu (no keyboard on mobile)
    local menuOpen = true
    local toggleGui = Instance.new("ScreenGui")
    toggleGui.Name = "MistHubToggle"
    toggleGui.ResetOnSpawn = false
    toggleGui.IgnoreGuiInset = true
    toggleGui.DisplayOrder = 999
    toggleGui.Parent = GUI_PARENT
    toggleGui.Enabled = isMobile

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.fromOffset(46, 46)
    toggleBtn.Position = UDim2.new(0, 12, 0.5, -23)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
    toggleBtn.BackgroundTransparency = 0.1
    toggleBtn.Text = "M"
    toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleBtn.TextSize = 22
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.AutoButtonColor = true
    toggleBtn.Parent = toggleGui
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)
    local stroke = Instance.new("UIStroke", toggleBtn)
    stroke.Color = Color3.fromRGB(72, 72, 73)
    stroke.Thickness = 1.5

    -- tap = open/close, drag = move the button
    local dragStart, btnStart, moved
    toggleBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragStart = input.Position
            btnStart = toggleBtn.Position
            moved = false
        end
    end)
    connect(UserInputService.InputChanged, function(input)
        if dragStart and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = input.Position - dragStart
            if d.Magnitude > 8 then moved = true end
            if moved then
                toggleBtn.Position = UDim2.new(btnStart.X.Scale, btnStart.X.Offset + d.X, btnStart.Y.Scale, btnStart.Y.Offset + d.Y)
            end
        end
    end)
    toggleBtn.InputEnded:Connect(function(input)
        if dragStart and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
            if not moved then
                menuOpen = not menuOpen
                window.toggle_menu(menuOpen)
            end
            dragStart = nil
        end
    end)

    -- ===== Cleanup hook (for re-execution) =====
    if getgenv then
        getgenv().ObjectESP_Cleanup = function()
            for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
            pcall(function() RunService:UnbindFromRenderStep("ObjectESP_FOV") end)
            if screenGui then screenGui:Destroy() end
            if toggleGui then toggleGui:Destroy() end
            -- tear down this run's menu without touching the global `library` (unload_menu nils it)
        pcall(function() if lib["items"] then lib["items"]:Destroy() end end)
        pcall(function() if lib["other"] then lib["other"]:Destroy() end end)
        for _, c in pairs(lib.connections) do pcall(function() c:Disconnect() end) end
        end
    end

end

run_object_esp(library)

return library
