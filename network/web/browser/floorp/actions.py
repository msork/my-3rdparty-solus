#!/usr/bin/env python3

# Created For Solus Operating System

from pisi.actionsapi import get, pisitools, shelltools

NoStrip = ["/usr"]
IgnoreAutodep = True

def setup():
    shelltools.system("pwd")
    shelltools.system("ar xf floorp-%s.deb" % (get.srcVERSION()))
    shelltools.system("tar xvf data.tar.zst")

def install():
    pisitools.insinto("/", "usr")
