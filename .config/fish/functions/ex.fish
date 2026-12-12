# Based off https://gitlab.com/dwt1/dotfiles/-/blob/master/.bashrc?ref_type=heads
function ex --description 'Extract archives into a destination directory'
    if test (count $argv) -lt 2; or test "$argv[1]" = '-h'; or test "$argv[1]" = '--help'
        printf '%s\n' \
            'Usage: ex <archive> [archive ...] <destination-directory>' \
            '' \
            'The final argument is the destination directory.' \
            'Example: ex photos.zip backup.tar.gz extracted/'
        return 0
    end

    set -l destination "$argv[-1]"
    set -l archives $argv[1..-2]

    if not mkdir -p -- "$destination"
        echo "ex: could not create destination '$destination'" >&2
        return 1
    end

    # Resolve inputs before changing directory; realpath is required.
    set -l resolved_archives
    for file in $archives
        if not test -f "$file"
            echo "ex: '$file' - file does not exist" >&2
            return 1
        end

        set -a resolved_archives (realpath -- "$file")
        or return 1
    end

    set -l resolved_destination (realpath -- "$destination")
    or return 1

    pushd "$resolved_destination" >/dev/null
    or return 1

    for archive in $resolved_archives
        switch "$archive"
            case '*.cbt' '*.tar' '*.tar.bz2' '*.tar.gz' '*.tar.xz' '*.tbz2' '*.tgz' '*.txz'
                tar xvf "$archive"
            case '*.lzma'
                unlzma "$archive"
            case '*.bz2'
                bunzip2 "$archive"
            case '*.cbr' '*.rar'
                unrar x -ad "$archive"
            case '*.gz'
                gunzip "$archive"
            case '*.cbz' '*.epub' '*.zip'
                unzip "$archive"
            case '*.Z'
                uncompress "$archive"
            case '*.7z' '*.arj' '*.cab' '*.cb7' '*.chm' '*.deb' '*.dmg' '*.iso' '*.lzh' '*.msi' '*.pkg' '*.rpm' '*.udf' '*.wim' '*.xar'
                7z x "$archive"
            case '*.xz'
                unxz "$archive"
            case '*.exe'
                cabextract "$archive"
            case '*.cpio'
                cpio -id < "$archive"
            case '*.cba' '*.ace'
                unace x "$archive"
            case '*'
                echo "ex: '$archive' - unknown archive format" >&2
                popd >/dev/null
                return 1
        end

        if test $status -ne 0
            echo "ex: extraction failed for '$archive'" >&2
            popd >/dev/null
            return 1
        end
    end

    popd >/dev/null
end
