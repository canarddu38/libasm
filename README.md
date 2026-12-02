# libasm
42 advanced project - The aim of this project is to become familiar with assembly language.

## Usage

build
```bash
make
```

or with bonuses
```bash
make bonus
```

---

Compile and launch [test suite](./tests/test.c)
```bash
make test
```

## Features
- [x] `int ft_strlen(const char *str)`:
	- Returns the total length of the given string.
- [x] `int ft_strcpy(char *dst, const char *src)`:
	- Copy a source string to a destination.
- [x] `int ft_strcmp(const char *s1, const char *s2)`:
	- Compare s1 and s2 and return the ascii difference of their first character not in common.
- [x] `int ft_write(unsigned int fd, const char *buf, size_t count)`:
	- Simple write syscall.
- [x] `int ft_read(unsigned int fd, char *buf, size_t count)`:
	- Simple read syscall.
- [x] `char *ft_strdup(const char *s)`:
	- Duplicate a string to heap memory.
- [x] `void *ft_calloc(size_t nmemb, size_t size)`:
	- Allocates `nmemb * size` null bytes in heap. 

## References
- [math.hws.edu registers](https://math.hws.edu/eck/cs220/f22/registers.html)
- [blog.rchapman.org syscall table](https://blog.rchapman.org/posts/Linux_System_Call_Table_for_x86_64/)
