# PyInstaller: pyinstaller packaging/multiprisma.spec  (gera dist/Multiprisma/)
import os
import sys

root = os.path.abspath(os.path.join(SPECPATH, ".."))
is_win = sys.platform == "win32"

a = Analysis(
    [os.path.join(SPECPATH, "launcher.py")],
    pathex=[root],
    datas=[
        (os.path.join(root, "multiprisma", "inject.js"), "multiprisma"),
        (os.path.join(root, "multiprisma", "icon.svg"), "multiprisma"),
    ] + (
        # Gerado só no pipeline de release (tools/make_build_info.py); fora do git.
        [(os.path.join(root, "multiprisma", "_build_info.json"), "multiprisma")]
        if os.path.exists(os.path.join(root, "multiprisma", "_build_info.json")) else []
    ),
    hiddenimports=[
        "PyQt6.QtSvg",
        "PyQt6.QtNetwork",
        "PyQt6.QtMultimedia",
        "PyQt6.QtMultimediaWidgets",
    ],
    excludes=["tkinter", "PyQt6.QtQuick3D", "PyQt6.QtBluetooth", "PyQt6.QtDesigner", "PyQt6.QtPdf"],
    noarchive=False,
)
pyz = PYZ(a.pure)
exe = EXE(
    pyz,
    a.scripts,
    [],
    exclude_binaries=True,
    name="Multiprisma",
    console=False,
    icon=os.path.join(SPECPATH, "windows", "multiprisma.ico") if is_win else None,
    version=os.path.join(SPECPATH, "windows", "version.txt") if is_win else None,
    upx=False,
)
coll = COLLECT(exe, a.binaries, a.datas, name="Multiprisma", upx=False)
