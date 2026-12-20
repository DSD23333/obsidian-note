```
gcc is a main manager.
if we want to pass link args by ld's caller gcc, we need to pass like:

gcc main.c -Wl,-Map=output.map -o main
 
the _Wl,arg1,arg2 can passed to ld which is a "sub program in gcc"
```