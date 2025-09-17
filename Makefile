.PHONY: test zip

test:
	chmod +x task/tests/run_tests.sh
	./task/tests/run_tests.sh

zip:
	python3 - <<PY
	import shutil
	shutil.make_archive('Shailendra-Sahu-2025-09-17', 'zip', 'task')
	print('Created Shailendra-Sahu-2025-09-17.zip')
	PY
