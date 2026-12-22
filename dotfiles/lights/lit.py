import socket
import sys

def main():
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.sendto(bytes(sys.argv[1], 'utf-8'), ("10.0.0.218", 1244))
