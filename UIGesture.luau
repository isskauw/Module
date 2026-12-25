--!optimize 2
--!native

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local MathMin = math.min
local MathMax = math.max
local MathAbs = math.abs
local MathClamp = math.clamp
local MathExp = math.exp
local MathRound = math.round
local MathDeg = math.deg
local MathAtan2 = math.atan2
local TableClear = table.clear
local TableInsert = table.insert
local TableClone = table.clone
local OsClock = os.clock
local Vector2New = Vector2.new
local UDim2New = UDim2.new

export type GestureHandle = {
	Disconnect: (Self: GestureHandle) -> (),
	SetLocked: (Self: GestureHandle, Locked: boolean) -> (),
	Cancel: (Self: GestureHandle) -> (),
}

export type RotateHandle = GestureHandle & {
	SetAngle: (Self: RotateHandle, Angle: number) -> (),
	GetAngle: (Self: RotateHandle) -> number,
}

export type SwipeDirection = "Left" | "Right" | "Up" | "Down"

export type SwipeCallback = (Heading: SwipeDirection, Distance: number) -> ()

export type PanCallback = (Delta: Vector2, Magnitude: number, Dragging: boolean, IsSettle: boolean?, Velocity: Vector2?) -> ()

export type HoverCallback = (Hovering: boolean) -> ()

export type DragCallback = (Dragging: boolean, Position: UDim2) -> ()

export type ResizeCallback = (Resizing: boolean, Size: UDim2) -> ()

export type RotateCallback = (Rotating: boolean, Angle: number) -> ()

export type ZoomCallback = (Pinching: boolean, Scale: number) -> ()

export type HoverConfig = {
	CanBegin: ((Position: Vector2) -> boolean)?,
	Delay: number?,
}

export type SwipeConfig = {
	CanBegin: ((Position: Vector2) -> boolean)?,
	Button: Enum.UserInputType?,
}

export type PanConfig = {
	CanBegin: ((Position: Vector2) -> boolean)?,
	Radius: (number | Vector2 | {number})?,
	ReturnToCenter: boolean?,
	LockAxis: ("X" | "Y")?,
	MoveMain: boolean?,
	Momentum: boolean?,
	Friction: number?,
	PanButton: Enum.UserInputType?,
	Normalization: boolean?,
	ClickToJump: boolean?,
	ReturnSpeed: number?,
	Overscroll: number?,
	Threshold: number?,
	ActivationAxis: ("X" | "Y")?,
	Snap: (number | {number})?,
}

export type PanHandle = {
	Disconnect: (Self: PanHandle) -> (),
	SetLocked: (Self: PanHandle, Locked: boolean) -> (),
	SetOffset: (Self: PanHandle, Offset: Vector2, Animate: boolean?) -> (),
	GetOffset: (Self: PanHandle) -> Vector2,
	SetRadius: (Self: PanHandle, Radius: (number | Vector2 | {number})?) -> (),
	SetSnap: (Self: PanHandle, Snap: (number | {number})?) -> (),
	Cancel: (Self: PanHandle) -> (),
}

export type DragConfig = {
	Momentum: boolean?,
	Friction: number?,
	CanBegin: ((Position: Vector2) -> boolean)?,
	Bounds: ("Screen" | "None" | GuiObject | Rect)?,
	Margin: number?,
	DragThreshold: number?,
	HoldTime: number?,
	LockAxis: ("X" | "Y")?,
	Snap: number?,
	SnapToEdge: (boolean | "X" | "Y")?,
	Button: Enum.UserInputType?,
}

export type ZoomConfig = {
	KeepInView: boolean?,
	Overscroll: number?,
	Rotate: boolean?,
	CanBegin: ((Position: Vector2) -> boolean)?,
	ZoomToPointer: boolean?,
	Wheel: boolean?,
	Pinch: boolean?,
}

export type ZoomHandle = {
	Disconnect: (Self: ZoomHandle) -> (),
	SetLocked: (Self: ZoomHandle, Locked: boolean) -> (),
	ZoomTo: (Self: ZoomHandle, Scale: number, Pivot: Vector2?, Duration: number?) -> (),
	ZoomIn: (Self: ZoomHandle, Pivot: Vector2?, Duration: number?) -> (),
	ZoomOut: (Self: ZoomHandle, Pivot: Vector2?, Duration: number?) -> (),
	Fit: (Self: ZoomHandle, Duration: number?) -> (),
	Reset: (Self: ZoomHandle, Duration: number?) -> (),
	GetScale: (Self: ZoomHandle) -> number,
	GetRange: (Self: ZoomHandle) -> (number, number),
	OnScaleChanged: (Self: ZoomHandle, Callback: (Scale: number) -> ()) -> { Disconnect: () -> () },
	SetRange: (Self: ZoomHandle, MinZoom: number?, MaxZoom: number?, Duration: number?) -> (),
	Cancel: (Self: ZoomHandle) -> (),
}

export type ResizeEdge = "Right" | "Left" | "Top" | "Bottom" | "TopLeft" | "TopRight" | "BottomLeft" | "BottomRight"

export type ResizeConfig = {
	Snap: number?,
	CanBegin: ((Position: Vector2) -> boolean)?,
	Edge: ResizeEdge?,
	Bounds: ("Screen" | "None" | GuiObject | Rect)?,
	AspectRatio: (number | boolean)?,
	RespectRotation: boolean?,
	Button: Enum.UserInputType?,
}

export type RotateConfig = {
	CanBegin: ((Position: Vector2) -> boolean)?,
	MinAngle: number?,
	MaxAngle: number?,
	Step: number?,
	Button: Enum.UserInputType?,
}

export type TwoFingerTapCallback = (Position: Vector2) -> ()

export type TwoFingerTapConfig = {
	CanBegin: ((Position: Vector2) -> boolean)?,
	MaxHoldTime: number?,
	MoveTolerance: number?,
}

export type TwoFingerPanCallback = (Offset: Vector2, Panning: boolean) -> ()

export type TwoFingerPanConfig = {
	CanBegin: ((Position: Vector2) -> boolean)?,
	MoveMain: boolean?,
	Bounds: ("Screen" | "None" | GuiObject | Rect)?,
	Threshold: number?,
}

export type LongPressCallback = (Count: number, Position: Vector2, IsPress: boolean, IsCancel: boolean, IsRelease: boolean) -> ()

export type LongPressConfig = {
	CanBegin: ((Position: Vector2) -> boolean)?,
	HoldTime: number?,
	MoveTolerance: number?,
	RepeatInterval: number?,
	RepeatTolerance: number?,
	Button: Enum.UserInputType?,
}

export type DoubleTapExpireReason = "Timeout" | "Broken" | "Locked"

export type DoubleTapCallback = (Position: Vector2, IsFirstTap: boolean, IsExpire: boolean, Count: number, Reason: DoubleTapExpireReason?) -> ()

export type DoubleTapConfig = {
	CanBegin: ((Position: Vector2) -> boolean)?,
	MaxInterval: number?,
	MaxDistance: number?,
	MoveTolerance: number?,
	MaxHoldTime: number?,
	MaxTaps: number?,
	Button: Enum.UserInputType?,
}

export type UIGesture = {
	MakeDraggable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject?, Fn: DragCallback?, Config: DragConfig?) -> GestureHandle,
	MakeResizeable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject?, MinSize: (Vector2 | () -> Vector2)?, MaxSize: (Vector2 | () -> Vector2)?, Fn: ResizeCallback?, Config: ResizeConfig?) -> GestureHandle,
	MakeSwipeable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject?, Callback: SwipeCallback?, Threshold: number?, MaxTime: number?, Direction: (SwipeDirection | {SwipeDirection})?, Config: SwipeConfig?) -> GestureHandle,
	MakeRotatable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject?, Fn: RotateCallback?, Config: RotateConfig?) -> RotateHandle,
	MakeZoomable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject, MinZoom: number?, MaxZoom: number?, ZoomStep: number?, Fn: ZoomCallback?, Config: ZoomConfig?) -> ZoomHandle,
	MakePannable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject?, Fn: PanCallback?, Config: PanConfig?) -> PanHandle,
	MakeHoverable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject?, Callback: HoverCallback, Config: HoverConfig?) -> GestureHandle,
	MakeLongPressable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject?, Callback: LongPressCallback, Config: LongPressConfig?) -> GestureHandle,
	MakeDoubleTappable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject?, Callback: DoubleTapCallback, Config: DoubleTapConfig?) -> GestureHandle,
	MakeTwoFingerRotatable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject?, Fn: RotateCallback?, Config: RotateConfig?) -> RotateHandle,
	MakeTwoFingerTappable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject?, Callback: TwoFingerTapCallback, Config: TwoFingerTapConfig?) -> GestureHandle,
	MakeTwoFingerPannable: (Self: UIGesture, Main: GuiObject, Handle: GuiObject?, Fn: TwoFingerPanCallback?, Config: TwoFingerPanConfig?) -> GestureHandle,
}

local UIGesture = {} :: UIGesture

local MoveHub = { Listeners = {}, Signal = UserInputService.InputChanged }
local EndHub = { Listeners = {}, Signal = UserInputService.InputEnded }
local FocusHub = { Listeners = {}, Signal = UserInputService.WindowFocusReleased }

local function IsDragMovement(Input, ActiveInput)
	if not ActiveInput then
		return false
	end

	if ActiveInput.UserInputType == Enum.UserInputType.Touch then
		return Input == ActiveInput
	end

	return Input.UserInputType == Enum.UserInputType.MouseMovement
end

local function IsPress(Input, Button)
	return Input.UserInputState == Enum.UserInputState.Begin
		and (Input.UserInputType == (Button or Enum.UserInputType.MouseButton1) or Input.UserInputType == Enum.UserInputType.Touch)
end

local function Allows(CanBegin, Position)
	return not CanBegin or CanBegin(Vector2New(Position.X, Position.Y))
end

local function Setup(Name, Main, Handle)
	Main = Main or Handle
	Handle = Handle or Main
	assert(Main, "Make" .. Name .. ": needs at least one GuiObject")

	Handle.Active = true

	return Main, Handle
end

local function SafeClamp(Value, Min, Max)
	if Min > Max then
		return Min
	end

	return MathClamp(Value, Min, Max)
end

local function Listen(Listeners, Fn)
	Listeners[Fn] = true

	return { Disconnect = function()
		Listeners[Fn] = nil
	end }
end

local function DisconnectAll(Conn)
	for _, Connection in Conn do
		Connection:Disconnect()
	end
end

local function Bind(Self, Conn, Main, Handle)
	local function Destroy()
		Self:Disconnect()
	end

	TableInsert(Conn, Main.Destroying:Connect(Destroy))

	if Handle ~= Main then
		TableInsert(Conn, Handle.Destroying:Connect(Destroy))
	end

	return Self
end

local function GetAncestorScale(Node)
	local Total = 1

	while Node do
		local Found = Node:FindFirstChildOfClass("UIScale")
		if Found then
			Total *= Found.Scale
		end
		Node = Node.Parent
	end

	return if Total == 0 then 1 else Total
end

local function GetBounds(Bounds)
	if Bounds == "None" then
		return -math.huge, -math.huge, math.huge, math.huge
	elseif typeof(Bounds) == "Instance" then
		local Position, Size = Bounds.AbsolutePosition, Bounds.AbsoluteSize
		return Position.X, Position.Y, Position.X + Size.X, Position.Y + Size.Y
	elseif typeof(Bounds) == "Rect" then
		return Bounds.Min.X, Bounds.Min.Y, Bounds.Max.X, Bounds.Max.Y
	end

	local Size = Workspace.CurrentCamera.ViewportSize
	local Inset = GuiService:GetGuiInset()

	return 0, -Inset.Y, Size.X, Size.Y - Inset.Y
end

local Spawn = (function()
	local Free, Remove, Insert, Create, Running, Yield, TaskSpawn = {}, table.remove, table.insert, coroutine.create, coroutine.running, coroutine.yield, task.spawn

	local function Worker(Fn, ...)
		Fn(...)
		Insert(Free, Running())
		return Worker(Yield())
	end

	return function(Fn, ...)
		TaskSpawn(Remove(Free) or Create(Worker), Fn, ...)
	end
end)()

local function Dispatch(Listeners, Input)
	if next(Listeners) == nil then return end

	for Fn in TableClone(Listeners) do
		if Listeners[Fn] then
			Spawn(Fn, Input)
		end
	end
end

local function Attach(Hub, Fn)
	Hub.Listeners[Fn] = true

	if not Hub.Conn then
		Hub.Conn = Hub.Signal:Connect(function(Input)
			Dispatch(Hub.Listeners, Input)
		end)
	end
end

local function Detach(Hub, Fn)
	Hub.Listeners[Fn] = nil

	if Hub.Conn and next(Hub.Listeners) == nil then
		Hub.Conn:Disconnect()
		Hub.Conn = nil
	end
end

local function Hook(OnMove, OnEnd, OnFocus)
	if OnMove then
		Attach(MoveHub, OnMove)
	end

	Attach(EndHub, OnEnd)
	Attach(FocusHub, OnFocus)
end

local function Unhook(OnMove, OnEnd, OnFocus)
	if OnMove then
		Detach(MoveHub, OnMove)
	end

	Detach(EndHub, OnEnd)
	Detach(FocusHub, OnFocus)
end

local function ClearTouches(Touches, OnEnd, OnFocus)
	TableClear(Touches)
	Unhook(nil, OnEnd, OnFocus)
end

local function GetMid(Touches)
	local Mid = (Touches[1].Position + Touches[2].Position) / 2
	return Vector2New(Mid.X, Mid.Y)
end

local function ScaleOffset(Position, Factor)
	return UDim2New(Position.X.Scale, Position.X.Offset * Factor, Position.Y.Scale, Position.Y.Offset * Factor)
end

local function AddTouch(Touches, Input, OnEnd, OnFocus)
	if Input.UserInputType ~= Enum.UserInputType.Touch or Input.UserInputState ~= Enum.UserInputState.Begin then
		return false
	end

	if not Touches[1] then
		Touches[1] = Input
	elseif not Touches[2] then
		Touches[2] = Input
	else
		return false
	end

	Hook(nil, OnEnd, OnFocus)

	return Touches[1] ~= nil and Touches[2] ~= nil
end

local function RemoveTouch(Touches, Input, OnEnd, OnFocus)
	if Touches[1] == Input then
		Touches[1] = nil
	elseif Touches[2] == Input then
		Touches[2] = nil
	else
		return false
	end

	if not Touches[1] and not Touches[2] then
		Unhook(nil, OnEnd, OnFocus)
	end

	return true
end

function UIGesture:MakeDraggable(Main, Handle, Fn, Config)
	Main, Handle = Setup("Draggable", Main, Handle)

	Config = Config or {}

	local Bounds = Config.Bounds or "Screen"
	local Margin = Config.Margin or 60
	local HoldTime = Config.HoldTime
	local Threshold = Config.DragThreshold or (if HoldTime then 10 else 0)

	local LockAxis = Config.LockAxis
	local Snap = Config.Snap
	local SnapToEdge = Config.SnapToEdge
	local Button = Config.Button
	local Momentum = Config.Momentum
	local Friction = Config.Friction or 4

	assert(Friction > 0, "MakeDraggable: Friction must be greater than 0")

	assert(not Snap or Snap > 0, "MakeDraggable: Snap must be greater than 0")

	local Dragging = false
	local Pending = false
	local Activated = false
	local Locked = false
	local PressId = 0
	local ActiveInput, DragInput, DragStart, StartPos, StartAbsPos, LastScale
	local DragScale, BoundMinX, BoundMinY, BoundMaxX, BoundMaxY
	local EdgeTween, EdgeTarget
	local MomentumConn, LastDelta, LastTime, Velocity

	local OnEnd

	local Conn = {}
	local ScaleConn = {}
	local Self = {}

	local function WatchScales()
		DisconnectAll(ScaleConn)
		TableClear(ScaleConn)

		LastScale = GetAncestorScale(Main.Parent)

		local function Rewatch(Child)
			if Child:IsA("UIScale") then
				WatchScales()
			end
		end

		local Node = Main.Parent

		while Node do
			TableInsert(ScaleConn, Node.ChildAdded:Connect(Rewatch))
			TableInsert(ScaleConn, Node.ChildRemoved:Connect(Rewatch))

			local Found = Node:FindFirstChildOfClass("UIScale")
			if Found then
				TableInsert(ScaleConn, Found:GetPropertyChangedSignal("Scale"):Connect(function()
					local NewScale = GetAncestorScale(Main.Parent)

					Main.Position = ScaleOffset(Main.Position, LastScale / NewScale)

					if Dragging then
						StartPos = ScaleOffset(StartPos, LastScale / NewScale)
						DragScale = NewScale
					end

					LastScale = NewScale
				end))
			end
			Node = Node.Parent
		end

		if Dragging then
			DragScale = LastScale
		end
	end

	local function Activate(Position)
		Pending = false
		Dragging = true
		Activated = true
		DragStart = Position
		StartPos = Main.Position
		StartAbsPos = Handle.AbsolutePosition
		DragScale = GetAncestorScale(Main.Parent)

		local Left, Top, Right, Bottom = GetBounds(Bounds)

		BoundMinX = Left + MathMin(0, Margin - Handle.AbsoluteSize.X)
		BoundMinY = Top + MathMin(0, Margin - Handle.AbsoluteSize.Y)
		BoundMaxX = MathMax(Right - Margin, Right - Handle.AbsoluteSize.X)
		BoundMaxY = MathMax(Bottom - Margin, Bottom - Handle.AbsoluteSize.Y)

		LastDelta = Vector2.zero
		LastTime = OsClock()
		Velocity = Vector2.zero

		if Fn then Fn(true, Main.Position) end
	end

	local function Move(Delta)
		local X = StartPos.X.Offset
		local Y = StartPos.Y.Offset

		if LockAxis ~= "Y" then
			X += (SafeClamp(StartAbsPos.X + Delta.X, BoundMinX, BoundMaxX) - StartAbsPos.X) / DragScale

			if Snap then
				X = StartPos.X.Offset + (SafeClamp(StartAbsPos.X + (MathRound(X / Snap) * Snap - StartPos.X.Offset) * DragScale, BoundMinX, BoundMaxX) - StartAbsPos.X) / DragScale
			end
		end

		if LockAxis ~= "X" then
			Y += (SafeClamp(StartAbsPos.Y + Delta.Y, BoundMinY, BoundMaxY) - StartAbsPos.Y) / DragScale

			if Snap then
				Y = StartPos.Y.Offset + (SafeClamp(StartAbsPos.Y + (MathRound(Y / Snap) * Snap - StartPos.Y.Offset) * DragScale, BoundMinY, BoundMaxY) - StartAbsPos.Y) / DragScale
			end
		end

		Main.Position = UDim2New(StartPos.X.Scale, X, StartPos.Y.Scale, Y)
	end

	local function OnMove(Input)
		if IsDragMovement(Input, ActiveInput) then
			DragInput = Input
		end

		if Input ~= DragInput then return end

		if Pending then
			local Moved = (Input.Position - DragStart).Magnitude

			if Moved > 0 and Moved >= Threshold then
				if HoldTime then
					Pending = false
				else
					Activate(Input.Position)
				end
			end
			return
		end

		if Dragging then
			local Delta = Vector2New(Input.Position.X - DragStart.X, Input.Position.Y - DragStart.Y)
			local Now = OsClock()

			if Now > LastTime then
				Velocity = (Delta - LastDelta) / (Now - LastTime)
			end

			LastDelta = Delta
			LastTime = Now
			Move(Delta)
		end
	end

	local function Cancel()
		Unhook(OnMove, OnEnd, Cancel)

		if MomentumConn then
			MomentumConn:Disconnect()
			MomentumConn = nil
		end

		Dragging = false
		Pending = false
		ActiveInput = nil
		DragInput = nil

		if Activated then
			Activated = false
			if Fn then Fn(false, EdgeTarget or Main.Position) end
		end
	end

	Conn[1] = Handle.InputBegan:Connect(function(Input)
		if Locked or not IsPress(Input, Button) then return end
		if not Allows(Config.CanBegin, Input.Position) then return end

		if MomentumConn then
			Cancel()
		end

		if Dragging or Pending then return end

		if EdgeTween then
			EdgeTween:Cancel()
			EdgeTween = nil
		end

		ActiveInput = Input
		DragInput = nil
		Hook(OnMove, OnEnd, Cancel)

		if Threshold == 0 and not HoldTime then
			Activate(Input.Position)
			return
		end

		Pending = true
		DragStart = Input.Position

		if HoldTime then
			PressId += 1
			local Id = PressId

			task.delay(HoldTime, function()
				if Pending and PressId == Id then
					Activate((DragInput or ActiveInput).Position)
				end
			end)
		end
	end)

	local function Land()
		if Dragging and SnapToEdge and Bounds ~= "None" then
			local Left, Top, Right, Bottom = GetBounds(Bounds)
			local Position, Size = Main.AbsolutePosition, Main.AbsoluteSize
			local ShiftX = if Position.X - Left <= Right - Position.X - Size.X then Left - Position.X else Right - Position.X - Size.X
			local ShiftY = if Position.Y - Top <= Bottom - Position.Y - Size.Y then Top - Position.Y else Bottom - Position.Y - Size.Y

			if SnapToEdge == "Y" or LockAxis == "Y" then
				ShiftX = 0
			end

			if SnapToEdge == "X" or LockAxis == "X" then
				ShiftY = 0
			end

			if SnapToEdge == true and not LockAxis then
				if MathAbs(ShiftX) <= MathAbs(ShiftY) then
					ShiftY = 0
				else
					ShiftX = 0
				end
			end

			EdgeTarget = Main.Position + UDim2.fromOffset(ShiftX / DragScale, ShiftY / DragScale)
			EdgeTween = game:GetService("TweenService"):Create(Main, TweenInfo.new(0.15), { Position = EdgeTarget })
			EdgeTween:Play()
		end

		Cancel()
		EdgeTarget = nil
	end

	function OnEnd(Input)
		if Input ~= ActiveInput then return end

		if not (Momentum and Dragging) or OsClock() - LastTime > 0.1 or Velocity.Magnitude < 50 then
			Land()
			return
		end

		Unhook(OnMove, OnEnd, Cancel)
		ActiveInput = nil
		DragInput = nil

		local Delta = LastDelta
		local Speed = Velocity

		MomentumConn = RunService.PreRender:Connect(function(DeltaTime)
			Speed *= MathExp(-Friction * DeltaTime)

			local Raw = Delta + Speed * DeltaTime
			local X = SafeClamp(StartAbsPos.X + Raw.X, BoundMinX, BoundMaxX) - StartAbsPos.X
			local Y = SafeClamp(StartAbsPos.Y + Raw.Y, BoundMinY, BoundMaxY) - StartAbsPos.Y

			Speed = Vector2New(if X ~= Raw.X or LockAxis == "Y" then 0 else Speed.X, if Y ~= Raw.Y or LockAxis == "X" then 0 else Speed.Y)
			Delta = Vector2New(X, Y)
			Move(Delta)

			if Speed.Magnitude < 20 then
				Land()
			end
		end)
	end

	Conn[2] = Main.AncestryChanged:Connect(WatchScales)

	WatchScales()

	function Self:SetLocked(Value)
		Locked = Value

		if Value then
			if EdgeTween then
				EdgeTween:Cancel()
			end

			Cancel()
		end
	end

	function Self:Disconnect()
		DisconnectAll(Conn)
		DisconnectAll(ScaleConn)

		if EdgeTween then
			EdgeTween:Cancel()
		end

		Cancel()
	end

	Self.Cancel = Cancel

	return Bind(Self, Conn, Main, Handle)
end

function UIGesture:MakeResizeable(Main, Handle, MinSize, MaxSize, Fn, Config)
	Main, Handle = Setup("Resizeable", Main, Handle)

	MinSize = MinSize or Vector2New(5, 5)
	MaxSize = MaxSize or Vector2New(math.huge, math.huge)

	Config = Config or {}

	local Edge = Config.Edge or "BottomRight"
	local Bounds = Config.Bounds or "Screen"
	local SignX = if string.find(Edge, "Left") then -1 elseif string.find(Edge, "Right") then 1 else 0
	local SignY = if string.find(Edge, "Top") then -1 elseif string.find(Edge, "Bottom") then 1 else 0
	local AspectRatio = Config.AspectRatio
	local DriveX = SignX ~= 0
	local DriveY = SignY ~= 0

	if AspectRatio then
		SignX = if SignX == 0 then 1 else SignX
		SignY = if SignY == 0 then 1 else SignY
	end

	local Snap = Config.Snap

	assert(not Snap or Snap > 0, "MakeResizeable: Snap must be greater than 0")

	local Resizing = false
	local Locked = false
	local ActiveInput, DragInput, DragStart, StartSize, StartPos, StartAbsSize, StartAbsPos, AncestorScale, SizeScale, Ratio
	local BoundLeft, BoundTop, BoundRight, BoundBottom
	local Cos, Sin

	local OnEnd

	local Conn = {}
	local Self = {}

	local function OnMove(Input)
		if IsDragMovement(Input, ActiveInput) then
			DragInput = Input
		end

		if Resizing and Input == DragInput then
			local Delta = Input.Position - DragStart
			Delta = Vector2New(Delta.X * Cos + Delta.Y * Sin, Delta.Y * Cos - Delta.X * Sin)
			local Min = if type(MinSize) == "function" then MinSize() else MinSize
			local Max = if type(MaxSize) == "function" then MaxSize() else MaxSize

			local MaxWidth = if Sin ~= 0 then Max.X else MathMin(MathMax(if SignX < 0 then StartAbsPos.X + StartAbsSize.X - BoundLeft else BoundRight - StartAbsPos.X, StartAbsSize.X), Max.X)
			local MaxHeight = if Sin ~= 0 then Max.Y else MathMin(MathMax(if SignY < 0 then StartAbsPos.Y + StartAbsSize.Y - BoundTop else BoundBottom - StartAbsPos.Y, StartAbsSize.Y), Max.Y)

			local ClampedAbsWidth, ClampedAbsHeight

			if Ratio then
				local DesiredWidth = StartAbsSize.X + SignX * Delta.X
				local HeightAsWidth = (StartAbsSize.Y + SignY * Delta.Y) * Ratio
				local Width = if DriveX and DriveY then (if MathAbs(DesiredWidth - StartAbsSize.X) >= MathAbs(HeightAsWidth - StartAbsSize.X) then DesiredWidth else HeightAsWidth) elseif DriveX then DesiredWidth else HeightAsWidth

				ClampedAbsWidth = SafeClamp(Width, MathMax(Min.X, Min.Y * Ratio), MathMin(MaxWidth, MaxHeight * Ratio))
				ClampedAbsHeight = ClampedAbsWidth / Ratio
			else
				ClampedAbsWidth = if SignX == 0 then StartAbsSize.X else SafeClamp(StartAbsSize.X + SignX * Delta.X, Min.X, MaxWidth)
				ClampedAbsHeight = if SignY == 0 then StartAbsSize.Y else SafeClamp(StartAbsSize.Y + SignY * Delta.Y, Min.Y, MaxHeight)
			end

			if Snap then
				if Ratio or SignX ~= 0 then
					local Width = MathRound((StartSize.X.Offset + (ClampedAbsWidth - StartAbsSize.X) / SizeScale) / Snap) * Snap
					ClampedAbsWidth = StartAbsSize.X + (Width - StartSize.X.Offset) * SizeScale
					ClampedAbsWidth = if Ratio then SafeClamp(ClampedAbsWidth, MathMax(Min.X, Min.Y * Ratio), MathMin(MaxWidth, MaxHeight * Ratio)) else SafeClamp(ClampedAbsWidth, Min.X, MaxWidth)
				end

				if Ratio then
					ClampedAbsHeight = ClampedAbsWidth / Ratio
				elseif SignY ~= 0 then
					local Height = MathRound((StartSize.Y.Offset + (ClampedAbsHeight - StartAbsSize.Y) / SizeScale) / Snap) * Snap
					ClampedAbsHeight = SafeClamp(StartAbsSize.Y + (Height - StartSize.Y.Offset) * SizeScale, Min.Y, MaxHeight)
				end
			end

			if Sin ~= 0 then
				local Center = StartAbsPos + StartAbsSize / 2
				local Fraction = 1

				for CornerX = -1, 1, 2 do
					for CornerY = -1, 1, 2 do
						local FromX = CornerX * StartAbsSize.X / 2
						local FromY = CornerY * StartAbsSize.Y / 2
						local ToX = (SignX * (ClampedAbsWidth - StartAbsSize.X) + CornerX * ClampedAbsWidth) / 2
						local ToY = (SignY * (ClampedAbsHeight - StartAbsSize.Y) + CornerY * ClampedAbsHeight) / 2
						local From = Center + Vector2New(FromX * Cos - FromY * Sin, FromX * Sin + FromY * Cos)
						local To = Center + Vector2New(ToX * Cos - ToY * Sin, ToX * Sin + ToY * Cos)

						for _, Side in { { From.X, To.X, BoundRight }, { -From.X, -To.X, -BoundLeft }, { From.Y, To.Y, BoundBottom }, { -From.Y, -To.Y, -BoundTop } } do
							local Limit = MathMax(Side[3], Side[1])

							if Side[2] > Limit then
								Fraction = MathMin(Fraction, (Limit - Side[1]) / (Side[2] - Side[1]))
							end
						end
					end
				end

				ClampedAbsWidth = StartAbsSize.X + (ClampedAbsWidth - StartAbsSize.X) * Fraction
				ClampedAbsHeight = StartAbsSize.Y + (ClampedAbsHeight - StartAbsSize.Y) * Fraction
			end

			local AbsDeltaX = ClampedAbsWidth - StartAbsSize.X
			local AbsDeltaY = ClampedAbsHeight - StartAbsSize.Y

			Main.Size = UDim2New(
				StartSize.X.Scale,
				StartSize.X.Offset + AbsDeltaX / SizeScale,
				StartSize.Y.Scale,
				StartSize.Y.Offset + AbsDeltaY / SizeScale
			)

			local Anchor = Main.AnchorPoint
			local ShiftX = SignX * AbsDeltaX / 2
			local ShiftY = SignY * AbsDeltaY / 2

			Main.Position = UDim2New(
				StartPos.X.Scale,
				StartPos.X.Offset + (ShiftX * Cos - ShiftY * Sin + (Anchor.X - 0.5) * AbsDeltaX) / AncestorScale,
				StartPos.Y.Scale,
				StartPos.Y.Offset + (ShiftX * Sin + ShiftY * Cos + (Anchor.Y - 0.5) * AbsDeltaY) / AncestorScale
			)
		end
	end

	local function Cancel()
		Unhook(OnMove, OnEnd, Cancel)
		ActiveInput = nil
		DragInput = nil

		if Resizing then
			Resizing = false
			if Fn then Fn(false, Main.Size) end
		end
	end

	Conn[1] = Handle.InputBegan:Connect(function(Input)
		if Resizing or Locked or not IsPress(Input, Config.Button) then return end
		if not Allows(Config.CanBegin, Input.Position) then return end

		Resizing = true
		ActiveInput = Input
		Hook(OnMove, OnEnd, Cancel)
		DragStart = Input.Position
		StartSize = Main.Size
		StartPos = Main.Position
		StartAbsSize = Main.AbsoluteSize
		StartAbsPos = Main.AbsolutePosition

		local Angle = if Config.RespectRotation then math.rad(Main.AbsoluteRotation) else 0
		Cos, Sin = math.cos(Angle), math.sin(Angle)

		BoundLeft, BoundTop, BoundRight, BoundBottom = GetBounds(Bounds)

		Ratio = if AspectRatio == true then (if StartAbsSize.X > 0 and StartAbsSize.Y > 0 then StartAbsSize.X / StartAbsSize.Y else 1) else AspectRatio

		AncestorScale = GetAncestorScale(Main.Parent)

		local OwnScale = Main:FindFirstChildOfClass("UIScale")
		SizeScale = AncestorScale * (if OwnScale and OwnScale.Scale ~= 0 then OwnScale.Scale else 1)

		if Fn then Fn(true, Main.Size) end
	end)

	function OnEnd(Input)
		if Input == ActiveInput then
			Cancel()
		end
	end

	function Self:SetLocked(Value)
		Locked = Value

		if Value then
			Cancel()
		end
	end

	function Self:Disconnect()
		DisconnectAll(Conn)
		Cancel()
	end

	Self.Cancel = Cancel

	return Bind(Self, Conn, Main, Handle)
end

function UIGesture:MakeSwipeable(Main, Handle, Callback, Threshold, MaxTime, Direction, Config)
	Main, Handle = Setup("Swipeable", Main, Handle)

	Threshold = Threshold or 50
	MaxTime = MaxTime or 0.5

	local Button = Config and Config.Button

	local Swiping = false
	local Locked = false
	local ActiveInput, StartPos, StartTime

	local OnEnd

	local Conn = {}
	local Self = {}

	local function Cancel()
		Swiping = false
		ActiveInput = nil
		Unhook(nil, OnEnd, Cancel)
	end

	Conn[1] = Handle.InputBegan:Connect(function(Input)
		if Swiping or Locked or not IsPress(Input, Button) then return end
		if not Allows(Config and Config.CanBegin, Input.Position) then return end

		Swiping = true
		ActiveInput = Input
		Hook(nil, OnEnd, Cancel)
		StartPos = Input.Position
		StartTime = OsClock()
	end)

	function OnEnd(Input)
		if Input ~= ActiveInput then return end

		Cancel()

		local Elapsed = OsClock() - StartTime
		if Elapsed <= MaxTime then
			local Delta = Input.Position - StartPos

			if Delta.Magnitude >= Threshold then
				local Heading
				if MathAbs(Delta.X) > MathAbs(Delta.Y) then
					Heading = Delta.X > 0 and "Right" or "Left"
				else
					Heading = Delta.Y > 0 and "Down" or "Up"
				end

				if not Direction or Direction == Heading or (type(Direction) == "table" and table.find(Direction, Heading)) then
					if Callback then Callback(Heading, Delta.Magnitude) end
				end
			end
		end
	end

	function Self:SetLocked(Value)
		Locked = Value

		if Value then
			Cancel()
		end
	end

	function Self:Disconnect()
		DisconnectAll(Conn)
		Cancel()
	end

	Self.Cancel = Cancel

	return Bind(Self, Conn, Main, Handle)
end

function UIGesture:MakeRotatable(Main, Handle, Fn, Config)
	Main, Handle = Setup("Rotatable", Main, Handle)

	Config = Config or {}

	local MinAngle = Config.MinAngle or -math.huge
	local MaxAngle = Config.MaxAngle or math.huge
	local Step = Config.Step

	local Rotating = false
	local Locked = false
	local ActiveInput, DragInput, LastAngle, TotalRotation

	local OnEnd

	local Conn = {}
	local Self = {}

	local function GetAngle(InputPosition)
		local Center = Main.AbsolutePosition + Main.AbsoluteSize / 2
		local Delta = Vector2New(InputPosition.X, InputPosition.Y) - Center
		return MathDeg(MathAtan2(Delta.Y, Delta.X))
	end

	local function OnMove(Input)
		if IsDragMovement(Input, ActiveInput) then
			DragInput = Input
		end

		if Rotating and Input == DragInput then
			local CurrentAngle = GetAngle(Input.Position)

			TotalRotation = SafeClamp(TotalRotation + (CurrentAngle - LastAngle + 180) % 360 - 180, MinAngle, MaxAngle)
			LastAngle = CurrentAngle

			Main.Rotation = SafeClamp(if Step then MathRound(TotalRotation / Step) * Step else TotalRotation, MinAngle, MaxAngle)
		end
	end

	local function Cancel()
		Unhook(OnMove, OnEnd, Cancel)
		ActiveInput = nil
		DragInput = nil

		if Rotating then
			Rotating = false
			if Fn then Fn(false, Main.Rotation) end
		end
	end

	Conn[1] = Handle.InputBegan:Connect(function(Input)
		if Rotating or Locked or not IsPress(Input, Config.Button) then return end
		if not Allows(Config.CanBegin, Input.Position) then return end

		Rotating = true
		ActiveInput = Input
		Hook(OnMove, OnEnd, Cancel)
		LastAngle = GetAngle(Input.Position)
		TotalRotation = Main.Rotation

		if Fn then Fn(true, Main.Rotation) end
	end)

	function OnEnd(Input)
		if Input == ActiveInput then
			Cancel()
		end
	end

	function Self:SetLocked(Value)
		Locked = Value

		if Value then
			Cancel()
		end
	end

	function Self:Disconnect()
		DisconnectAll(Conn)
		Cancel()
	end

	function Self:SetAngle(Angle)
		TotalRotation = SafeClamp(Angle, MinAngle, MaxAngle)
		Main.Rotation = SafeClamp(if Step then MathRound(TotalRotation / Step) * Step else TotalRotation, MinAngle, MaxAngle)
	end

	function Self:GetAngle()
		return Main.Rotation
	end

	Self.Cancel = Cancel

	return Bind(Self, Conn, Main, Handle)
end

function UIGesture:MakeZoomable(Main, Handle, MinZoom, MaxZoom, ZoomStep, Fn, Config)
	assert(Main, "MakeZoomable: needs a GuiObject to scale")
	assert(Handle, "MakeZoomable: needs a Handle GuiObject")

	Handle.Active = true

	MinZoom = MinZoom or 0.3
	MaxZoom = MaxZoom or 1
	ZoomStep = ZoomStep or 0.1

	Config = Config or {}

	local ZoomToPointer = Config.ZoomToPointer
	local Wheel = if Config.Wheel == nil then true else Config.Wheel
	local Pinch = if Config.Pinch == nil then true else Config.Pinch

	local KeepInView = Config.KeepInView
	local Overscroll = Config.Overscroll
	local Rotate = Config.Rotate

	local ContentScale = Main:FindFirstChildOfClass("UIScale")
	if not ContentScale then
		ContentScale = Instance.new("UIScale")
		ContentScale.Parent = Main
	end

	local function GetFitScale()
		local CurrentScale = ContentScale.Scale
		if CurrentScale <= 0 then
			CurrentScale = 1
		end

		local BaseContentSize = Main.AbsoluteSize / CurrentScale
		if BaseContentSize.X <= 0 or BaseContentSize.Y <= 0 then
			return 1
		end

		return MathMin(
			Handle.AbsoluteSize.X / BaseContentSize.X,
			Handle.AbsoluteSize.Y / BaseContentSize.Y
		)
	end

	local InitialScale = ContentScale.Scale
	local InitialPosition = Main.Position
	local ZoomConn
	local CachedFit, CachedParentScale, CachedCenter

	local Pinching = false
	local Locked = false
	local Touches = {}
	local StartDistance, StartScale, StartAbsSize, StartPos, StartAbsPos, StartMid
	local StartRotation, LastAngle, Turn, LastPivot

	local OnEnd, OnFocus

	local Conn = {}
	local Self = {}

	local function Refresh()
		CachedFit = GetFitScale()
		CachedParentScale = GetAncestorScale(Main.Parent)
		CachedCenter = Handle.AbsolutePosition + Handle.AbsoluteSize / 2
	end

	local function ClampScale(Value)
		return SafeClamp(Value, CachedFit / (if MaxZoom > 0 then MaxZoom else 1), CachedFit / (if MinZoom > 0 then MinZoom else 1))
	end

	local function ApplyZoom(TargetScale, BaseScale, BaseAbsSize, BasePos, BaseAbsPos, FromPoint, ToPoint, Raw, Angle)
		local ClampedScale = if Raw then TargetScale else ClampScale(TargetScale)

		if BaseScale <= 0 or BaseAbsSize.X <= 0 or BaseAbsSize.Y <= 0 then
			ContentScale.Scale = ClampedScale
			return
		end

		FromPoint = FromPoint or CachedCenter
		ToPoint = ToPoint or CachedCenter
		local NewAbsSize = BaseAbsSize * (ClampedScale / BaseScale)

		local FractionX = (FromPoint.X - BaseAbsPos.X) / BaseAbsSize.X
		local FractionY = (FromPoint.Y - BaseAbsPos.Y) / BaseAbsSize.Y

		local DesiredAbsX = ToPoint.X - FractionX * NewAbsSize.X
		local DesiredAbsY = ToPoint.Y - FractionY * NewAbsSize.Y

		if Angle then
			local X = DesiredAbsX + NewAbsSize.X / 2 - ToPoint.X
			local Y = DesiredAbsY + NewAbsSize.Y / 2 - ToPoint.Y
			local Cos, Sin = math.cos(math.rad(Angle)), math.sin(math.rad(Angle))

			DesiredAbsX = ToPoint.X + X * Cos - Y * Sin - NewAbsSize.X / 2
			DesiredAbsY = ToPoint.Y + X * Sin + Y * Cos - NewAbsSize.Y / 2
		end

		if KeepInView then
			local Position, Size = Handle.AbsolutePosition, Handle.AbsoluteSize
			local EndX = Position.X + Size.X - NewAbsSize.X
			local EndY = Position.Y + Size.Y - NewAbsSize.Y

			DesiredAbsX = MathClamp(DesiredAbsX, MathMin(Position.X, EndX), MathMax(Position.X, EndX))
			DesiredAbsY = MathClamp(DesiredAbsY, MathMin(Position.Y, EndY), MathMax(Position.Y, EndY))
		end

		local Anchor = Main.AnchorPoint
		local SizeDelta = NewAbsSize - BaseAbsSize

		Main.Position = UDim2New(
			BasePos.X.Scale,
			BasePos.X.Offset + (DesiredAbsX - BaseAbsPos.X + Anchor.X * SizeDelta.X) / CachedParentScale,
			BasePos.Y.Scale,
			BasePos.Y.Offset + (DesiredAbsY - BaseAbsPos.Y + Anchor.Y * SizeDelta.Y) / CachedParentScale
		)

		ContentScale.Scale = ClampedScale
	end

	local function StopZoomAnimation()
		if ZoomConn then
			ZoomConn:Disconnect()
			ZoomConn = nil
		end
	end

	local function RunAnimation(Duration, Step)
		StopZoomAnimation()

		if not Duration or Duration <= 0 then
			Step(1)
			return
		end

		local StartTime = OsClock()

		ZoomConn = RunService.PreRender:Connect(function()
			local Alpha = MathMin((OsClock() - StartTime) / Duration, 1)

			Step(1 - (1 - Alpha) ^ 2)

			if Alpha == 1 then
				StopZoomAnimation()
			end
		end)
	end

	local function ZoomToScale(TargetScale, Pivot, Duration, Raw)
		Refresh()

		local BaseScale = ContentScale.Scale
		local BaseAbsSize = Main.AbsoluteSize
		local BasePos = Main.Position
		local BaseAbsPos = Main.AbsolutePosition
		local ClampedTarget = ClampScale(TargetScale)

		RunAnimation(Duration, function(Eased)
			ApplyZoom(BaseScale + (ClampedTarget - BaseScale) * Eased, BaseScale, BaseAbsSize, BasePos, BaseAbsPos, Pivot, Pivot, Raw)
		end)
	end

	local function OnMove(Input)
		if not Pinching or (Input ~= Touches[1] and Input ~= Touches[2]) then return end

		local CurrentDistance = (Touches[1].Position - Touches[2].Position).Magnitude
		local Factor = CurrentDistance / MathMax(StartDistance, 1)

		local Target = StartScale * Factor
		LastPivot = StartMid and GetMid(Touches)

		if Overscroll then
			local Limit = ClampScale(Target)

			if Target > Limit then
				local Excess = Target / Limit - 1
				Target = Limit * (1 + Excess * Overscroll / (Excess + Overscroll))
			elseif Target < Limit and Target > 0 then
				local Excess = Limit / Target - 1
				Target = Limit / (1 + Excess * Overscroll / (Excess + Overscroll))
			end
		end

		if Rotate then
			local Difference = Touches[2].Position - Touches[1].Position
			local Angle = MathDeg(MathAtan2(Difference.Y, Difference.X))

			Turn += (Angle - LastAngle + 180) % 360 - 180
			LastAngle = Angle
			Main.Rotation = StartRotation + Turn
		end

		ApplyZoom(Target, StartScale, StartAbsSize, StartPos, StartAbsPos, StartMid, LastPivot, Overscroll ~= nil, if Rotate and StartMid then Turn else nil)
	end

	local function Bounce(Duration)
		if Overscroll then
			Refresh()

			if MathAbs(ClampScale(ContentScale.Scale) - ContentScale.Scale) > 0.0001 then
				ZoomToScale(ContentScale.Scale, LastPivot, Duration, true)
			end
		end
	end

	local function Cancel()
		if Pinching then
			Pinching = false
			Detach(MoveHub, OnMove)
			Bounce()
			if Fn then Fn(false, Self:GetScale()) end
		end
	end

	if Pinch then
		TableInsert(Conn, Handle.InputBegan:Connect(function(Input)
			if Locked or not AddTouch(Touches, Input, OnEnd, OnFocus) then return end
			if not Allows(Config.CanBegin, GetMid(Touches)) then return end

			StopZoomAnimation()
			Refresh()

			Pinching = true
			Attach(MoveHub, OnMove)
			StartDistance = (Touches[1].Position - Touches[2].Position).Magnitude
			StartScale = ContentScale.Scale
			StartAbsSize = Main.AbsoluteSize
			StartPos = Main.Position
			StartAbsPos = Main.AbsolutePosition
			StartMid = if ZoomToPointer then GetMid(Touches) else nil

			local Difference = Touches[2].Position - Touches[1].Position
			LastAngle = MathDeg(MathAtan2(Difference.Y, Difference.X))
			StartRotation = Main.Rotation
			Turn = 0
			LastPivot = StartMid

			if Fn then Fn(true, Self:GetScale()) end
		end))
	end

	function OnEnd(Input)
		if not RemoveTouch(Touches, Input, OnEnd, OnFocus) or not Pinching then return end

		Pinching = false
		Detach(MoveHub, OnMove)
		Bounce(0.2)

		if Fn then Fn(false, Self:GetScale()) end
	end

	if Wheel then
		TableInsert(Conn, Handle.InputChanged:Connect(function(Input)
			if Locked or Input.UserInputType ~= Enum.UserInputType.MouseWheel then return end
			if not Allows(Config.CanBegin, UserInputService:GetMouseLocation() - GuiService:GetGuiInset()) then return end

			StopZoomAnimation()
			Refresh()

			local Heading = Input.Position.Z
			local Factor = 1 + (Heading * ZoomStep)

			local Pointer = if ZoomToPointer then UserInputService:GetMouseLocation() - GuiService:GetGuiInset() else nil

			ApplyZoom(ContentScale.Scale * Factor, ContentScale.Scale, Main.AbsoluteSize, Main.Position, Main.AbsolutePosition, Pointer, Pointer)
		end))
	end

	function OnFocus()
		ClearTouches(Touches, OnEnd, OnFocus)
		Cancel()
	end

	function Self:SetLocked(Value)
		Locked = Value

		if Value then
			Cancel()
		end
	end

	local ScaleListeners = {}

	TableInsert(Conn, ContentScale:GetPropertyChangedSignal("Scale"):Connect(function()
		if next(ScaleListeners) then Dispatch(ScaleListeners, Self:GetScale()) end
	end))

	function Self:OnScaleChanged(Callback)
		return Listen(ScaleListeners, Callback)
	end

	function Self:ZoomTo(Zoom, Pivot, Duration)
		ZoomToScale(GetFitScale() / Zoom, Pivot, Duration)
	end

	function Self:ZoomIn(Pivot, Duration)
		ZoomToScale(ContentScale.Scale * (1 + ZoomStep), Pivot, Duration)
	end

	function Self:ZoomOut(Pivot, Duration)
		ZoomToScale(ContentScale.Scale * (1 - ZoomStep), Pivot, Duration)
	end

	function Self:Fit(Duration)
		Refresh()

		local BaseScale = ContentScale.Scale
		local BaseAbsSize = Main.AbsoluteSize
		local BasePos = Main.Position
		local BaseAbsPos = Main.AbsolutePosition
		local FromPoint = BaseAbsPos + BaseAbsSize / 2

		RunAnimation(Duration, function(Eased)
			ApplyZoom(BaseScale + (CachedFit - BaseScale) * Eased, BaseScale, BaseAbsSize, BasePos, BaseAbsPos, FromPoint, FromPoint:Lerp(CachedCenter, Eased))
		end)
	end

	function Self:Reset(Duration)
		local BaseScale = ContentScale.Scale
		local BasePos = Main.Position

		RunAnimation(Duration, function(Eased)
			ContentScale.Scale = BaseScale + (InitialScale - BaseScale) * Eased
			Main.Position = BasePos:Lerp(InitialPosition, Eased)
		end)
	end

	function Self:GetScale()
		return GetFitScale() / ContentScale.Scale
	end

	function Self:GetRange()
		return (if MinZoom > 0 then MinZoom else 1), (if MaxZoom > 0 then MaxZoom else 1)
	end

	function Self:Disconnect()
		DisconnectAll(Conn)
		StopZoomAnimation()
		ClearTouches(Touches, OnEnd, OnFocus)
		Cancel()
	end

	function Self:SetRange(Min, Max, Duration)
		MinZoom = Min or MinZoom
		MaxZoom = Max or MaxZoom
		ZoomToScale(ContentScale.Scale, nil, Duration)
	end

	function Self:Cancel()
		StopZoomAnimation()
		OnFocus()
	end

	return Bind(Self, Conn, Main, Handle)
end

function UIGesture:MakePannable(Main, Handle, Fn, Config)
	Main, Handle = Setup("Pannable", Main, Handle)

	Config = Config or {}

	local Radius = Config.Radius
	local ReturnToCenter = Config.ReturnToCenter
	local LockAxis = Config.LockAxis
	local Momentum = Config.Momentum
	local Friction = Config.Friction or 4
	local PanButton = Config.PanButton or Enum.UserInputType.MouseButton1
	local MoveMain = if Config.MoveMain == nil then true else Config.MoveMain
	local Normalization = Config.Normalization
	local ClickToJump = Config.ClickToJump or false
	local ReturnSpeed = Config.ReturnSpeed
	local Overscroll = Config.Overscroll
	local ActivationAxis = Config.ActivationAxis
	local Snap = Config.Snap
	local Threshold = Config.Threshold or (if ActivationAxis then 8 else 0)

	assert(not (type(Radius) == "table" and not LockAxis), "MakePannable: Radius table (Min/Max) requires LockAxis to be set")
	assert(not (Snap and not LockAxis), "MakePannable: Snap requires LockAxis to be set")
	assert(Friction > 0, "MakePannable: Friction must be greater than 0")

	local function AssertSnap(Value)
		assert(not Value or (type(Value) == "table" and #Value > 0) or (type(Value) == "number" and Value > 0), "MakePannable: Snap must be a positive number or a non-empty table")
	end

	AssertSnap(Snap)

	local Panning = false
	local Pending = false
	local Locked = false
	local Interrupted = false
	local ActiveInput, DragInput, DragStart
	local BasePos = Main.Position
	local CurrentOffset, DragStartOffset = Vector2.zero, Vector2.zero
	local LastOffset, LastSampleTime, Velocity = Vector2.zero, 0, Vector2.zero
	local MomentumConn
	local PanScale

	local OnEnd, Release

	local Conn = {}
	local Self = {}

	local function ApplyPan(Offset, Silent)
		if MoveMain then
			Main.Position = UDim2New(
				BasePos.X.Scale,
				BasePos.X.Offset + Offset.X,
				BasePos.Y.Scale,
				BasePos.Y.Offset + Offset.Y
			)
		end

		if not Silent then
			if Fn then Fn(Offset, Offset.Magnitude, Panning) end
		end
	end

	local function GetScale()
		return GetAncestorScale(if MoveMain then Main.Parent else Main)
	end

	local function ClampOffset(Offset)
		if LockAxis == "X" or LockAxis == "Y" then
			local Value = if LockAxis == "X" then Offset.X else Offset.Y
			local HandleSize = (if LockAxis == "X" then Handle.AbsoluteSize.X else Handle.AbsoluteSize.Y) / PanScale
			local Min, Max = -math.huge, math.huge

			if type(Radius) == "table" then
				if Normalization then
					Min, Max = Radius[1] + HandleSize / 2, Radius[2] - HandleSize / 2
				else
					Min, Max = Radius[1], Radius[2]
				end
			elseif Radius then
				local Limit = if typeof(Radius) == "Vector2" then (if LockAxis == "X" then Radius.X else Radius.Y) else Radius

				if Normalization then
					local Effective = MathMax((Limit - HandleSize) / 2, 0)
					Min, Max = -Effective, Effective
				else
					Min, Max = -Limit, Limit
				end
			end

			Value = SafeClamp(Value, Min, Max)

			return if LockAxis == "X" then Vector2New(Value, 0) else Vector2New(0, Value)
		end

		if typeof(Radius) == "Vector2" then
			if Normalization then
				local EffectiveX = MathMax((Radius.X - Handle.AbsoluteSize.X / PanScale) / 2, 0)
				local EffectiveY = MathMax((Radius.Y - Handle.AbsoluteSize.Y / PanScale) / 2, 0)

				return Vector2New(
					MathClamp(Offset.X, -EffectiveX, EffectiveX),
					MathClamp(Offset.Y, -EffectiveY, EffectiveY)
				)
			end

			return Vector2New(
				MathClamp(Offset.X, -Radius.X, Radius.X),
				MathClamp(Offset.Y, -Radius.Y, Radius.Y)
			)
		end

		if Radius then
			if Normalization then
				local EffectiveRadius = MathMax((Radius - Handle.AbsoluteSize.X / PanScale) / 2, 0)
				if Offset.Magnitude > EffectiveRadius then
					Offset = Offset.Unit * EffectiveRadius
				end
			elseif Offset.Magnitude > Radius then
				Offset = Offset.Unit * Radius
			end
		end

		return Offset
	end

	local function StopMomentum()
		if MomentumConn then
			MomentumConn:Disconnect()
			MomentumConn = nil
		end
	end

	local function Glide(Target, Speed, Programmatic)
		StopMomentum()

		if not Speed then
			CurrentOffset = Target
			ApplyPan(Target)

			if Fn then Fn(Target, Target.Magnitude, false, true) end
			return
		end

		local Offset = CurrentOffset

		MomentumConn = RunService.PreRender:Connect(function(DeltaTime)
			Offset = Target + (Offset - Target) * MathExp(-Speed * DeltaTime)

			local Done = (Offset - Target).Magnitude < 0.5
			if Done then
				StopMomentum()
				Offset = Target
			end

			CurrentOffset = Offset
			ApplyPan(Offset)

			if Done and not Programmatic then
				if Fn then Fn(Offset, Offset.Magnitude, false, true) end
			end
		end)
	end

	local function Settle()
		if ReturnToCenter then
			Glide(Vector2.zero, ReturnSpeed, false)
		else
			if Fn then Fn(CurrentOffset, CurrentOffset.Magnitude, false, true) end
		end
	end

	local function Begin(Position)
		StopMomentum()
		PanScale = GetScale()
		Panning = true
		Interrupted = false
		DragStart = Position
		DragStartOffset = CurrentOffset
		LastOffset = CurrentOffset
		LastSampleTime = OsClock()
		Velocity = Vector2.zero

		if Fn then Fn(CurrentOffset, CurrentOffset.Magnitude, true) end

		if ClickToJump then
			local ZeroAbsolutePos = if MoveMain then Main.AbsolutePosition + Main.AbsoluteSize / 2 - CurrentOffset * PanScale else Main.AbsolutePosition
			local JumpOffset = ClampOffset((Vector2New(Position.X, Position.Y) - ZeroAbsolutePos) / PanScale)

			DragStartOffset = JumpOffset
			LastOffset = JumpOffset
			CurrentOffset = JumpOffset
			ApplyPan(JumpOffset)
		end
	end

	local function Finish()
		PanScale = GetScale()

		local Bound = ClampOffset(CurrentOffset)

		if Snap then
			local Landing = if LockAxis == "X" then CurrentOffset.X + Velocity.X / Friction else CurrentOffset.Y + Velocity.Y / Friction
			local Target

			if type(Snap) == "table" then
				for _, Point in Snap do
					if not Target or MathAbs(Point - Landing) < MathAbs(Target - Landing) then
						Target = Point
					end
				end
			else
				Target = MathRound(Landing / Snap) * Snap
			end

			Glide(ClampOffset(if LockAxis == "X" then Vector2New(Target, 0) else Vector2New(0, Target)), ReturnSpeed or 12, false)
		elseif Overscroll and Bound ~= CurrentOffset then
			Glide(if ReturnToCenter then Vector2.zero else Bound, ReturnSpeed or 12, false)
		elseif Momentum then
			StopMomentum()

			local MomentumVelocity = Velocity
			local Offset = CurrentOffset

			MomentumConn = RunService.PreRender:Connect(function(DeltaTime)
				local Limit = ClampOffset(Offset)
				local Excess = Offset - Limit

				if Overscroll and Excess.Magnitude > 0 then
					DeltaTime = MathMin(DeltaTime, 1 / 30)
					MomentumVelocity = MomentumVelocity + (-Excess * 100 - MomentumVelocity * 20) * DeltaTime

					if MomentumVelocity.Magnitude < 1 and Excess.Magnitude < 0.5 then
						StopMomentum()
						Offset = Limit
						CurrentOffset = Offset
						ApplyPan(Offset)
						Settle()
						return
					end

					Offset = Offset + MomentumVelocity * DeltaTime
					Limit = ClampOffset(Offset)
					Excess = Offset - Limit

					if Excess.Magnitude > Overscroll then
						Offset = Limit + Excess.Unit * Overscroll
					end
				else
					MomentumVelocity = MomentumVelocity * MathExp(-Friction * DeltaTime)

					if MomentumVelocity.Magnitude < 1 then
						StopMomentum()
						Settle()
						return
					end

					local Raw = Offset + MomentumVelocity * DeltaTime
					Offset = if Overscroll then Raw else ClampOffset(Raw)

					local Blocked = Raw - Offset
					if Blocked.Magnitude > 0.001 then
						MomentumVelocity -= Blocked.Unit * MomentumVelocity:Dot(Blocked.Unit)
					end
				end

				CurrentOffset = Offset
				ApplyPan(Offset)
			end)
		else
			Settle()
		end
	end

	local function Resume()
		if Interrupted then
			Interrupted = false
			Velocity = Vector2.zero
			Finish()
		end
	end

	local function OnMove(Input)
		if IsDragMovement(Input, ActiveInput) then
			DragInput = Input
		end

		if Pending and Input == DragInput then
			local Delta = Input.Position - DragStart

			if Delta.Magnitude >= Threshold then
				Pending = false

				if ActivationAxis and MathAbs(if ActivationAxis == "X" then Delta.Y else Delta.X) > MathAbs(if ActivationAxis == "X" then Delta.X else Delta.Y) then
					Unhook(OnMove, OnEnd, Release)
					ActiveInput = nil
					DragInput = nil
					Resume()
				else
					Begin(Input.Position)
				end
			end

			return
		end

		if Panning and Input == DragInput then
			local Delta = Input.Position - DragStart
			local Raw = DragStartOffset + Vector2New(Delta.X, Delta.Y) / PanScale

			if LockAxis then
				Raw = if LockAxis == "X" then Vector2New(Raw.X, 0) else Vector2New(0, Raw.Y)
			end
			local Offset = ClampOffset(Raw)

			if Overscroll then
				local Excess = Raw - Offset
				if Excess.Magnitude > 0 then
					Offset = Offset + Excess.Unit * (Excess.Magnitude * Overscroll / (Excess.Magnitude + Overscroll))
				end
			end

			local Now = OsClock()
			local DeltaTime = Now - LastSampleTime
			if DeltaTime > 0 then
				Velocity = (Offset - LastOffset) / DeltaTime
			end
			LastOffset = Offset
			LastSampleTime = Now
			CurrentOffset = Offset

			ApplyPan(Offset)
		end
	end

	function Release(Ended)
		Unhook(OnMove, OnEnd, Release)

		if Pending then
			Pending = false

			if not (ClickToJump and Ended) then
				ActiveInput = nil
				DragInput = nil
				Resume()
				return
			end

			Begin(DragStart)
		end

		Panning = false
		ActiveInput = nil
		DragInput = nil

		if OsClock() - LastSampleTime > 0.1 then
			Velocity = Vector2.zero
		end

		if Fn then Fn(CurrentOffset, CurrentOffset.Magnitude, false, nil, Velocity) end

		Finish()
	end

	Conn[1] = Handle.InputBegan:Connect(function(Input)
		if Locked or Panning or Pending or not IsPress(Input, PanButton) then return end
		if not Allows(Config.CanBegin, Input.Position) then return end

		Interrupted = MomentumConn ~= nil
		StopMomentum()

		ActiveInput = Input
		Hook(OnMove, OnEnd, Release)
		DragStart = Input.Position

		if Threshold == 0 and not ActivationAxis then
			Begin(Input.Position)
		else
			Pending = true
		end
	end)

	function OnEnd(Input)
		if Input == ActiveInput then
			Release(true)
		end
	end

	Conn[2] = Main:GetPropertyChangedSignal("Position"):Connect(function()
		BasePos = UDim2New(
			Main.Position.X.Scale,
			Main.Position.X.Offset - CurrentOffset.X,
			Main.Position.Y.Scale,
			Main.Position.Y.Offset - CurrentOffset.Y
		)
	end)

	function Self:SetOffset(Offset, Animate)
		PanScale = GetScale()

		local Target = ClampOffset(Offset)
		Interrupted = false

		if Animate and not Panning then
			Glide(Target, ReturnSpeed or 12, true)
			return
		end

		StopMomentum()
		CurrentOffset = Target
		LastOffset = Target
		Velocity = Vector2.zero

		if Panning then
			DragStart = (DragInput or ActiveInput).Position
			DragStartOffset = Target
		end

		ApplyPan(Target, true)
	end

	function Self:GetOffset()
		return CurrentOffset
	end

	function Self:SetSnap(Value)
		assert(not (Value and not LockAxis), "MakePannable: Snap requires LockAxis to be set")
		AssertSnap(Value)

		Snap = Value
	end

	function Self:SetRadius(Value)
		assert(not (type(Value) == "table" and not LockAxis), "MakePannable: Radius table (Min/Max) requires LockAxis to be set")

		Radius = Value
		local Moving = MomentumConn ~= nil
		Self:SetOffset(CurrentOffset)

		if Moving then
			Settle()
		end
	end

	function Self:SetLocked(Value)
		Locked = Value

		if not Value then return end

		StopMomentum()
		Unhook(OnMove, OnEnd, Release)
		Pending = false
		ActiveInput = nil
		DragInput = nil

		local Changed = Panning
		Panning = false

		if Overscroll then
			PanScale = GetScale()

			local Bound = ClampOffset(CurrentOffset)
			if Bound ~= CurrentOffset then
				Changed = true
				CurrentOffset = Bound
				ApplyPan(Bound, true)
			end
		end

		if Changed then
			if Fn then Fn(CurrentOffset, CurrentOffset.Magnitude, false) end
		end
	end

	function Self:Disconnect()
		DisconnectAll(Conn)
		Self:SetLocked(true)
	end

	function Self:Cancel()
		local WasLocked = Locked
		Self:SetLocked(true)
		Locked = WasLocked
	end

	return Bind(Self, Conn, Main, Handle)
end

function UIGesture:MakeHoverable(Main, Handle, Callback, Config)
	Main, Handle = Setup("Hoverable", Main, Handle)
	assert(Callback, "MakeHoverable: needs a Callback")

	local Delay = Config and Config.Delay

	local Hovering = false
	local HoverId = 0
	local Inside = false
	local Locked = false

	local OnFocus

	local Conn = {}
	local Self = {}

	local function Enter()
		HoverId += 1

		if not Allows(Config and Config.CanBegin, UserInputService:GetMouseLocation() - GuiService:GetGuiInset()) then return end

		if not Delay then
			Hovering = true
			Callback(true)
			return
		end

		local Id = HoverId

		task.delay(Delay, function()
			if HoverId == Id and not Hovering then
				Hovering = true
				Callback(true)
			end
		end)
	end

	local function Leave()
		HoverId += 1

		if not Hovering then return end

		Hovering = false
		Callback(false)
	end

	Conn[1] = Handle.MouseEnter:Connect(function()
		Inside = true
		Attach(FocusHub, OnFocus)

		if Locked then return end

		Enter()
	end)

	Conn[2] = Handle.MouseLeave:Connect(function()
		Inside = false
		Leave()
		Detach(FocusHub, OnFocus)
	end)

	function OnFocus()
		Inside = false
		Leave()
		Detach(FocusHub, OnFocus)
	end

	function Self:SetLocked(Value)
		Locked = Value

		if Value then
			Leave()
		elseif Inside and not Hovering then
			Enter()
		end
	end

	function Self:Disconnect()
		DisconnectAll(Conn)
		Inside = false
		Leave()
		Detach(FocusHub, OnFocus)
	end

	Self.Cancel = Leave

	return Bind(Self, Conn, Main, Handle)
end

function UIGesture:MakeLongPressable(Main, Handle, Callback, Config)
	Main, Handle = Setup("LongPressable", Main, Handle)
	assert(Callback, "MakeLongPressable: needs a Callback")

	Config = Config or {}

	local HoldTime = Config.HoldTime or 0.5
	local MoveTolerance = Config.MoveTolerance or 10
	local RepeatInterval = Config.RepeatInterval
	local RepeatTolerance = Config.RepeatTolerance
	local Button = Config.Button

	local Pressing = false
	local Locked = false
	local Count = 0
	local PressId = 0
	local ActiveInput, DragInput, StartPos

	local OnEnd, Cancel

	local Conn = {}
	local Self = {}

	local function GetPosition(Input)
		return Vector2New(Input.Position.X, Input.Position.Y)
	end

	local function OnMove(Input)
		if IsDragMovement(Input, ActiveInput) then
			DragInput = Input
		end

		if not Pressing or Input ~= DragInput then return end

		local Distance = (Input.Position - StartPos).Magnitude

		if Count > 0 then
			if RepeatTolerance and Distance > RepeatTolerance then
				Pressing = false
			end
		elseif Distance > MoveTolerance then
			Pressing = false
			ActiveInput = nil
			DragInput = nil
			Unhook(OnMove, OnEnd, Cancel)

			Callback(0, GetPosition(Input), false, true, false)
		end
	end

	function Cancel()
		if not ActiveInput then return end

		Unhook(OnMove, OnEnd, Cancel)

		local Position = GetPosition(DragInput or ActiveInput)
		local Held = Count > 0

		Pressing = false
		ActiveInput = nil
		DragInput = nil

		Callback(Count, Position, false, not Held, Held)
	end

	Conn[1] = Handle.InputBegan:Connect(function(Input)
		if ActiveInput or Locked or not IsPress(Input, Button) then return end
		if not Allows(Config.CanBegin, Input.Position) then return end

		Pressing = true
		Count = 0
		ActiveInput = Input
		Hook(OnMove, OnEnd, Cancel)
		StartPos = Input.Position
		PressId += 1

		local Id = PressId

		Callback(0, GetPosition(Input), true, false, false)

		Spawn(function()
			task.wait(HoldTime)

			while Pressing and PressId == Id do
				Count += 1

				Callback(Count, GetPosition(DragInput or ActiveInput), false, false, false)

				if not RepeatInterval then
					break
				end

				task.wait(RepeatInterval)
			end
		end)
	end)

	function OnEnd(Input)
		if Input ~= ActiveInput then return end

		Pressing = false
		ActiveInput = nil
		DragInput = nil
		Unhook(OnMove, OnEnd, Cancel)

		Callback(Count, GetPosition(Input), false, false, true)
	end

	function Self:SetLocked(Value)
		Locked = Value

		if Value then
			Cancel()
		end
	end

	function Self:Disconnect()
		DisconnectAll(Conn)
		Cancel()
	end

	Self.Cancel = Cancel

	return Bind(Self, Conn, Main, Handle)
end

function UIGesture:MakeDoubleTappable(Main, Handle, Callback, Config)
	Main, Handle = Setup("DoubleTappable", Main, Handle)
	assert(Callback, "MakeDoubleTappable: needs a Callback")

	Config = Config or {}

	local MaxInterval = Config.MaxInterval or 0.3
	local MaxHoldTime = Config.MaxHoldTime or MaxInterval
	local MaxDistance = Config.MaxDistance or 40
	local MoveTolerance = Config.MoveTolerance or 10
	local MaxTaps = Config.MaxTaps or 2
	local Button = Config.Button

	local Locked = false
	local Interrupted = false
	local TapCount = 0
	local ActiveInput, StartPos, StartTime, LastTapTime, LastTapPos

	local OnEnd, OnFocus

	local Conn = {}
	local Self = {}

	local function Expire(Reason)
		if not LastTapTime then return end

		local Count = TapCount
		LastTapTime = nil
		TapCount = 0

		Callback(LastTapPos, false, true, Count, Reason)
	end

	local function OnMove(Input)
		if IsDragMovement(Input, ActiveInput) and (Input.Position - StartPos).Magnitude > MoveTolerance then
			Interrupted = true
		end
	end

	Conn[1] = Handle.InputBegan:Connect(function(Input)
		if Locked or not IsPress(Input, Button) then return end
		if not Allows(Config.CanBegin, Input.Position) then return end

		if ActiveInput then
			Interrupted = true
			return
		end

		ActiveInput = Input
		Hook(OnMove, OnEnd, OnFocus)
		Interrupted = false
		StartPos = Input.Position
		StartTime = OsClock()
	end)

	function OnEnd(Input)
		if Input ~= ActiveInput then return end
		ActiveInput = nil
		Detach(MoveHub, OnMove)
		Detach(EndHub, OnEnd)

		if Interrupted or OsClock() - StartTime > MaxHoldTime or (Input.Position - StartPos).Magnitude > MoveTolerance then
			Expire("Broken")
			return
		end

		local Position = Vector2New(Input.Position.X, Input.Position.Y)

		if TapCount > 0 and StartTime - LastTapTime <= MaxInterval and (Position - LastTapPos).Magnitude <= MaxDistance then
			TapCount += 1
		else
			Expire("Broken")
			TapCount = 1
		end

		local Count = TapCount

		if Count >= MaxTaps then
			LastTapTime = nil
			TapCount = 0

			Callback(Position, Count == 1, false, Count)
			return
		end

		local TapTime = OsClock()
		LastTapTime = TapTime
		LastTapPos = Position

		Callback(Position, Count == 1, false, Count)

		task.delay(MaxInterval, function()
			if LastTapTime == TapTime and not (ActiveInput and StartTime - TapTime <= MaxInterval) then
				Expire("Timeout")
			end
		end)
	end

	function OnFocus()
		ActiveInput = nil
		Unhook(OnMove, OnEnd, OnFocus)
		Expire("Broken")
	end

	function Self:SetLocked(Value)
		Locked = Value

		if not Value then return end

		ActiveInput = nil
		Unhook(OnMove, OnEnd, OnFocus)
		Expire("Locked")
	end

	function Self:Disconnect()
		DisconnectAll(Conn)
		Self:SetLocked(true)
	end

	Self.Cancel = OnFocus

	return Bind(Self, Conn, Main, Handle)
end

function UIGesture:MakeTwoFingerRotatable(Main, Handle, Fn, Config)
	Main, Handle = Setup("TwoFingerRotatable", Main, Handle)

	Config = Config or {}

	local MinAngle = Config.MinAngle or -math.huge
	local MaxAngle = Config.MaxAngle or math.huge
	local Step = Config.Step

	local Rotating = false
	local Locked = false
	local Touches = {}
	local LastAngle, TotalRotation

	local OnEnd, OnFocus

	local Conn = {}
	local Self = {}

	local function GetAngle()
		local Delta = Touches[2].Position - Touches[1].Position
		return MathDeg(MathAtan2(Delta.Y, Delta.X))
	end

	local function OnMove(Input)
		if not Rotating or (Input ~= Touches[1] and Input ~= Touches[2]) then return end

		local Angle = GetAngle()
		TotalRotation = SafeClamp(TotalRotation + (Angle - LastAngle + 180) % 360 - 180, MinAngle, MaxAngle)
		Main.Rotation = SafeClamp(if Step then MathRound(TotalRotation / Step) * Step else TotalRotation, MinAngle, MaxAngle)
		LastAngle = Angle
	end

	Conn[1] = Handle.InputBegan:Connect(function(Input)
		if Locked or not AddTouch(Touches, Input, OnEnd, OnFocus) then return end
		if not Allows(Config.CanBegin, GetMid(Touches)) then return end

		Rotating = true
		Attach(MoveHub, OnMove)
		LastAngle = GetAngle()
		TotalRotation = Main.Rotation

		if Fn then Fn(true, Main.Rotation) end
	end)

	function OnEnd(Input)
		if not RemoveTouch(Touches, Input, OnEnd, OnFocus) or not Rotating then return end

		Rotating = false
		Detach(MoveHub, OnMove)

		if Fn then Fn(false, Main.Rotation) end
	end

	function OnFocus()
		ClearTouches(Touches, OnEnd, OnFocus)
		local WasLocked = Locked
		Self:SetLocked(true)
		Locked = WasLocked
	end

	function Self:SetLocked(Value)
		Locked = Value

		if Value and Rotating then
			Rotating = false
			Detach(MoveHub, OnMove)

			if Fn then Fn(false, Main.Rotation) end
		end
	end

	function Self:Disconnect()
		DisconnectAll(Conn)
		ClearTouches(Touches, OnEnd, OnFocus)
		Self:SetLocked(true)
	end

	function Self:SetAngle(Angle)
		TotalRotation = SafeClamp(Angle, MinAngle, MaxAngle)
		Main.Rotation = SafeClamp(if Step then MathRound(TotalRotation / Step) * Step else TotalRotation, MinAngle, MaxAngle)
	end

	function Self:GetAngle()
		return Main.Rotation
	end

	Self.Cancel = OnFocus

	return Bind(Self, Conn, Main, Handle)
end

function UIGesture:MakeTwoFingerTappable(Main, Handle, Callback, Config)
	Main, Handle = Setup("TwoFingerTappable", Main, Handle)
	assert(Callback, "MakeTwoFingerTappable: needs a Callback")

	Config = Config or {}

	local MaxHoldTime = Config.MaxHoldTime or 0.3
	local MoveTolerance = Config.MoveTolerance or 10

	local Armed = false
	local Paired = false
	local Locked = false
	local Touches = {}
	local StartTime, StartPositions

	local OnEnd, OnFocus

	local Conn = {}
	local Self = {}

	local function OnMove(Input)
		if not Armed or (Input ~= Touches[1] and Input ~= Touches[2]) then return end

		for Index = 1, 2 do
			if Touches[Index] and (Touches[Index].Position - StartPositions[Index]).Magnitude > MoveTolerance then
				Armed = false
			end
		end
	end

	Conn[1] = Handle.InputBegan:Connect(function(Input)
		if Locked then return end

		if not Touches[1] and not Touches[2] then
			Paired = false
			StartTime = OsClock()
			StartPositions = { Input.Position }
		end

		if not AddTouch(Touches, Input, OnEnd, OnFocus) then return end

		Armed = not Paired and Allows(Config.CanBegin, GetMid(Touches)) and (Touches[1].Position - StartPositions[1]).Magnitude <= MoveTolerance
		Paired = true
		StartPositions[2] = Touches[2].Position
		Attach(MoveHub, OnMove)
	end)

	function OnEnd(Input)
		local Index = if Touches[1] == Input then 1 else 2
		if not RemoveTouch(Touches, Input, OnEnd, OnFocus) then return end

		if Armed and (Input.Position - StartPositions[Index]).Magnitude > MoveTolerance then
			Armed = false
		end

		if Touches[1] or Touches[2] then return end

		Detach(MoveHub, OnMove)

		if not Armed then return end

		Armed = false

		if OsClock() - StartTime <= MaxHoldTime then
			local Mid = (StartPositions[1] + StartPositions[2]) / 2

			Callback(Vector2New(Mid.X, Mid.Y))
		end
	end

	function OnFocus()
		ClearTouches(Touches, OnEnd, OnFocus)
		Armed = false
		Detach(MoveHub, OnMove)
	end

	function Self:SetLocked(Value)
		Locked = Value

		if Value then
			Armed = false
			Detach(MoveHub, OnMove)
		end
	end

	function Self:Disconnect()
		Armed = false
		Detach(MoveHub, OnMove)
		ClearTouches(Touches, OnEnd, OnFocus)
		DisconnectAll(Conn)
	end

	Self.Cancel = OnFocus

	return Bind(Self, Conn, Main, Handle)
end

function UIGesture:MakeTwoFingerPannable(Main, Handle, Fn, Config)
	Main, Handle = Setup("TwoFingerPannable", Main, Handle)

	Config = Config or {}

	local MoveMain = if Config.MoveMain == nil then true else Config.MoveMain

	local Bounds = Config.Bounds or "None"
	local Threshold = Config.Threshold or 0

	local Panning = false
	local Pending = false
	local Locked = false
	local Touches = {}
	local StartMid, StartPos, StartScale, LastOffset
	local MinX, MinY, MaxX, MaxY

	local OnEnd, OnFocus

	local Conn = {}
	local Self = {}

	local function Begin()
		Pending = false
		Panning = true
		StartMid = GetMid(Touches)
		StartPos = Main.Position
		StartScale = GetAncestorScale(Main.Parent)
		LastOffset = Vector2.zero

		local Left, Top, Right, Bottom = GetBounds(Bounds)
		local Position, Size = Main.AbsolutePosition, Main.AbsoluteSize

		MinX = MathMin(Left - Position.X, 0)
		MinY = MathMin(Top - Position.Y, 0)
		MaxX = MathMax(Right - Position.X - Size.X, 0)
		MaxY = MathMax(Bottom - Position.Y - Size.Y, 0)

		if Fn then Fn(LastOffset, true) end
	end

	local function OnMove(Input)
		if Input ~= Touches[1] and Input ~= Touches[2] then return end

		if Pending then
			if Touches[1] and Touches[2] and (GetMid(Touches) - StartMid).Magnitude >= Threshold then
				Begin()
			end
			return
		end

		if not Panning then return end

		local Offset = GetMid(Touches) - StartMid
		LastOffset = Vector2New(MathClamp(Offset.X, MinX, MaxX), MathClamp(Offset.Y, MinY, MaxY))

		if MoveMain then
			Main.Position = UDim2New(
				StartPos.X.Scale,
				StartPos.X.Offset + LastOffset.X / StartScale,
				StartPos.Y.Scale,
				StartPos.Y.Offset + LastOffset.Y / StartScale
			)
		end

		if Fn then Fn(LastOffset, true) end
	end

	Conn[1] = Handle.InputBegan:Connect(function(Input)
		if Locked or not AddTouch(Touches, Input, OnEnd, OnFocus) then return end
		if not Allows(Config.CanBegin, GetMid(Touches)) then return end

		Attach(MoveHub, OnMove)

		if Threshold > 0 then
			Pending = true
			StartMid = GetMid(Touches)
		else
			Begin()
		end
	end)

	function OnEnd(Input)
		if not RemoveTouch(Touches, Input, OnEnd, OnFocus) then return end

		if Pending then
			Pending = false
			Detach(MoveHub, OnMove)
		end

		if not Panning then return end

		Panning = false
		Detach(MoveHub, OnMove)

		if Fn then Fn(LastOffset, false) end
	end

	function OnFocus()
		ClearTouches(Touches, OnEnd, OnFocus)
		local WasLocked = Locked
		Self:SetLocked(true)
		Locked = WasLocked
	end

	function Self:SetLocked(Value)
		Locked = Value

		if not Value then return end

		Pending = false
		Detach(MoveHub, OnMove)

		if Panning then
			Panning = false

			if Fn then Fn(LastOffset, false) end
		end
	end

	function Self:Disconnect()
		DisconnectAll(Conn)
		ClearTouches(Touches, OnEnd, OnFocus)
		Self:SetLocked(true)
	end

	Self.Cancel = OnFocus

	return Bind(Self, Conn, Main, Handle)
end

return UIGesture
