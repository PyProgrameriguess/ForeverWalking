--!strict
local main = {}
main.__index = main

export type AIState = "Idle" | "Searching" | "Chasing" | "Wondering"
main.currentState = "Idle" :: AIState

return main