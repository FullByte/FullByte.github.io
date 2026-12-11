---
date: 2023-12-22
modified: 2026-12-11
description: UTC and clock pitfalls, Gregorian weekday calculations, time-zone mappings, calendars, and age conventions.
tags:
- Tech
- Standards
---

# Time

In search of the perfect date...

![xkcd_iso_8601](https://imgs.xkcd.com/comics/iso_8601.png) ![perfect-date](_perfect-date.webp)

Nice post about time:

- <https://ourworldindata.org/time-use>

## Falsehoods

### Falsehoods about Time

Some practical facts and cautions, correcting several overbroad claims in the older reference:

- **UTC** means Coordinated Universal Time. It is an international time scale, not a local clock defined by longitude.
- **GMT** is not simply UTC's former name. GMT has historical astronomical meanings and is also used as a civil time-zone label; UTC is an atomic time scale adjusted in relation to Earth's rotation.
- A zone's offset can change with date and political decisions. Australian Eastern Standard Time (**AEST**, UTC+10:00) gives 20:00 AEST for 10:00 UTC on the same day. `EST` is ambiguous and should not identify the zone.
- Daylight saving does not change UTC. The UK normally uses GMT/UTC+00:00 in winter and BST/UTC+01:00 in summer.
- Under the existing leap-second arrangement, UTC is kept within 0.9 seconds of **UT1**, an Earth-rotation time scale, not a generic measure of "physical reality." Leap seconds may be positive or negative and are scheduled at the end of a UTC month, with preference for December and June.
- IERS announces leap-second decisions through Bulletin C, normally about six months ahead. Do not predict exact future leap-second dates. The [2022 CGPM resolution](https://www.bipm.org/en/cgpm-2022/resolution-4) calls for increasing the permitted UT1−UTC difference by or before 2035; check current implementation guidance rather than assuming today's rule is permanent.
- **POSIX/Unix time** counts seconds relative to 1970-01-01T00:00:00Z with each day accounted for as 86,400 seconds; it does not uniquely encode a leap second. Local time zones and daylight-saving rules affect its presentation, not the epoch.
- POSIX does **not** mandate that every implementation replay the preceding second in exactly this way. Repetition, stepping, and smearing are implementation/configuration-dependent. This is one illustrative repeated-second sequence:

```text
59.00
59.25
59.50
59.75
59.00 ← replay
59.25
59.50
59.75
00.00 ← increment
00.25
```

POSIX's 86,400-second-day accounting is not a claim that every UTC or local civil day has that duration. A wall clock is not guaranteed to advance strictly or continuously; an NTP client and its kernel may handle leap indications differently.

- For **elapsed durations and timeouts**, use an appropriate monotonic clock, such as `clock_gettime(CLOCK_MONOTONIC)`, not `gettimeofday()` or Unix wall time. Consecutive monotonic readings can be equal because of resolution; suspend behavior depends on the selected clock.
- For **instants**, store a clearly specified representation, such as a UTC timestamp or an epoch value with explicit units, precision, and range. RFC 3339 timestamps with `Z` or an offset are useful for logs.
- For **future local schedules**, birthdays, and calendar rules, retain the required local date/time and IANA zone identifier. An offset alone does not preserve future daylight-saving rules; time zones are not merely a presentation-layer concern.
- MySQL `DATETIME` is a temporal type, not a stored display-format string. It holds a civil date/time without implicit session-zone conversion. `TIMESTAMP` uses UTC/session-zone conversion; ranges depend on the database version. `UNIX_TIMESTAMP()` and `FROM_UNIXTIME()` also involve session-zone interpretation, so replacing every temporal column with an integer is not a general fix.
- Hardware clocks drift, and synchronization can step wall time backwards or forwards or slew its rate. Programs should tolerate these changes; network clocks need not agree.
- Velocity and gravity affect comparisons between clocks; GPS accounts for relativistic effects. Do not interpret an ordinary timestamp difference as an exact physical-duration measurement.
- Include an offset/zone when communicating an **instant**. A zone-free date or local time is nevertheless useful when that is the intended data, such as a birthday or opening hour.
- NTP **stepping** changes wall time abruptly; **slewing** adjusts its rate. The chosen behavior and thresholds depend on the implementation and configuration, not a universal rule that slewing is always preferred.

Sources:

- <https://blog.wesleyac.com/posts/timezone-bullshit>
- [POSIX definitions](https://pubs.opengroup.org/onlinepubs/9799919799/basedefs/V1_chap04.html)
- [IERS Bulletin C](https://www.iers.org/IERS/EN/Publications/Bulletins/bulletins.html)
- [MySQL temporal types](https://dev.mysql.com/doc/refman/8.0/en/datetime.html)

### Falsehoods about Dates

This is a historical/community counterexample checklist, not a formal specification. These assumptions become unsafe when applied without a defined calendar, time scale, API, or jurisdiction. Some are valid within a narrower domain: for example, `24:12:34` is not a valid ISO 8601 civil time, but can describe a duration of more than 24 hours. ISO 8601's end-of-day `24:00:00` notation is also different from RFC 3339, which restricts the hour to 00–23.

- 24:12:34 is an invalid time
- A given date and/or time unambiguously identifies a unique moment.
- A time stamp of sufficient precision can safely be considered unique.
- A timestamp represents the time that an event actually occurred.
- A week (or a month) always begins and ends in the same year.
- A week always begins and ends in the same month.
- All measurements of time on a given clock will occur within the same frame of reference.
- Any 24-hour period will always begin and end in the same day (or week, or month).
- Britain uses GMT.
- But at least the numerical difference between the displayed and stored year will be less than 2
- But if you print a date time, you can write the numbers character for character, without needing to backtrack
- But it will work, if both years are leap years
- But you can ignore the millisecond fraction, if it is less than 0.5
- Changes in the offsets between time zones will occur with plenty of advance notice.
- Contiguous timezones are no more than an hour apart. (aka we don’t need to test what happens to the avionics when you fly over the International Date Line)
- Daylight Saving Time (DST) starts/ends on the same date everywhere
- Daylight saving time always adjusts by an hour.
- Daylight saving time happens at the same time every year.
- Daylight saving time happens at the same time in every time zone.
- Days begin in the morning.
- DST is always an advancement by 1 hour
- Each calendar date is followed by the next in sequence, without skipping.
- Every integer is a theoretical possible year
- February is always 28 days long.
- GMT and UTC are the same timezone.
- Holidays span an integer number of whole days.
- Human-readable dates can be specified in universally understood formats such as 05/07/11.
- I can easily maintain a timezone list myself
- If a process runs for n seconds and then terminates, approximately n seconds will have elapsed on the system clock at the time of termination.
- If the server clock and the client clock are not in synch, they will at least always be out of synch by a consistent number of seconds.
- If the system clock is incorrect, it will at least always be off by a consistent number of seconds.
- If you convert a timestamp with millisecond precision to a date time with second precision, you can safely ignore the millisecond fractions
- If you create two date objects right beside each other, they’ll represent the same time. (a fantastic Heisenbug generator)
- If you display a datetime, the displayed time has the same second part as the stored time
- If you have a date in a correct YYYY-MM-DD format, the year consists of four characters
- If you merge two dates, by taking the month from the first and the day/year from the second, you get a valid date
- If you parse a date time, you can read the numbers character for character, without needing to backtrack
- If you take a w3c published algorithm for adding durations to dates, it will work in all cases.
- It will be easy to calculate the duration of x number of hours and minutes from a particular point in time.
- It will never be necessary to set the system time to any value other than the correct local time.
- It’s possible to establish a total ordering on timestamps that is useful outside your system.
- Leap years occur every 4 years.
- Months have either 28, 29, 30, or 31 days.
- Months have either 30 or 31 days.
- My software is only used internally/locally, so I don’t have to worry about timezones
- My software stack will handle it without me needing to do anything special
- Non leap years will never contain a leap day.
- OK, historical oddities aside, the offsets between two time zones won’t change in the future.
- Okay, quarter hours.
- Okay, seconds, but it will be a consistent difference if we ignore DST.
- One hour is as long as the next in all time systems.
- One minute on the system clock has exactly the same duration as one minute on any other clock
- Or the same year
- Reading the client’s clock and comparing to UTC is a good way to determine their timezone
- Testing might require setting the system time to a value other than the correct local time but it will never be necessary to do so in production.
- The day before Saturday is always Friday.
- The day of the month always advances contiguously from N to either N+1 or 1, with no discontinuities.
- The difference between the current time and one week from the current time is always 7 \* 86400 seconds.
- The difference between two timestamps is an accurate measure of the time that elapsed between them.
- The duration of one minute on the system clock will be pretty close to the duration of one minute on most other clocks.
- The duration of one minute on the system clock would never be more than an hour.
- The fact that a date-based function works now means it will work on any date.
- The local time offset (from UTC) will not change during office hours.
- The machine that a program runs on will always be in the GMT time zone.
- The offsets between two time zones will remain constant.
- The precision of the data type returned by a getCurrentTime() function is the same as the precision of that function.
- The same month has the same number of days in it everywhere!
- The second of two subsequent calls to a getCurrentTime() function will return a larger result.
- The server clock and the client clock will always be set to around the same time.
- The server clock and the client clock will always be set to the same time.
- The server clock and the client clock will use the same time zone.
- The smallest unit of time is one second.
- The software stack will/won’t try to automatically adjust for timezone/DST
- The software will never run on a space ship that is orbiting a black hole.
- The standard library supports negative years and years above 10000.
- The system clock will always be set to a time that is not wildly different from the correct local time.
- The system clock will always be set to the correct local time.
- The system clock will never be set to a time that is in the distant past or the far future.
- The time on the server clock and time on the client clock would never be different by a matter of decades.
- The Time zone in which a program has to run will never change.
- The weekend consists of Saturday and Sunday.
- There are 60 seconds in every minute.
- There are always 24 hours in a day.
- There are only 24 time zones
- There is a leap year every year divisible by 4.
- There is only one calendar system in use at one time.
- There will never be a change to the time zone in which a program has to run in production.
- Thread.sleep(1000) sleeps for >= 1000 milliseconds.
- Thread.sleep(1000) sleeps for 1000 milliseconds.
- Time always goes forwards.
- Time has no beginning and no end.
- Time passes at the same speed on top of a mountain and at the bottom of a valley.
- Time stamps will always be specified in a commonly-understood format like 1339972628 or 133997262837.
- Time stamps will always be specified in the same format.
- Time stamps will always have the same level of precision.
- Time zones always differ by a whole hour
- Time zones are always whole hours away from UTC
- Timestamps always advance monotonically.
- Two subsequent calls to a getCurrentTime() function will return distinct results.
- Two timezones that differ will differ by an integer number of half hours.
- Two-digit years should be somewhere in the range 1900-2099
- Unix time is completely ignorant about anything except seconds.
- Unix time is the number of seconds since Jan 1st 1970.
- Weeks start on Monday.
- Years have 365 days.
- Years have 365 or 366 days.
- You can calculate when leap seconds will be added.
- You can determine the time zone from the city/town.
- You can determine the time zone from the state/province.
- You can wait for the clock to reach exactly HH:MM:SS by sampling once a second.
- You will never have to parse a format like ---12Z or P12Y34M56DT78H90M12.345S

Sources:

- <https://infiniteundo.com/post/25326999628/falsehoods-programmers-believe-about-time>
- <https://gist.github.com/timvisee/fcda9bbdff88d45cc9061606b4b923ca>

## Calculate the day of the week

For a **valid Gregorian date**, add the day number and the month, year, and century codes below. This is not a sum of the individual digits of the date. It also works for the **proleptic Gregorian calendar** before 1582; historical local dates may instead use the Julian calendar or have a different calendar-adoption date.

In this example today's date is 15. June 2023:

Day = just today's day e.g. 15 of June

Month = the number of below table e.g. for June = 3

| Value | Month |
|-------|-------|
| 6     | Jan   |
| 2     | Feb   |
| 2     | Mar   |
| 5     | Apr   |
| 0     | May   |
| 3     | Jun   |
| 5     | Jul   |
| 1     | Aug   |
| 4     | Sep   |
| 6     | Oct   |
| 2     | Nov   |
| 4     | Dec   |

Year code = the number in the table below, e.g. for 2023 = 0. This table is an excerpt for final year digits 00–27; the formula below covers 00–99.

| Value | Year           |
|-------|----------------|
| 0     | 00, 06, 17, 23 |
| 1     | 01, 07, 12, 18 |
| 2     | 02, 13, 19, 24 |
| 3     | 03, 08, 14, 25 |
| 4     | 09, 15, 20, 26 |
| 5     | 04, 10, 21, 27 |
| 6     | 05, 11, 16, 22 |

When calculating the year, either memorize the table or calculate the value using the last two digits e.g. for 2023 = 23.
Take 23, divide it by 4, and round down, then add it back to itself. Eg. 23/4 = 5 (rounded down). Adding this to itself we get 28 (23+5).
Now, we get the remainder after dividing by 7. In our case of 28, the remainder after division by 7 is 0.

For 1900–1999, add a century code of 1. For 2000–2099, add 0. For other centuries use this overview:

| Century | add this |
|---------|----------|
| 1500s   | 1        |
| 1600s   | 0        |
| 1700s   | 5        |
| 1800s   | 3        |
| 1900s   | 1        |
| 2000s   | 0        |
| 2100s   | 5        |
| 2200s   | 3        |
| 2300s   | 1        |
| 2400s   | 0        |
| 2500s   | 5        |
| 2600s   | 3        |

If the date is January or February of a leap year, **subtract 1 before taking the final remainder**. Gregorian leap years are divisible by 4, except century years must also be divisible by 400: 2000 and 2400 are leap years; 1900 and 2100 are not. Here is a list of leap years from 1804–2400:

| Years | Years | Years | Years | Years | Years |
|-------|-------|-------|-------|-------|-------|
| 1804  | 1904  | 2004  | 2104  | 2204  | 2304  |
| 1808  | 1908  | 2008  | 2108  | 2208  | 2308  |
| 1812  | 1912  | 2012  | 2112  | 2212  | 2312  |
| 1816  | 1916  | 2016  | 2116  | 2216  | 2316  |
| 1820  | 1920  | 2020  | 2120  | 2220  | 2320  |
| 1824  | 1924  | 2024  | 2124  | 2224  | 2324  |
| 1828  | 1928  | 2028  | 2128  | 2228  | 2328  |
| 1832  | 1932  | 2032  | 2132  | 2232  | 2332  |
| 1836  | 1936  | 2036  | 2136  | 2236  | 2336  |
| 1840  | 1940  | 2040  | 2140  | 2240  | 2340  |
| 1844  | 1944  | 2044  | 2144  | 2244  | 2344  |
| 1848  | 1948  | 2048  | 2148  | 2248  | 2348  |
| 1852  | 1952  | 2052  | 2152  | 2252  | 2352  |
| 1856  | 1956  | 2056  | 2156  | 2256  | 2356  |
| 1860  | 1960  | 2060  | 2160  | 2260  | 2360  |
| 1864  | 1964  | 2064  | 2164  | 2264  | 2364  |
| 1868  | 1968  | 2068  | 2168  | 2268  | 2368  |
| 1872  | 1972  | 2072  | 2172  | 2272  | 2372  |
| 1876  | 1976  | 2076  | 2176  | 2276  | 2376  |
| 1880  | 1980  | 2080  | 2180  | 2280  | 2380  |
| 1884  | 1984  | 2084  | 2184  | 2284  | 2384  |
| 1888  | 1988  | 2088  | 2188  | 2288  | 2388  |
| 1892  | 1992  | 2092  | 2192  | 2292  | 2392  |
| 1896  | 1996  | 2096  | 2196  | 2296  | 2396  |
|       | 2000  |       |       |       | 2400  |

So finally, in our example we add 15+3+0+0+0 = 18 and get the remainder when dividing the result by 7 = 4.

According to the table below 4 = Thursday so 15. June 2023 was a Thursday :)

| Value | Day of the week |
|-------|-----------------|
| 0     | Sunday          |
| 1     | Monday          |
| 2     | Tuesday         |
| 3     | Wednesday       |
| 4     | Thursday        |
| 5     | Friday          |
| 6     | Saturday        |

The full formula looks like this:

```text
y = final two digits of the year
year_code = (y + floor(y / 4)) mod 7
century_code = [0, 5, 3, 1][floor(year / 100) mod 4]
leap_correction = 1 only for January/February of a Gregorian leap year; otherwise 0
weekday = (day + month_code + year_code + century_code - leap_correction) mod 7
```

The result uses Sunday = 0 through Saturday = 6. Use a non-negative modulo operation if the programming language distinguishes it from a signed remainder. Do not feed an invalid date such as 1900-02-29 into the calculation.

## Standards

### Time zone

Some links to time zone standards:

- ISO 8601 Wikipedia <https://en.wikipedia.org/wiki/ISO_8601>
- ISO 8601 <https://www.iso.org/obp/ui/#iso:std:iso:8601:-1:ed-1:v1:en>
- ISO Weekdate Wikipedia <https://en.wikipedia.org/wiki/ISO_week_date>
- RFC 3339 <https://www.rfc-editor.org/rfc/rfc3339>
- Extended Date/Time Format (EDTF): <https://www.loc.gov/standards/datetime/>

A selected list of legacy Windows time-zone IDs, mapped to the **global exemplars in [Unicode CLDR 48](https://github.com/unicode-org/cldr/blob/release-48/common/supplemental/windowsZones.xml)**. The old numeric indices are retained for reference, not as portable identifiers.

Offsets are a **snapshot at 2026-12-11 12:00 UTC**, including daylight saving where applicable, not permanent "standard time" offsets. Windows-to-IANA mapping is not one-to-one; use territory-specific CLDR mappings when choosing a zone for a particular country. Some published CLDR exemplars use accepted IANA aliases, such as `America/Godthab` (Nuuk) and `Asia/Calcutta` (Kolkata). The old Mid-Atlantic label has no global exemplar in this CLDR edition.

| Legacy index | Windows time-zone ID | UTC offset at snapshot | Representative location | IANA exemplar/alias |
|--------------|----------------------|------------------------|-------------------------|---------------------|
| 10 | Azores Standard Time | UTC-01:00 | Azores | Atlantic/Azores |
| 12 | Cape Verde Standard Time | UTC-01:00 | Cape Verde | Atlantic/Cape_Verde |
| 43 | Mid-Atlantic Standard Time | — (no CLDR exemplar) | Historical Mid-Atlantic label | Atlantic/South_Georgia (historical example only) |
| 27 | E. South America Standard Time | UTC-03:00 | Sao Paulo | America/Sao_Paulo |
| 58 | SA Eastern Standard Time | UTC-03:00 | Cayenne | America/Cayenne |
| 35 | Greenland Standard Time | UTC-02:00 | Nuuk | America/Godthab |
| 51 | Newfoundland Standard Time | UTC-03:30 | St Johns | America/St_Johns |
| 06 | Atlantic Standard Time | UTC-04:00 | Halifax | America/Halifax |
| 60 | SA Western Standard Time | UTC-04:00 | La Paz | America/La_Paz |
| 17 | Central Brazilian Standard Time | UTC-04:00 | Cuiaba | America/Cuiaba |
| 54 | Pacific SA Standard Time | UTC-03:00 | Santiago | America/Santiago |
| 59 | SA Pacific Standard Time | UTC-05:00 | Bogota | America/Bogota |
| 28 | Eastern Standard Time | UTC-05:00 | New York | America/New_York |
| 70 | US Eastern Standard Time | UTC-05:00 | Indianapolis | America/Indianapolis |
| 15 | Central America Standard Time | UTC-06:00 | Guatemala | America/Guatemala |
| 21 | Central Standard Time | UTC-06:00 | Chicago | America/Chicago |
| 22 | Central Standard Time (Mexico) | UTC-06:00 | Mexico City | America/Mexico_City |
| 11 | Canada Central Standard Time | UTC-06:00 | Regina | America/Regina |
| 71 | US Mountain Standard Time | UTC-07:00 | Phoenix | America/Phoenix |
| 45 | Mountain Standard Time (Mexico) | UTC-07:00 | Mazatlan | America/Mazatlan |
| 44 | Mountain Standard Time | UTC-07:00 | Denver | America/Denver |
| 55 | Pacific Standard Time | UTC-08:00 | Los Angeles | America/Los_Angeles |
| 02 | Alaskan Standard Time | UTC-09:00 | Anchorage | America/Anchorage |
| 38 | Hawaiian Standard Time | UTC-10:00 | Honolulu | Pacific/Honolulu |
| 61 | Samoa Standard Time | UTC+13:00 | Apia | Pacific/Apia |
| 36 | Greenwich Standard Time | UTC+00:00 | Reykjavik | Atlantic/Reykjavik |
| 34 | GMT Standard Time | UTC+00:00 | London | Europe/London |
| 75 | W. Europe Standard Time | UTC+01:00 | Berlin | Europe/Berlin |
| 18 | Central Europe Standard Time | UTC+01:00 | Budapest | Europe/Budapest |
| 56 | Romance Standard Time | UTC+01:00 | Paris | Europe/Paris |
| 19 | Central European Standard Time | UTC+01:00 | Warsaw | Europe/Warsaw |
| 74 | W. Central Africa Standard Time | UTC+01:00 | Lagos | Africa/Lagos |
| 37 | GTB Standard Time | UTC+02:00 | Bucharest | Europe/Bucharest |
| 29 | Egypt Standard Time | UTC+02:00 | Cairo | Africa/Cairo |
| 64 | South Africa Standard Time | UTC+02:00 | Johannesburg | Africa/Johannesburg |
| 32 | FLE Standard Time | UTC+02:00 | Kyiv | Europe/Kiev |
| 41 | Israel Standard Time | UTC+02:00 | Jerusalem | Asia/Jerusalem |
| 26 | E. Europe Standard Time | UTC+02:00 | Chisinau | Europe/Chisinau |
| 48 | Namibia Standard Time | UTC+02:00 | Windhoek | Africa/Windhoek |
| 05 | Arabic Standard Time | UTC+03:00 | Baghdad | Asia/Baghdad |
| 03 | Arab Standard Time | UTC+03:00 | Riyadh | Asia/Riyadh |
| 57 | Russian Standard Time | UTC+03:00 | Moscow | Europe/Moscow |
| 24 | E. Africa Standard Time | UTC+03:00 | Nairobi | Africa/Nairobi |
| 40 | Iran Standard Time | UTC+03:30 | Tehran | Asia/Tehran |
| 04 | Arabian Standard Time | UTC+04:00 | Dubai | Asia/Dubai |
| 09 | Azerbaijan Standard Time | UTC+04:00 | Baku | Asia/Baku |
| 33 | Georgian Standard Time | UTC+04:00 | Tbilisi | Asia/Tbilisi |
| 13 | Caucasus Standard Time | UTC+04:00 | Yerevan | Asia/Yerevan |
| 01 | Afghanistan Standard Time | UTC+04:30 | Kabul | Asia/Kabul |
| 30 | Ekaterinburg Standard Time | UTC+05:00 | Yekaterinburg | Asia/Yekaterinburg |
| 76 | West Asia Standard Time | UTC+05:00 | Tashkent | Asia/Tashkent |
| 39 | India Standard Time | UTC+05:30 | Kolkata | Asia/Calcutta |
| 49 | Nepal Standard Time | UTC+05:45 | Kathmandu | Asia/Katmandu |
| 47 | N. Central Asia Standard Time | UTC+07:00 | Novosibirsk | Asia/Novosibirsk |
| 16 | Central Asia Standard Time | UTC+06:00 | Bishkek | Asia/Bishkek |
| 65 | Sri Lanka Standard Time | UTC+05:30 | Colombo | Asia/Colombo |
| 46 | Myanmar Standard Time | UTC+06:30 | Yangon | Asia/Rangoon |
| 62 | SE Asia Standard Time | UTC+07:00 | Bangkok | Asia/Bangkok |
| 53 | North Asia Standard Time | UTC+07:00 | Krasnoyarsk | Asia/Krasnoyarsk |
| 23 | China Standard Time | UTC+08:00 | Shanghai | Asia/Shanghai |
| 52 | North Asia East Standard Time | UTC+08:00 | Irkutsk | Asia/Irkutsk |
| 63 | Singapore Standard Time | UTC+08:00 | Singapore | Asia/Singapore |
| 73 | W. Australia Standard Time | UTC+08:00 | Perth | Australia/Perth |
| 66 | Taipei Standard Time | UTC+08:00 | Taipei | Asia/Taipei |
| 68 | Tokyo Standard Time | UTC+09:00 | Tokyo | Asia/Tokyo |
| 42 | Korea Standard Time | UTC+09:00 | Seoul | Asia/Seoul |
| 78 | Yakutsk Standard Time | UTC+09:00 | Yakutsk | Asia/Yakutsk |
| 14 | Cen. Australia Standard Time | UTC+10:30 | Adelaide | Australia/Adelaide |
| 07 | AUS Central Standard Time | UTC+09:30 | Darwin | Australia/Darwin |
| 25 | E. Australia Standard Time | UTC+10:00 | Brisbane | Australia/Brisbane |
| 08 | AUS Eastern Standard Time | UTC+11:00 | Sydney | Australia/Sydney |
| 77 | West Pacific Standard Time | UTC+10:00 | Port Moresby | Pacific/Port_Moresby |
| 67 | Tasmania Standard Time | UTC+11:00 | Hobart | Australia/Hobart |
| 72 | Vladivostok Standard Time | UTC+10:00 | Vladivostok | Asia/Vladivostok |
| 20 | Central Pacific Standard Time | UTC+11:00 | Guadalcanal | Pacific/Guadalcanal |
| 50 | New Zealand Standard Time | UTC+13:00 | Auckland | Pacific/Auckland |
| 31 | Fiji Standard Time | UTC+12:00 | Fiji | Pacific/Fiji |
| 69 | Tonga Standard Time | UTC+13:00 | Tongatapu | Pacific/Tongatapu |

#### Lunar Standard Time (LST)

The following is an **informal proposed lunar calendar**, preserved as a curiosity, not an internationally adopted time standard or a model of relativistic clock rates. It is different from [NASA's work on Coordinated Lunar Time (LTC)](https://www.nasa.gov/solar-system/moon/nasa-to-develop-lunar-time-standard-for-exploration-initiatives/).

In this scheme, the lunar year consists of twelve "days," named after the twelve Apollo moonwalkers. Each day has 30 cycles, each cycle 24 moon-hours, each hour 60 moon-minutes, and each minute 60 moon-seconds. The ∇ symbol separates its date and time: `Year-Day-Cycle ∇ Hour:Minute:Second`, for example `55-11-14 ∇ 14:36:49`. These are scheme-specific units, not ordinary Earth days or SI units.

The inherited conversion figures below are unverified descriptions of this proposal, not values to use for physical clock conversion.

| Measure | Terrestrial Time       | Proposed Lunar Time |
|---------|------------------------|------------------|
| seconds | 1                      | 0.9843529666671  |
| minute  | 60 terrestrial seconds | 60 lunar seconds |
| hour    | 60 terrestrial minutes | 60 lunar minutes |
| day     | 24 terrestrial hours   | 30 lunar cycles* |
| year    | 365 days               | 12 lunar days    |

Each scheme-day is named after one of the twelve Apollo moonwalkers. The final column numbers the 30 **cycles**, not another set of days:

| Day    | Name      | Cycles |
|--------|-----------|------|
| Day 1  | Armstrong | 1-30 |
| Day 2  | Aldrin    | 1-30 |
| Day 3  | Conrad    | 1-30 |
| Day 4  | Bean      | 1-30 |
| Day 5  | Shepard   | 1-30 |
| Day 6  | Mitchell  | 1-30 |
| Day 7  | Scott     | 1-30 |
| Day 8  | Irwin     | 1-30 |
| Day 9  | Young     | 1-30 |
| Day 10 | Duke      | 1-30 |
| Day 11 | Cernan    | 1-30 |
| Day 12 | Schmitt   | 1-30 |

Away from the poles, a lunar solar day is roughly 29.5 Earth days, often giving about two weeks of daylight followed by two weeks of darkness; latitude and terrain matter. This synodic period differs from the approximately 27.3-day orbital period. The scheme chooses July 21, 1969, 02:56:15 UTC, around Armstrong's first step, as `Year 1, day 1, cycle 1, 00:00:00`; this is its chosen epoch, not a universal lunar calendar.

#### Metric Time

This table describes **decimal civil time**, not the SI definition of time or ordinary metric prefixes such as milliseconds. For a conventional 86,400-SI-second day, one decimal second is 0.864 SI seconds, one decimal minute is 86.4 SI seconds, and one decimal hour is 8,640 SI seconds. Actual local civil days need not last 86,400 seconds.

| Measure | Conventional civil-time division | Decimal civil-time division |
|---------|---------------------------------------------|----------------------------------------------|
| day | 24 hours or 1,440 minutes or 86,400 SI seconds | 10 decimal hours or 1,000 decimal minutes or 100,000 decimal seconds |
| hour | 60 conventional minutes or 3,600 SI seconds | 100 decimal minutes or 10,000 decimal seconds (= 8,640 SI seconds) |
| minute | 60 SI seconds | 100 decimal seconds (= 86.4 SI seconds) |

Sources:

- <https://en.wikipedia.org/wiki/Metric_time>
- <https://en.wikipedia.org/wiki/Decimal_time>
- <https://timeity.com/metric-time/>

### Calendar

List of calendars: <https://en.wikipedia.org/wiki/List_of_calendars>

Selected calendar year labels that occur or begin during **Gregorian 2021**, preserved as a historical reference rather than a conversion algorithm. Year boundaries and era conventions vary; a single value does not necessarily cover all of January–December. Specify an exact date and calendar tradition before converting.

| Calendar                     | Year 2021                                                                                         |
|------------------------------|---------------------------------------------------------------------------------------------------|
| Gregorian calendar           | 2021 MMXXI                                                                                        |
| Ab urbe condita              | 2774                                                                                              |
| Armenian calendar            | 1470 ԹՎ ՌՆՀ                                                                                       |
| Assyrian calendar            | 6771                                                                                              |
| Bahá'í calendar              | 177–178                                                                                           |
| Balinese saka calendar       | 1942–1943                                                                                         |
| Bengali calendar             | 1428                                                                                              |
| Berber calendar              | 2971                                                                                              |
| British Regnal year          | 69 Eliz. 2 – 70 Eliz. 2                                                                           |
| Buddhist calendar            | 2565                                                                                              |
| Burmese calendar             | 1383                                                                                              |
| Byzantine calendar           | 7529–7530                                                                                         |
| Chinese calendar             | 庚子年 (Metal Rat) 4717 or 4657 — to — 辛丑年 (Metal Ox) 4718 or 4658                             |
| Coptic calendar              | 1737–1738                                                                                         |
| Discordian calendar          | 3187                                                                                              |
| Ethiopian calendar           | 2013–2014                                                                                         |
| Hebrew calendar              | 5781–5782                                                                                         |
| Hindu calendar Vikram Samvat | 2077–2078                                                                                         |
| Hindu calendar Shaka Samvat  | 1942–1943                                                                                         |
| Hindu calendar Kali Yuga     | 5121–5122                                                                                         |
| Holocene calendar            | 12021                                                                                             |
| Igbo calendar                | 1021–1022                                                                                         |
| Iranian calendar             | 1399–1400                                                                                         |
| Islamic calendar             | 1442–1443                                                                                         |
| Japanese calendar            | Reiwa 3 (令和３年)                                                                                 |
| Javanese calendar            | 1954–1955                                                                                         |
| Juche calendar               | 110                                                                                               |
| Julian calendar              | 2020–2021; Gregorian 2021-01-01 is Julian 2020-12-19 (13-day difference in this period) |
| Korean calendar              | 4354                                                                                              |
| Minguo calendar              | ROC 110 民國110年                                                                                 |
| Nanakshahi calendar          | 553                                                                                               |
| Thai solar calendar          | 2564                                                                                              |
| Tibetan calendar             | 阳金鼠年 (male Iron-Rat) 2147 or 1766 or 994 — to — 阴金牛年 (female Iron-Ox) 2148 or 1767 or 995 |
| Unix time                    | 1609459200 – 1640995199                                                                           |

### Non 7-day weeks

These are different kinds of ritual, market, historical, or fictional cycles, not a claim that each culture currently uses that length for its civil week. The Celtic/Baltic entries are unverified inherited references.

| Tradition | Cycle length | Context |
|-----------|--------------|---------|
| Bali | various | Pawukon has concurrent cycles of different lengths |
| Korea | 5 days | Market cycles, not the modern seven-day civil week |
| Java | 5 days | Pasaran market/ritual cycle alongside a seven-day week |
| Discordian | 5 days | Fictional/religious Discordian calendar |
| Akan | 6 days | Traditional cycle; do not generalize to all current calendars |
| Ancient Rome | 8 days | Nundinal market cycle |
| Burmese | 8 divisions | Astrological weekday scheme splits Wednesday; the civil week still has seven days |
| Celtic | 8 days (unverified) | Historical attribution needs a specific source |
| Baltic | 9 days (unverified) | Historical attribution needs a specific source |
| Chinese | 10 days | Xun, a ten-day division, not the modern civil week |
| Egyptian Calendar | 10 days | Ancient ten-day divisions |
| French Republican Calendar | 10 days | Historical décade |
| Aztecs | 13 days | Ritual trecena, not a universal civil week |

## Age

### Korean Age vs. International Age

Three conventions should be distinguished:

- **Full/international age** starts at zero and increases on the birthday.
- **Traditional Korean counting age** starts at one by convention and increases each January 1: `current year - birth year + 1`. This is not a literal measurement of gestation.
- **Year age** is `current year - birth year`, regardless of whether the birthday has occurred.

South Korea's full-age default for civil/administrative purposes took effect on **June 28, 2023**. It did not abolish every other statutory convention: exceptions remain, including year-based alcohol/tobacco eligibility. Do not equate "19" in a legal rule with necessarily having reached the nineteenth birthday. Traditional counting can still appear socially; `동갑 (donggap)` refers to same-age peers, often interpreted through birth year.

For the historical example of a person born in **July 2000**, in **February 2023**:

- Traditional counting age: `2023 - 2000 + 1 = 24`.
- Full/international age: **22**, not 23, because the July birthday has not occurred.
- Year age: `2023 - 2000 = 23`.

After the July 2023 birthday, full age is 23 while traditional counting age remains 24. The January 1 increment is already included in the traditional formula; do not apply another "New Year's adjustment."

Source: [Korea.net's explanation of the June 2023 reform](https://www.korea.net/NewsFocus/policies/view?articleId=234677).

## Fun facts

A **moment** was a medieval unit of time. The movement of a shadow on a sundial covered 40 moments in a solar hour. An hour in this case meant one twelfth of the period between sunrise and sunset. The length of a solar hour depended on the length of the day, which in turn varied with the season, so the length of a moment in modern seconds was not fixed, but on average, a moment corresponded to 90 seconds.

Fictional calendars

- [Discworld](https://en.wikipedia.org/wiki/Discworld_(world)#Calendar)
- [Middle-earth](https://en.wikipedia.org/wiki/History_of_Arda)
- [Star Trek (Stardates)](https://en.wikipedia.org/wiki/Stardate)

## Links

- 120 years of timezones: <https://blog.scottlogic.com/2021/09/14/120-years-timezone.html>
- <https://en.wikipedia.org/wiki/ISO_3166-1>
- <https://www.timeanddate.com/time/zones/>
- <https://www.iana.org/time-zones>
- <https://www.ibm.com/docs/en/workload-scheduler/8.6.0?topic=zones-complete-table-time-variable-length-notation>

Wikipedia on time, calendars and dates

- <https://en.wikipedia.org/wiki/List_of_tz_database_time_zones>
- <https://en.wikipedia.org/wiki/List_of_dates_predicted_for_apocalyptic_events>
- <https://en.wikipedia.org/wiki/List_of_unusual_units_of_measurement#Time>
- <https://en.wikipedia.org/wiki/Soviet_calendar>
- <https://en.wikipedia.org/wiki/Hanke%E2%80%93Henry_Permanent_Calendar>
