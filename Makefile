
start:
	@if [ -S .overmind.sock ]; then \
		echo "Overmind is already running"; \
		exit; \
	fi; \
	echo "Starting Overmind..."; \
	overmind start -r all -D

stop:
	@if [ ! -S .overmind.sock ]; then \
		echo "Overmind is not running"; \
		exit 0; \
	fi; \
	echo "Stopping Overmind..."; \
	overmind quit
