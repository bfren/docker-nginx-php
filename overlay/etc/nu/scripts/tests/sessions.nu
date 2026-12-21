use std/assert
use ../bf-nginx-php/sessions.nu


#======================================================================================================================
# clean
#======================================================================================================================

export def clean__removes_only_expired_sessions [] {
    # PHP keeps sessions in /tmp by default - random names, so this can't clash with anything else there
    let old = $"/tmp/sess_(random chars --length 26)"
    let new = $"/tmp/sess_(random chars --length 26)"
    ^touch -d "2020-01-01 00:00" $old
    ^touch $new
    ^chown www:www $old $new

    # S6 adds /command (s6-setuidgid) to the PATH when the container starts, so tests don't have it
    let vars = {BF_PHP_INI_OVERRIDE_D: "/etc/bf/php.d", PATH: ($env.PATH | prepend "/command")}
    with-env $vars { sessions clean }
    let result = [$old $new] | each {|x| $x | path exists }
    rm --force $old $new

    assert equal [false true] $result "the expired session should be removed, and the new one kept"
}
