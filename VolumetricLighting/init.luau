-- Author: Mia Gobble (@iGottic)

-- Note: this is pretty mid code, but because of how simple it is, it just works
-- That being said, I'd like to optimize the appearance and performance of this
-- much more in the future.

-- To use, just call VolumetricLighting:Init()

local VolumetricLighting = {}

-- Constants
local VERTICAL_RENDER_DISTANCE = 10000
local HORIZONTAL_RENDER_DISTANCE = 10000
local BEAM_TRANSPARENCY = 0.9
local BEAM_COUNT = 1000
local BEAM_DENSITY = 0.3 -- Lower is more dense
local BRIGHTNESS = 10

-- Services
local RunService = game:GetService("RunService")

-- Variables
local Camera = workspace.CurrentCamera
local Terrain = workspace:WaitForChild("Terrain")

local function MakeNewLightingBeam(Parent, Depth)
	local Attachment0 = Instance.new("Attachment")
	local Attachment1 = Instance.new("Attachment")
	local Beam = Instance.new("Beam")
	local Percentile = (Depth / BEAM_COUNT)
	
	Attachment0.Name = "Attachment0"
	Attachment0.CFrame = CFrame.new(0, VERTICAL_RENDER_DISTANCE / 2, Depth * BEAM_DENSITY * -1)
	Attachment0.Parent = Parent
	
	Attachment1.Name = "Attachment1"
	Attachment1.CFrame = CFrame.new(0, -VERTICAL_RENDER_DISTANCE / 2, Depth * BEAM_DENSITY * -1)
	Attachment1.Parent = Parent
	
	Beam.Name = "LightingBeam"
	Beam.LightInfluence = 1
	Beam.LightEmission = 1
	Beam.Color = ColorSequence.new(Color3.new(BRIGHTNESS / 255, BRIGHTNESS / 255, BRIGHTNESS / 255))
	Beam.Transparency = NumberSequence.new(BEAM_TRANSPARENCY + ((1-BEAM_TRANSPARENCY) * Percentile))
	Beam.Width0 = HORIZONTAL_RENDER_DISTANCE
	Beam.Width1 = HORIZONTAL_RENDER_DISTANCE
	Beam.Attachment0 = Attachment0
	Beam.Attachment1 = Attachment1
	Beam.FaceCamera = true
	Beam.Parent = Parent
end

function VolumetricLighting:Init()
	local BaseAttachment = Instance.new("Attachment")
	BaseAttachment.Name = "VolumetricLighting"
	BaseAttachment.Parent = Terrain
	
	for Depth = 1, BEAM_COUNT do
		MakeNewLightingBeam(BaseAttachment, Depth)
	end
	
	RunService.RenderStepped:Connect(function()
		BaseAttachment.CFrame = Camera.CFrame * CFrame.new(0, 0, BEAM_DENSITY * -1)
	end)
end

return VolumetricLighting