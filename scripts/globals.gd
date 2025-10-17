extends Node

var PoofPrefab = preload("res://prefabs/poof.tscn")

var Prefabs = {
	Types.Suika.Eye: preload("res://prefabs/eye.tscn"),
	Types.Suika.Spider: preload("res://prefabs/spider.tscn"),
	Types.Suika.Bat: preload("res://prefabs/bat.tscn"),
	Types.Suika.Ghost: preload("res://prefabs/ghost.tscn"),
	Types.Suika.Skull: preload("res://prefabs/skull.tscn"),
	Types.Suika.Pumpkin: preload("res://prefabs/pumpkin.tscn")
}

var Sprites = {
	Types.Suika.Eye: preload("res://assets/sprites/eye.png"),
	Types.Suika.Spider: preload("res://assets/sprites/spider.png"),
	Types.Suika.Bat: preload("res://assets/sprites/bat.png"),
	Types.Suika.Ghost: preload("res://assets/sprites/ghost.png"),
	Types.Suika.Skull: preload("res://assets/sprites/skull.png"),
	Types.Suika.Pumpkin: preload("res://assets/sprites/pumpkin.png")
}

var Points = {
	Types.Suika.Eye: 1,
	Types.Suika.Spider: 2,
	Types.Suika.Bat: 3,
	Types.Suika.Ghost: 4,
	Types.Suika.Skull: 5,
	Types.Suika.Pumpkin: 6
}
