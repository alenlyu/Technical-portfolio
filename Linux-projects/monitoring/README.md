# Linux Resource Utilization Lab
##### KSysGuard | Hardware monitoring

## Preface, or Why I chose this project
When a server slows down, users blame the network, the application, or the server itself, and the team wastes time guessing. This project teaches how to measure where the bottleneck actually is: CPU load, memory pressure and swapping, disk wait time, or network traffic. Once the bottleneck is clear, the team can make a targeted fix, such as adjusting the boot target to free memory on a server that does not need a graphical desktop, instead of buying hardware it does not need.

## OVERVIEW
This project taught how to measure what uses a Linux system's processor, memory, disk, and network, and how to reduce that load. **There are 5 parts**, each one creates a controlled load, observes it with a standard monitoring tool, and then returns the system to its normal state.

## Part I: Processor Utilization

The goal is to see how a CPU-heavy task changes system load.

1. **Install the build tools** (`make`, `gcc`, `gcc-c++`, `kernel-source`) with YaST (or `zypper`).
2. **Start monitoring** by running `top` in one terminal to watch the process list and load averages.
3. **Generate load** by copying the current kernel configuration and compiling the kernel in a second terminal as root.
4. **Observe** the load averages climb. The three values show averages over 1, 5, and 15 minutes, so the 1-minute value reacts first.
5. **Stop the compile** with Ctrl+C once the load is clearly high, then run `make clean` to remove the build files.
6. **Confirm recovery** by watching the load fall back down.

![Image](./img/1.jpg)

Load average is the first number I would check when a system feels slow. This task shows what high load looks like and how quickly it returns to normal after the work stops.

## Part II: Memory Utilization

This part shows how memory pressure leads to swapping.

1. **Start monitoring** with `vmstat 1`, which reports memory and swap activity every second.
2. **Watch two columns:** `si` (memory swapped in from disk) and `so` (memory swapped out to disk).
3. **Start a memory-heavy compile** with `make -j bzImage` in the kernel source directory.
4. **Observe** swap activity begin after a few minutes as RAM fills. Systems with a lot of RAM may show zeros for longer.
5. **Stop the compile** before the system becomes unresponsive, then run `make clean`.

![Image](./img/2.jpg)

Swapping is the main cause of sudden slowdowns on servers. Heavy `si` and `so` values mean the system is short on RAM. The lab also includes a warning: if you wait too long, the system can crash and need a reset.

## Part III: Hard Disk Utilization

This part measures disk activity during heavy work.

1. **Install `sysstat`**, which provides `iostat`.
2. **Identify the disk** with `lsblk`. In this virtual machine, it is `vda`.
3. **Monitor the disk** with `iostat -x 2 /dev/vda`, which reports extended statistics every two seconds.
4. **Generate disk load** with `make -j bzImage`.
5. **Watch two columns:** `iowait` (time the CPU waits for disk operations) and `system` (time spent in kernel work).
6. **Stop the compile** and confirm both values drop back down.

![Image](./img/3.jpg)

A system can look CPU-bound when the real bottleneck is disk. High `iowait` with low CPU usage points to storage as the limiting factor.

## Part IV: Network Utilization

This part visualizes network traffic in a graphical monitor.

1. **Install and open KSysGuard**, the KDE System Monitor, using `zypper install ksysguard5`.
2. **Create a new tab** named "Network" with two rows and one column.
3. **Add sensors** for the `eth0` interface: the packet counts for the receiver (upper graph) and the transmitter (lower graph), shown as digital displays.
4. **Generate traffic** by sending pings from the local machine to the address of the second network card (`10.0.0.100`) using `ping -f`.
5. **Observe** the receiver and transmitter graphs rise, then fall after stopping the ping with Ctrl+C.

![Image](./img/4.jpg)

Network problems often show up as traffic spikes or dropped packets. So having graphical monitoring makes these patterns visible.

**Important to note:** Flood ping (`-f`) sends a very large number of packets and can look like a denial-of-service attack. The lab tested it only on a local, isolated network and only on a machine you own. Never run it against systems or networks you do not control!!

## Part V: Reducing Resource Utilization

The final part shows how the boot target affects memory use.

1. **Record free memory** with `free` while the graphical desktop is running.
2. **Switch to console mode** by linking `default.target` to `multi-user.target` (runlevel 3), then reboot.
3. **Compare memory** by running `free` again after logging in to the console. The lab expects more free memory because the desktop environment is not running.
4. **Restore the graphical desktop** by switching back to `graphical.target` (runlevel 5) and rebooting.

![Image](./img/5.jpg)

I've learned that choosing what runs on a server is one of the simplest ways to reduce resource use; servers often run in console mode for this reason. The result depends on how much RAM the machine has.

## Skills I demonstrated

- **Performance analysis:** load averages, memory and swap activity, disk wait time, and network throughput
- **Monitoring tools:** `top`, `vmstat`, `iostat`, `free`, and KSysGuard
- **Systems troubleshooting:** identifying the bottleneck behind slow performance
- **Resource tuning:** changing boot targets to reduce memory use
- **Safe testing:** creating controlled load, stopping it, and restoring the original state
- **Tools:** `top`, `vmstat`, `iostat`, `free`, `sysstat`, `ksysguard5`, `make`, `gcc`, `systemd`, `zypper`, openSUSE
