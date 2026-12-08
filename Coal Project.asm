.model small
.stack 100h
MAX_SLOTS equ 5
RATE      equ 10

.data
slots      db 5 dup(0)
vehicle_no db 45 dup('$')
count      db 0
buf        db 9 dup('$')
slot_no    db 0
bulk_left  db 0
msg_menu db 13,10,'1.Entry',13,10,'2.Exit',13,10,'3.Charges',13,10,'4.Add Many',13,10,'0.Quit',13,10,'Select option: $'
msg_enter   db 'Vehicle number (max 8 chars): $'
msg_hours   db 'Hours parked (0-9): $'
msg_howmany db 'How many vehicles (1-9): $'
msg_full    db 'Parking is full!',13,10,'$'
msg_dup     db 'Vehicle already parked.',13,10,'$'
msg_nf      db 'Vehicle not found.',13,10,'$'
msg_slot    db 'Parked in slot: $'
msg_exit    db 'Vehicle exited.',13,10,'$'
msg_charge  db 'Parking charge: Rs $'

.code
mov ax, @data
mov ds, ax

print_string macro text
    lea dx, text
    mov ah, 9
    int 21h
endm

print_digit macro reg
    mov dl, reg
    add dl, '0'
    mov ah, 2
    int 21h
endm

start:
    print_string msg_menu
    call read_digit
    cmp cl, 1
    jne m2
    call vehicle_entry
    jmp start
m2:
    cmp cl, 2
    jne m3
    call vehicle_exit
    jmp start
m3:
    cmp cl, 3
    jne m4
    call calc_charges
    jmp start
m4:
    cmp cl, 4
    jne m0
    call bulk_entry
    jmp start
m0:
    cmp cl, 0
    jne start
    mov ah, 4Ch
    int 21h

bulk_entry proc
    print_string msg_howmany
    call read_digit
    mov bulk_left, cl
be_loop:
    cmp bulk_left, 0
    je be_done
    call vehicle_entry
    dec bulk_left
    cmp count, MAX_SLOTS
    jb be_loop
be_done:
    ret
bulk_entry endp

vehicle_entry proc
    cmp count, MAX_SLOTS
    jb ve_ok
    print_string msg_full
    ret
ve_ok:
    print_string msg_enter
    call read_vehicle
    mov al, buf
    cmp al, '$'
    je ve_ok
    call find_vehicle
    cmp al, 1
    jne ve_new
    print_string msg_dup
    ret
ve_new:
    mov slot_no, 0
    lea dx, vehicle_no
ve_find:
    mov bl, slot_no
    mov bh, 0
    cmp slots[bx], 0
    je ve_found
    inc slot_no
    add dx, 9
    jmp ve_find
ve_found:
    mov slots[bx], 1
    mov di, dx
    lea si, buf
ve_copy:
    mov al, [si]
    mov [di], al
    inc si
    inc di
    cmp al, '$'
    jne ve_copy
    inc count
    print_string msg_slot
    mov al, slot_no
    inc al
    mov ah, 0
    call print_number
    call newline
    ret
vehicle_entry endp

vehicle_exit proc
    print_string msg_enter
    call read_vehicle
    call find_vehicle
    cmp al, 1
    je vx_found
    print_string msg_nf
    ret
vx_found:
    call calc_charges
    mov bl, slot_no
    mov bh, 0
    mov slots[bx], 0
    dec count
    print_string msg_exit
    ret
vehicle_exit endp

calc_charges proc
    print_string msg_hours
    call read_digit
    print_string msg_charge
    mov ax, 0
cc_loop:
    cmp cl, 0
    je cc_done
    add ax, RATE
    dec cl
    jmp cc_loop
cc_done:
    call print_number
    call newline
    ret
calc_charges endp

find_vehicle proc
    mov slot_no, 0
    lea dx, vehicle_no
fv_loop:
    cmp slot_no, MAX_SLOTS
    je fv_no
    mov bl, slot_no
    mov bh, 0
    cmp slots[bx], 0
    je fv_next
    mov di, dx
    lea si, buf
fv_cmp:
    mov al, [si]
    cmp al, [di]
    jne fv_next
    cmp al, '$'
    je fv_yes
    inc si
    inc di
    jmp fv_cmp
fv_yes:
    mov al, 1
    ret
fv_next:
    inc slot_no
    add dx, 9
    jmp fv_loop
fv_no:
    mov al, 0
    ret
find_vehicle endp

read_vehicle proc
    lea si, buf
    mov cx, 8
rv_loop:
    mov ah, 1
    int 21h
    cmp al, 13
    je rv_done
    mov [si], al
    inc si
    loop rv_loop
rv_flush:
    mov ah, 1
    int 21h
    cmp al, 13
    jne rv_flush
rv_done:
    mov al, '$'
    mov [si], al
    call newline
    ret
read_vehicle endp

read_digit proc
rd_again:
    mov ah, 1
    int 21h
    cmp al, '0'
    jb rd_again
    cmp al, '9'
    ja rd_again
    sub al, '0'
    mov cl, al
    call newline
    ret
read_digit endp

print_number proc
    mov bh, 0
pn_t:
    cmp ax, 10
    jb pn_u
    sub ax, 10
    inc bh
    jmp pn_t
pn_u:
    mov cl, al
    cmp bh, 0
    je pn_c
    print_digit bh
pn_c:
    print_digit cl
    ret
print_number endp

newline proc
    mov dl, 10
    mov ah, 2
    int 21h
    mov dl, 13
    mov ah, 2
    int 21h
    ret
newline endp

end