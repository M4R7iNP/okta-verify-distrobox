build:
    podman build -t localhost/okta-verify .

assemble:
    distrobox assemble create --file distrobox.ini --replace
