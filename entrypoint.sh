#!/usr/bin/env sh

main() {
    local b64_config="${VECTOR_CONF_B64}"
    local print_config="${VECTOR_PRINT_CONF}"

    if [ "${VECTOR_PRINT_ENV}"]; then
        env
    fi

    if [ "${b64_config}" ]; then
        echo $b64_config | base64 -d > /etc/vector/vector.yaml
    fi

    if [ "${print_config}" ]; then
        cat /etc/vector/vector.yaml
    fi
    
    exec /usr/local/bin/vector
}

main "$@"