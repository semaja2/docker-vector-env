Based on official Vector.dev docker image, adding additional options for loading configuration via base64 encoded environmental variables.

Why? To enable deployment to environments such as MikroTik or VyOS where they may not have persistent storage, and existing config tracking is available for environment variables.

Added ENV:
 - `VECTOR_CONF_B64`
 - `VECTOR_PRINT_ENV`
 - `VECTOR_PRINT_CONF`

To use this container simple define a base64 encoded configuration file for the `VECTOR_CONF_B64` variable.

Simply generate the config you desire locally and then run `base64 conf_file` to generate the base64 encoded version.

When `VECTOR_PRINT_ENV` is defined the container will print all environmental variables on startup for troubleshooting purposes.

When `VECTOR_PRINT_CONF` is defined the container will print the final `/etc/vector/vector.yaml` config file for troubleshooting purposes.

