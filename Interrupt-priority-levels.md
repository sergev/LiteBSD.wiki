When the top half of the kernel accesses resources that are shared with the bottom half of the kernel, it must prevent the bottom half from running while it is using the resource. Although interrupt priorities are machine dependent, most implementations of 4.4BSD order them according to the table:

x | y | z
1 | 2 | 5
3 | 4 | 6