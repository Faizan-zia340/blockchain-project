import glob
import os
import subprocess

os.environ["PATH"] += ":/home/faizan/.foundry/bin"
lib = "/mnt/d/Bootcamp/foundry/foundry-signing/lib"

for folder in sorted(glob.glob("[0-9][0-9]-*/")):
    if folder.startswith("01-"):
        continue
    link = os.path.join(folder, "lib")
    if not os.path.lexists(link):
        os.symlink(lib, link)
    print("===", folder, "===", flush=True)
    result = subprocess.run(["forge", "test"], cwd=folder, capture_output=True, text=True)
    for line in (result.stdout + result.stderr).splitlines():
        if "Suite result" in line or "tests passed" in line or "Failing tests" in line or "Error" in line:
            print(line)
    print("PASS" if result.returncode == 0 else "FAIL", flush=True)
