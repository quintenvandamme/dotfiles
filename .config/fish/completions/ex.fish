# Offer archive files first, while still allowing other files and directories.
function __fish_ex_complete
    set -l args (commandline -opc)
    set -l count (count $args)

    # The command itself is in the token list; one token means first argument.
    if test $count -le 1
        __fish_complete_suffix .cbt .tar .tar.bz2 .tar.gz .tar.xz .tbz2 .tgz .txz .lzma .bz2 .cbr .rar .gz .cbz .epub .zip .Z .7z .arj .cab .cb7 .chm .deb .dmg .iso .lzh .msi .pkg .rpm .udf .wim .xar .xz .exe .cpio .cba .ace
    else
        __fish_complete_directories
    end
end

complete -c ex -f -a '(__fish_ex_complete)'
complete -c ex -s h -l help -d 'Show usage information'
