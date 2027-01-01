"""Copies a plugin to the PS5, or shows the log of the plugins.  Needs only Python 3 and an FTP server on the PS5.

    python send.py IP MyPlugin.lua      one file
    python send.py IP MyMod             a folder with a main.lua in it
    python send.py IP log               what the plugins wrote, and their errors

Another FTP port than 2121: IP:PORT.  Nothing on the PS5 is deleted.  Afterwards switch the plugin off and on in the menu.
"""
import ftplib, io, os, sys

HOME = "/data/malice/plugins"


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    host, _, port = sys.argv[1].partition(":")
    what = sys.argv[2].rstrip("/\\")
    files, folders = [], []
    if what != "log":
        name = os.path.basename(os.path.abspath(what))
        if os.path.isfile(os.path.join(what, "main.lua")):
            for root, dirs, names in os.walk(what):
                dirs[:] = sorted(d for d in dirs if not d.startswith("."))
                part = os.path.relpath(root, what).replace(os.sep, "/")
                there = name if part == "." else name + "/" + part
                folders.append(there)
                files += [(os.path.join(root, n), there + "/" + n) for n in sorted(names) if not n.startswith(".")]
        elif os.path.isfile(what) and what.lower().endswith(".lua"):
            files = [(what, name)]
        else:
            sys.exit(what + " is not a .lua file, and not a folder with a main.lua in it.")
        for path, _ in files:
            if path.lower().endswith(".lua") and os.path.getsize(path) > 128 << 10:
                sys.exit(path + " is too big: 128 KB for each file.")
    ftp = ftplib.FTP()
    try:
        ftp.connect(host, int(port or 2121), timeout=10)
        ftp.login()
        if what == "log":
            text = io.BytesIO()
            ftp.retrbinary("RETR " + HOME + "/log.txt", text.write)
            print(text.getvalue().decode("utf8", "replace"))
            return
        for folder in ["/data/malice", HOME] + [HOME + "/" + f for f in folders]:
            try:
                ftp.mkd(folder)
            except ftplib.Error:
                pass  # it is there already
        for path, there in files:
            with open(path, "rb") as f:
                ftp.storbinary("STOR " + HOME + "/" + there, f)
            print("sent", there)
        print("\nDone. In the menu: Plugins, 'Look for new plugins' the first time, then switch it off and on.")
    except ftplib.all_errors as e:
        sys.exit("FTP: %s\nIs the PS5 on, is its FTP server running, and is the address right?" % e)
    finally:
        ftp.close()


if __name__ == "__main__":
    main()
