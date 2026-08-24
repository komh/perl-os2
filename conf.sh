#! /bin/sh

config() {
  n=Configure

  target=i686-pc-os2-emx

  export LDFLAGS=-Zhigh-mem

  opts="
    -Dprefix=/@unixroot/perl5
    -des
"

  crossopts="
    --host=$target
"
}

run() {
  d="$(dirname "$0")"
  test -f "$d/$n" || { echo "\`$d/$n' not found !!!"; exit 1; }

  [ -f "$d/$n" ] || { echo "\`$d/$n' not found!!!"; exit 1; }

  [ -z "$OS2_SHELL" ] && opts="$opts $crossopts"

  eval '"$d/$n"' $opts '"$@"'
}

config
run "$@"
