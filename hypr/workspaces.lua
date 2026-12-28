-- Odd workspaces on HDMI-A-1, even on DP-1
for i = 1, 10 do
  hl.workspace_rule({
    workspace = tostring(i),
    monitor = (i % 2 == 1) and "HDMI-A-1" or "DP-1",
    default = true,
  })
end
