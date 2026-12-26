"""Replace only the launcher's secondary DEX in a locally supplied, signed APK."""
import argparse
import hashlib
import os
from pathlib import Path
import re
import shutil
from struct import unpack_from
import subprocess
import tempfile
from zipfile import ZipFile

PACKAGE = "com.basil.wariowaregold"
PREFIX = "L" + PACKAGE.replace(".", "/") + "/"
SIGNATURE = re.compile(r"META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))$", re.I)


def classes(data):
    """Only class definitions, not arbitrary strings or imported types."""
    if not data.startswith(b"dex\n") or len(data) < 112:
        raise ValueError("Invalid DEX")
    def word(offset):
        return unpack_from("<I", data, offset)[0]
    strings, types, count, defs = word(60), word(68), word(96), word(100)
    if count > len(data) // 32:
        raise ValueError("Invalid DEX class count")
    result = set()
    for i in range(count):
        type_id = word(defs + 32*i)
        string_id = word(types + 4*type_id)
        pos = word(strings + 4*string_id)
        while data[pos] & 128:
            pos += 1
        start = pos + 1
        result.add(data[start:data.index(b"\0", start)].decode("utf-8", "replace"))
    return result


def check_launcher(data):
    names = classes(data)
    if PREFIX + "LaunchActivity;" not in names or any(
            not re.fullmatch(PREFIX + r"(?:LaunchActivity|LaunchChecks)(?:\$[^/;]+)?;", name)
            for name in names):
        raise ValueError("Unexpected classes in classes2.dex. Replacement would lose code.")


def replace(original, replacement, unsigned):
    check_launcher(replacement)
    with ZipFile(original) as src:
        names = src.namelist()
        if len(set(names)) != len(names) or {n for n in names if re.fullmatch(r"classes\d*\.dex", n)} != {"classes.dex","classes2.dex"}:
            raise ValueError("Unexpected APK layout")
        check_launcher(src.read("classes2.dex"))
        main = classes(src.read("classes.dex"))
        for c in ("NativeLibrary", "activities/EmulationActivity", "utils/DirectoryInitialization"):
            if "Lorg/citra/citra_emu/" + c + ";" not in main:
                raise ValueError("Missing Azahar class: " + c)
        if any(name.startswith(PREFIX) for name in main):
            raise ValueError("Launcher is also defined in primary DEX")
        with ZipFile(unsigned, "x") as dst:
            for entry in src.infolist():
                if SIGNATURE.fullmatch(entry.filename):
                    continue
                data = replacement if entry.filename == "classes2.dex" else src.read(entry)
                dst.writestr(entry.filename, data, compress_type=entry.compress_type)


def check_preserved(original, patched, replacement):
    def hashes(apk):
        with ZipFile(apk) as z:
            return {n:hashlib.sha256(z.read(n)).digest() for n in z.namelist()
                    if not SIGNATURE.fullmatch(n)}
    expected = hashes(original)
    expected["classes2.dex"] = hashlib.sha256(replacement).digest()
    if hashes(patched) != expected:
        raise ValueError("Unexpected package content change")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("apk", type=Path)
    p.add_argument("--keystore", type=Path, required=True)
    p.add_argument("--alias", default="androiddebugkey")
    p.add_argument("--dex", type=Path, default=Path(__file__).resolve().parents[1]/"build/classes2.dex")
    p.add_argument("--tools", type=Path, default=Path(os.environ.get("ANDROID_HOME","."))/"build-tools/35.0.0")
    p.add_argument("--out", type=Path, default=Path("WarioWareGold-fixed.apk"))
    p.add_argument("--different-signer", action="store_true", help="Test device only. Does not update existing installs.")
    args = p.parse_args()
    if args.out.exists():
        p.error("Output already exists. Choose another path.")
    ext = ".exe" if os.name == "nt" else ""
    signer = ["java", "-jar", args.tools/"lib/apksigner.jar"]
    def verify(apk):
        info = subprocess.check_output([*signer, "verify", "--print-certs", apk], text=True)
        match = re.findall(r"Signer #\d+ certificate SHA-256 digest: ([a-fA-F0-9]{64})", info)
        if not match:
            raise ValueError("Could not read signing certificate")
        return set(match)
    original = verify(args.apk)
    info = subprocess.check_output([args.tools/("aapt2"+ext),"dump","badging",args.apk],text=True,errors="replace")
    if "package: name='"+PACKAGE+"'" not in info or "launchable-activity: name='"+PACKAGE+".LaunchActivity'" not in info:
        p.error("Wrong Android package or entry activity")
    dex = args.dex.read_bytes()
    with tempfile.TemporaryDirectory(dir=args.out.parent) as tmp:
        raw, aligned, signed = [Path(tmp)/name for name in ("raw.apk","aligned.apk","signed.apk")]
        replace(args.apk,dex,raw)
        subprocess.run([args.tools/("zipalign"+ext),"-P","16","4",raw,aligned],check=True)
        subprocess.run([*signer,"sign","--ks",args.keystore,"--ks-key-alias",args.alias,"--out",signed,aligned],check=True)
        if verify(signed) != original:
            if not args.different_signer:
                p.error("Signing key differs. No output written. Keep the original installation and data.")
            print("Different signer: this test package cannot update the original installation.")
        subprocess.run([args.tools/("zipalign"+ext),"-c","-P","16","4",signed],check=True)
        check_preserved(args.apk, signed, dex)
        with signed.open("rb") as src, args.out.open("xb") as dst:
            shutil.copyfileobj(src,dst)
    print("Verified",args.out,hashlib.sha256(args.out.read_bytes()).hexdigest())


if __name__ == "__main__":
    main()
