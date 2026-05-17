.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global reset_handler

/* Векторна таблиця: SP та reset */
.type vtable, %object
vtable:
  .word __stack_start // Початок стеку
  .word __hard_reset__+1 // Reset-обробник у Thumb
.size vtable, .-vtable

__hard_reset__:
  ldr r0, =__stack_start // Завантаження адреси стеку
  mov sp, r0 // Ініціалізація SP
  b __hard_reset__ // Нескінченний цикл
