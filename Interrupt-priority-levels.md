(from [The Book](http://www.amazon.com/Implementation-Operating-paperback-Addison-Wesley-Systems/dp/0132317923), chapter 4.3)

When the top half of the kernel accesses resources that are shared with the bottom half of the kernel, it must prevent the bottom half from running while it is using the resource. Although interrupt priorities are machine dependent, most implementations of 4.4BSD order them according to the table:

Name           | Blocks                          | Status                   | 
---------------|---------------------------------|---------------------------
spl0()         | nothing (normal operating mode) | `00 0000 00-- ---- ---1` |
splsoftclock() | low-priority clock processing   | `00 0000 01-- ---- ---1` |
splnet()       | network protocol processing     | `00 0000 10-- ---- ---1` |
splbio()       | disk controllers                | `00 0000 11-- ---- ---1` |
splimp()       | network device controllers      | `00 0001 00-- ---- ---1` |
spltty()       | terminal multiplexers           | `00 0001 01-- ---- ---1` |
splclock()     | high-priority clock processing  | `00 0001 10-- ---- ---1` |
splhigh()      | all interrupt activity          | `-- ---- ---- ---- ---0` |

To block interrupt routines at and below a certain priority level, a critical section must make an appropriate _set-priority-level_ call. All the set-priority-level calls return  the previous priority level. When the critical section is done, the priority is returned to its previous level using `splx()`. For example, when a process needs to manipulate a terminal's data queue, the code that accesses the queue is written in the following style:

    s = spltty();        /* raise priority to block tty processing */
     ...                 /* manipulate tty */
    splx(s);             /* reset priority level to previous value */
