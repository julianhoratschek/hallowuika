extends Node

var Prefabs = {
	Types.Suika.Eye: preload("res://prefabs/eye.tscn"),
	Types.Suika.Spider: preload("res://prefabs/spider.tscn"),
	Types.Suika.Bat: preload("res://prefabs/bat.tscn"),
	Types.Suika.Ghost: preload("res://prefabs/ghost.tscn"),
	Types.Suika.Skull: preload("res://prefabs/skull.tscn"),
	Types.Suika.Pumpkin: preload("res://prefabs/pumpkin.tscn")
}


var Points = {
	Types.Suika.Eye: 1,
	Types.Suika.Spider: 2,
	Types.Suika.Bat: 3,
	Types.Suika.Ghost: 4,
	Types.Suika.Skull: 5,
	Types.Suika.Pumpkin: 6
}
