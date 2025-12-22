enemy_health -= 1;
instance_destroy(other);
if (enemy_health <= 0){
	instance_destroy();
	global.game_score+=100;
}