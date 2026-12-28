#
# Helper function for mise bash tasks 
#

function info() {
	echo -e "\e[34m$1\e[0m"
}

function check_for_error() {
	if [ ${2:-0} -ne 0 ]; then
		echo -e "\e[31m$1\e[0m";
		exit 1
	else
		echo -e "\e[32mSuccess\e[0m"
	fi
}

# The reference the changes are computed against (same as the CI and utils/ tools):
# the default branch of origin, unless BASE_REF is already set
if [ -z "${BASE_REF:-}" ]; then
	if git rev-parse --verify -q origin/HEAD >/dev/null; then
		BASE_REF="origin/HEAD"
	else
		BASE_REF="origin/develop"
	fi
fi
export BASE_REF

function check_base_ref() {
	if ! git rev-parse --verify -q "$BASE_REF" >/dev/null; then
		echo -e "\e[31m$BASE_REF not found. Please fetch it, or set BASE_REF to the branch your changes start from\e[0m";
		exit 1
	fi
}

# Untracked files are invisible to `git diff`, so the formats they belong to are skipped
function warn_untracked_files() {
	local untracked
	untracked=$(git ls-files --others --exclude-standard | grep -vE '^(doc/|utils/|\.)' | grep -E '^[^/]+/[^/]+/')
	if [ -n "$untracked" ]; then
		echo -e "\e[33mWarning: untracked files are ignored by the checks. Run 'git add -N <file>' to include them:\e[0m";
		echo "$untracked"
	fi
}

# NUL-separated list of the files changed against $BASE_REF, deleted files excluded
function changed_files() {
	git diff --name-only -z --diff-filter=d "$BASE_REF"
}

# Newline-separated list of the paths changed against $BASE_REF, deleted files included,
# as selected by the `--changes` option of the utils/ tools
function changed_paths() {
	git diff --name-only "$BASE_REF"
}
