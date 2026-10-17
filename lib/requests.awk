#!/usr/bin/awk -f
function find_cli() {
    name = "requests-cli-linux-amd64"
    candidates[1] = "libs/" name
    candidates[2] = "libs_dist/" name
    candidates[3] = "../libs_dist/" name
    candidates[4] = name
    for (i = 1; i <= 4; i++) {
        cmd = "test -f " candidates[i] " && echo " candidates[i]
        cmd | getline path
        close(cmd)
        if (path != "") return path
    }
    return ""
}
BEGIN {
    cli = find_cli()
    if (cli == "") { print "CLI binary not found" > "/dev/stderr"; exit 1 }
    cmd = cli " version"
    cmd | getline ver
    close(cmd)
    print ver
}
