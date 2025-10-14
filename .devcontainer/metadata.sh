VERSION=1.19.0

# The -r option prevents jq from escaping characters like backslashes. Filter
# the keys to only include those whose values end with "/bin" to export only
# paths to binaries.
/opt/st/stm32cubeclt_${VERSION}/STM32CubeCLT_metadata.sh -j | jq -r '
    to_entries |
    map(.key |= gsub("[^A-Za-z0-9_]"; "_")) |
    from_entries |
    to_entries[] |
    "export \(.key)=\(.value)"
'

# Extract only the values that end with "/bin", join them with colons, and
# prepend "export PATH=" and append ":$PATH" to update the PATH environment
# variable.
/opt/st/stm32cubeclt_${VERSION}/STM32CubeCLT_metadata.sh -j | jq -r '
    to_entries |
    map(.key |= gsub("[^A-Za-z0-9_]"; "_")) |
    map(select(.value | test("/bin$"))) |
    from_entries |
    to_entries[] |
    .value
' | paste -sd: - | awk '{print "export PATH="$0":$PATH"}'
