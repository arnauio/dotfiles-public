# When the time goes on waiting

Faster code doesn't help here. The wins come from making fewer trips, and from
not making the user wait for them. Try these in order: the first ones remove
work, the later ones move it.

1. **Remove the call.** Ask what each one protects or returns, and whether
   anything uses it. Look for lookups whose answer is already known, such as
   checking whether an ID that was just generated already exists.
2. **Make a cheaper check.** Let the write itself fail on a conflict instead
   of reading first. Whoever creates a value can vouch for it; don't trust a
   caller's word that a check isn't needed.
3. **Run independent calls together.** List what each step really needs from
   the one before. Steps are often in sequence only because of how the code
   was written. Permission checks still come first.
4. **Batch.** One call for many items, and no calls inside loops. Bound the
   batch, and check the size limits along the way.
5. **Move the work to the data.** Several round trips that read, change and
   write can become one operation next to the storage. It costs more to build
   and moves logic between services, so compare it with steps 1 to 4 first.
6. **Shorten the path.** Look for traffic that leaves a network and comes
   back, extra proxies and new connections per call. Measure one real trip
   before promising a saving.
7. **Answer earlier.** Do audit, notifications and refreshes after the reply,
   if losing them is acceptable and the next read still sees the write.
8. **Cache** last: it adds invalidation, and helps only when the same thing
   is read again.

## Measuring waits

- Trace dependencies within one request. If two parallel calls take 100 ms
  and 90 ms and both must finish, the wait is 100 ms. Removing the longer
  call saves just 10 ms. Measure the whole request separately.
- Medians of steps don't add up to the median of the whole. Look at slow
  requests separately, since their cause is often different.
- Time between spans is unexplained, not CPU, until something shows it.
- Split a remote call into network, queue, and the work at the other end.
- Simulated delays should run on the real client and server code, so retries,
  encoding and locking still count.
- When comparing designs, give each one the same network. A design that also
  gets a faster path is two changes.
