" Load Qt Creator *.tasks file as location list
if exists('g:loaded_tasklist')
    finish
endif
let g:loaded_tasklist=1

function s:LoadTaskList(taskfile) abort
    let l:efm = '%f	%l	%trr	%m,'
    let l:efm ..= '%f	%l	%tarn	%m,'
    let l:efm ..= '%f	%trr	%m,'
    let l:efm ..= '%f	%tarn	%m,'
    let l:efm ..= '%trr	%m,'
    let l:efm ..= '%tarn	%m'
    call setqflist([], 'r', {'efm': l:efm, 'lines': readfile(a:taskfile)})
endfunction

command -nargs=1 -bar -complete=file_in_path LoadTaskList call s:LoadTaskList(<f-args>)
