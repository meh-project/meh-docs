# time

## Functions

### fn MonthName(m:int64) string
MonthName returns the full name of month m (1-12), or "" when out of range.
### fn MonthAbbr(m:int64) string
MonthAbbr returns the three-letter English abbreviation of month m (1-12),
or "" when out of range.
### fn WeekdayName(w:int64) string
WeekdayName returns the full name of weekday w (0-6, Sunday = 0), or ""
when out of range.
### fn WeekdayAbbr(w:int64) string
WeekdayAbbr returns the three-letter English abbreviation of weekday w
(0-6, Sunday = 0), or "" when out of range.
### fn IsLeap(y:int64) bool
IsLeap reports whether year y is a leap year in the Gregorian calendar.
### fn IsValidDate(year:int64, month:int64, day:int64) bool
IsValidDate reports whether day is valid in month of the proleptic Gregorian
year.
### fn DaysIn(y:int64, m:int64) int64
DaysIn returns the number of days in month m (1-12) of year y, handling
February in leap years.
### fn ComponentsUTC(epoch:int64) list:int64
ComponentsUTC decomposes a Unix timestamp into
[year, month, day, hour, minute, second, weekday, yearday] in UTC.
Weekday uses Sunday = 0 and yearday uses January 1 = 0.
### fn UnixUTC(year:int64, month:int64, day:int64, hour:int64, minute:int64, second:int64) int64, error
UnixUTC converts a proleptic Gregorian UTC date and time to signed Unix
seconds. Months, days, clock fields and leap seconds are validated; dates
outside the int64 Unix range return an error.
## Constants

### const Nano:int64
Durations are counted in nanoseconds, like Go's time.Duration: Nano is one
nanosecond and Day is 24 * Hour. Multiplying a count by a duration yields
the span in nanoseconds.
### const Micro:int64
Micro is one microsecond in nanoseconds.
### const Milli:int64
Milli is one millisecond in nanoseconds.
### const Second:int64
Second is one second in nanoseconds.
### const Minute:int64
Minute is 60 * Second nanoseconds.
### const Hour:int64
Hour is 60 * Minute nanoseconds.
### const Day:int64
Day is 24 * Hour nanoseconds.
### const Week:int64
Week is seven days in nanoseconds.
