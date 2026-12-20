# the int signal in term

key like \n may be a char and also a signal for the str lib func
whether this char is read is base on the func itself

note: enter is diff with shift+enter

# fgets
```
	this read form file(linux concept)
	and it need a range
	and this recv the \n as the signal also a char to read
	at the end before \0
	so it is
	hidsd\n\0
	
	this func read most size-1 char
	
	this func garantee the last char is \0
```

# strcat
```
	this will cover the \0 in the str_des
```

# puts
```
	this will add \n
```
# fputs
```
	this will ignore the \0, and do not write it
```

# scanf
```
	it will skip the space \n first
	and stop when meet them agian
	
	this func will app a \0 to the targert char *p
```

## clean the stdin buf
```
void clean_stdin_buf(){
    static char c;
    while ((c = getchar()) != '\n' && c != EOF) {}
}
```
# FILE
r read only
w if null creat if true set the content to zero
a if null creat if true append

r+ read & write
w+ write & read
a+ app & read(read from start write form)

## fseek

stream
offset : offset base on whence. (choose a SEEK blow and decide whether to offset N bytes)
whence : SEEK_SET SEEK_CUR SEEK_END



## file io for char str
## file io for bin
```
fread & fwrite
```
![[iofunc_fread_fwrite.png]]
### write a calloc blk
how to write a calloc blk? does sizeof reach its end?
can i sizeof(ptr_malloc)?

### prepare and read a struct form file
if the file is open before, remember to set the seek.


