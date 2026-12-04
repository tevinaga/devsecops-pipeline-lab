"""Tiny demo service for the DevSecOps pipeline lab."""
import subprocess
import os
import yaml

# PROBLEM 1 (secret in code): Password comes from the environment, never from code. 
DB_PASSWORD = os.environ.get("DB_PASSWORD", "")

def load_config(text):
    # PROBLEM 2 (unsafe code): yaml.load without a safe loader can run attacker code.
    return yaml.load(text, Loader=yaml.Loader)


def ping(host):
    # PROBLEM 3 (unsafe code): shell=True with user input allows command injection.
    return subprocess.call("ping -c 1 " + host, shell=True)


if __name__ == "__main__":
    print(load_config("service: demo"))
