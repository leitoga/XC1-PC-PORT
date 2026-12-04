# SPDX-License-Identifier: GPL-3.0-or-later
"""Xenoblade Chronicles: Definitive Edition - Nintendo Switch 2 Edition (program 0100FF500E34A000).

El .nup "NS2 Edition" trae dos paquetes utiles:
  * titulo 0 (0400FF500E34A001): el programa NS2 (8 modulos) + romfs dummy.
  * titulo 1 (0400FF500E34A000): el RomFS base de 14,6 GB (menu/, monolib/, script/, sound/, movie/).

Modulos (build ids del ExeFS extraido):
    main     7 191 543 B   bb7b2f62784f5faa1282aa5f5c61ef168763dcd7
    sdk      7 767 216 B   41d4de4a3b78214ad20c896960df0e5ea0ed595f
    subsdk0    431 421 B   593524e167fecd3c7a42a184c9da3963b207f7c4
    subsdk1 42 367 412 B   e07db55579b1943e3cd867967ed9a05a309bf2cd
    subsdk2  6 319 577 B   9a28f421c8e4e9fda325fdcd963c93f9aa05e12b
    subsdk3    531 967 B   07e685d1c23a77a389fd205288ae904c34e059a0
    rtld        10 508 B   d7a368b573ce3def3c8ef1adebe16d91dc45608f

sdk, subsdk0..3 y rtld son byte a byte los mismos que usa Xenoblade 2 (mismo SDK de Nintendo);
solo `main` es el ejecutable del juego.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
from nxrecomp.config import GameConfig, ModuleSpec          # noqa: E402


class Config(GameConfig):
    name = 'xc1ns2'
    title_id = '0100FF500E34A000'
    version = 'NS2 Edition 2.0.0'
    build_id = 'bb7b2f62784f5faa1282aa5f5c61ef168763dcd7'      # main
    build_ids = {
        'main': 'bb7b2f62784f5faa1282aa5f5c61ef168763dcd7',
        'sdk': '41d4de4a3b78214ad20c896960df0e5ea0ed595f',
        'subsdk0': '593524e167fecd3c7a42a184c9da3963b207f7c4',
        'subsdk1': 'e07db55579b1943e3cd867967ed9a05a309bf2cd',
        'subsdk2': '9a28f421c8e4e9fda325fdcd963c93f9aa05e12b',
        'subsdk3': '07e685d1c23a77a389fd205288ae904c34e059a0',
        'rtld': 'd7a368b573ce3def3c8ef1adebe16d91dc45608f',
    }
    modules = [
        ModuleSpec('main', 0x7100000000, 'main'),
        ModuleSpec('sdk', 0x7500000000, 'sdk'),
        ModuleSpec('subsdk0', 0x7600000000, 'subsdk0'),
        ModuleSpec('rtld', 0x7700000000, 'rtld'),
        ModuleSpec('subsdk1', 0x7640000000, 'subsdk1'),
        ModuleSpec('subsdk2', 0x7680000000, 'subsdk2'),
        ModuleSpec('subsdk3', 0x76C0000000, 'subsdk3'),
    ]
    overrides = {}
    extra_entries = {'rtld': [0x0, 0x1470]}
    patches = None
