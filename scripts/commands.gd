extends Node

func execute_command(command: String) -> void:
	var args = command.strip_edges().split(" ")
	
	if args.is_empty():
		return
	
	match args[0].to_lower():
		"reset":
			Global.reset_game()
			
		"money-add":
			if args.size() > 1:
				Global.money += int(args[1])
				Global.save_game()
				
		"money-remove":
			if args.size() > 1:
				Global.money -= int(args[1])
				Global.save_game()
				
		"help":
			print("=== Available commands: ===")
			print("reset - Resets saved game data")
			print("money-add <amount> - Adds <amount> money")
			print("money-remove <amount> - Removes <amount> money")
			
		_:
			print("Unknown command: ", args[0])
