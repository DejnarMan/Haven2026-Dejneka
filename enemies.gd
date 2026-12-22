extends Node2D

const ENEMY_TYPES :Dictionary= {"Skeleton":{"HP":20,"DMG":10,"Sprite":preload("res://sprites/enemy/skelly_FULL_001.png"),"Scale":3,"Dimensions":32},
								"Rattus":{"HP":30,"DMG":5,"Sprite":preload("res://sprites/enemy/rattus_FULL_002.png"),"Scale":3,"Dimensions":32},
								"Exlay":{"HP":10,"DMG":20,"Sprite":preload("res://sprites/enemy/exdash_FULL_001.png"),"Scale":3,"Dimensions":32}}
const ENCOUNTERS 	:Array = 	[[["Skeleton"],["Rattus"],["Skeleton"]],
								[["Exlay"],["Skeleton"],["Exlay"]]] 
