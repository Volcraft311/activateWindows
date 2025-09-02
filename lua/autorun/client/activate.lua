local color = Color(255,255,255,150)
local color2 = Color(210,210,210,150)
surface.CreateFont( "Activate", {
	font = "Segoe UI",
	extended = true,
	size = 30,
	weight = 500,
	blursize = 0,
	scanlines = 0,
    bold = true

} )
surface.CreateFont( "Activate2", {
	font = "Segoe UI", 
	extended = true,
	size = 20,
	weight = 0,
	blursize = 0,
	scanlines = 0,
} )

local draw_text = draw.DrawText

hook.Add( "HUDPaint", "ActivateWindows", function()
    local x = ScrW() * 0.8
    local y = ScrH() * 0.89
	draw_text( "#activateWindows1", "Activate", x, y, color, TEXT_ALIGN_LEFT )
	draw_text( "\n" .. "#activateWindows2" .. "\n" .. "#activateWindows3", "Activate2", x, y + 10, color2, TEXT_ALIGN_LEFT )
end )

concommand.Add( "activate_windows", function( ply, cmd, args )
    MsgC(Color(0,200,0), "Windows Activated!\n")
    hook.Remove("HUDPaint", "ActivateWindows")
end )