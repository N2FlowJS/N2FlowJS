.PHONY: update status test-nbase test-nflow test-nhub

update:
	git submodule sync --recursive
	git submodule update --init --remote --merge

status:
	git status --short
	git submodule status
	@git submodule foreach 'echo "=== $$name ($$(git branch --show-current)) ===" && git status --short'

test-nbase:
	cmake -S nbase -B /tmp/nbase-ws -DCMAKE_BUILD_TYPE=Release
	cmake --build /tmp/nbase-ws -j
	ctest --test-dir /tmp/nbase-ws --output-on-failure

test-nflow:
	cmake -S nflow -B /tmp/nflow-ws -DCMAKE_BUILD_TYPE=Release
	cmake --build /tmp/nflow-ws -j
	ctest --test-dir /tmp/nflow-ws --output-on-failure

test-nhub:
	cmake -S nhub -B /tmp/nhub-ws -DCMAKE_BUILD_TYPE=Release
	cmake --build /tmp/nhub-ws -j
	ctest --test-dir /tmp/nhub-ws --output-on-failure
