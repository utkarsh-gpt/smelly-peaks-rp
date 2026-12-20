-- smelly-peaks Fossil Watch: place the 3D wrist cuff around the Hold My Items arm.
-- Hold My Items draws held items with the third-person display transforms and turns small items
-- (rotateX -8, rotateY -40*side, rotateZ 6*side), which leaves the cuff tilted and, in the off hand,
-- pushed away from the arm. This pose is applied only when the item model is smellypeaks:fossil_watch,
-- so ordinary clocks and every other item are untouched.
-- Order matters: translate, then rotateX, rotateY, rotateZ (Euler XYZ).
-- 1.0.2: the first-person arm model part carries PartPose.offset(-5, 2, 0) px (right arm; mirrored for
-- the left arm), which the 1.0.1 solve ignored, leaving the cuff ~4.78 arm px toward the inner side.
-- Shift the cuff across the arm width onto the real wrist centre (arm-local x -1 right / +1 left).

local RIGHT = { t = {-0.0297, -0.1290, 0.1130}, r = {6.389, 34.048, 79.932} }
local LEFT  = { t = { 0.0297, -0.1290, 0.1130}, r = {6.389, -34.048, -79.932} }

function update()
    local comps = item.getComponents()
    if comps == nil or comps["minecraft:item_model"] ~= "smellypeaks:fossil_watch" then return end
    local p = context.isLeft and RIGHT or LEFT
    matrices.translate(p.t[1], p.t[2], p.t[3])
    matrices.rotateX(p.r[1])
    matrices.rotateY(p.r[2])
    matrices.rotateZ(p.r[3])
end
