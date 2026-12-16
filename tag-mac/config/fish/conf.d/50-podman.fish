# Docker commands go to podman.
if command -q podman
    function docker --wraps podman
        podman $argv
    end
end
if command -q podman-compose
    function docker-compose --wraps podman-compose
        podman-compose $argv
    end
end
