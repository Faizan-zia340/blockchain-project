import os
import re
import subprocess
import sys

RPC = "https://ethereum-sepolia-rpc.publicnode.com"
PROXY = None
ARBITRATOR = "0x000000000000000000000000000000000000dEaD"
CAST = "/home/faizan/.foundry/bin/cast"
FORGE = "/home/faizan/.foundry/bin/forge"


def read_env(path):
    values = {}
    for line in open(path):
        line = line.strip()
        if "=" in line and not line.startswith("#"):
            key, value = line.split("=", 1)
            values[key.strip()] = value.strip().strip('"').strip("'")
    return values


def run(args):
    result = subprocess.run(args, capture_output=True, text=True)
    print(result.stdout.strip())
    if result.returncode != 0:
        print(result.stderr.strip())
        sys.exit(result.returncode)
    return result.stdout


def send(key, signature, args, value=None):
    command = [CAST, "send", PROXY, signature, *args, "--rpc-url", RPC, "--private-key", key]
    if value:
        command += ["--value", value]
    return run(command)


def main():
    global PROXY
    env = read_env(os.path.expanduser("/mnt/d/Bootcamp/foundry/foundry-signing/.env"))
    PROXY = env["ESCROW_PROXY"]
    buyer_key = env["PRIVATE_KEY"]
    seller_key = env.get("RELAYER_PRIVATE_KEY") or env["HOLDER_PRIVATE_KEY"]
    buyer = run([CAST, "wallet", "address", "--private-key", buyer_key]).strip()
    seller = run([CAST, "wallet", "address", "--private-key", seller_key]).strip()
    print("Buyer:", buyer)
    print("Seller:", seller)

    deal_id = run([CAST, "call", PROXY, "nextDealId()(uint256)", "--rpc-url", RPC]).strip().split()[0]
    print("Deal ID:", deal_id)
    send(buyer_key, "createEscrow(address,address,uint256)", [seller, ARBITRATOR, "10000000000000000"])
    print("Create successful")
    send(buyer_key, "depositFunds(uint256)", [deal_id], value="0.01ether")
    print("Deposit successful")
    send(seller_key, "acceptEscrow(uint256)", [deal_id])
    print("Accept successful")
    send(buyer_key, "releaseFunds(uint256)", [deal_id])
    print("Release successful")
    run([CAST, "call", PROXY, "getDeal(uint256)(address,address,address,uint256,uint8)", deal_id, "--rpc-url", RPC])
    print("Escrow deal successful")

    output = run([FORGE, "create", "src/EscrowV2.sol:EscrowV2", "--rpc-url", RPC, "--private-key", buyer_key, "--broadcast"])
    match = re.search(r"Deployed to: (0x[0-9a-fA-F]{40})", output)
    if not match:
        print("EscrowV2 address not found")
        sys.exit(1)
    send(buyer_key, "upgradeToAndCall(address,bytes)", [match.group(1), "0x"])
    run([CAST, "call", PROXY, "version()(uint256)", "--rpc-url", RPC])
    print("Upgrade successful")


if __name__ == "__main__":
    main()
