function control_is_online {
	ping -c 1 -W 2 github.com &>/dev/null
}

function update {
	if control_is_online; then
		log_info "Updating..."
		node "$projectdir/index.mjs"
	else
		message "Cant connect to github.com"
		return 0
	fi
}
