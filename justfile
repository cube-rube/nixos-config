export NH_FLAKE := "."

hostname := `hostname`

# TODO: do smth with all this
default:
    @just --list

[doc('rebuild the host configuration')]
switch HOST=hostname:
    nh os switch {{"-a --hostname " + HOST}}
    
[doc('test configuration')]
test HOST=hostname:
    nh os test {{"-a --hostname " + HOST}}
    
[doc('boot configuration')]
boot HOST=hostname:
    nh os boot {{"-a --hostname " + HOST}}

build-vm HOST=hostname:
    nh os build-vm {{"--hostname " + HOST}}

run-vm HOST: (build-vm HOST)
    ./result/bin/run-{{HOST}}-vm

build HOST=hostname:
    nh os build {{"--hostname " + HOST}}
    
[doc('update inputs')]
up +INPUTS="":
    tack update {{INPUTS}}

[doc('open nix repl with configuration')]
repl HOST=hostname:
    nh os repl --hostname {{HOST}}
