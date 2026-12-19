package com.google.api.client.util;

import android.support.v4.media.e;
import java.io.Serializable;
import java.util.Arrays;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.TimeZone;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class DateTime implements Serializable {
    private static final long serialVersionUID = 1;
    private final boolean dateOnly;
    private final int tzShift;
    private final long value;
    private static final TimeZone GMT = TimeZone.getTimeZone("GMT");
    private static final String RFC3339_REGEX = "(\\d{4})-(\\d{2})-(\\d{2})([Tt](\\d{2}):(\\d{2}):(\\d{2})(\\.\\d{1,9})?)?([Zz]|([+-])(\\d{2}):(\\d{2}))?";
    private static final Pattern RFC3339_PATTERN = Pattern.compile(RFC3339_REGEX);

    public static class Rfc3339ParseResult implements Serializable {
        private final int nanos;
        private final long seconds;
        private final boolean timeGiven;
        private final Integer tzShift;

        /* JADX INFO: Access modifiers changed from: private */
        public DateTime toDateTime() {
            return new DateTime(!this.timeGiven, TimeUnit.SECONDS.toMillis(this.seconds) + TimeUnit.NANOSECONDS.toMillis(this.nanos), this.tzShift);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public SecondsAndNanos toSecondsAndNanos() {
            return new SecondsAndNanos(this.seconds, this.nanos);
        }

        private Rfc3339ParseResult(long j10, int i6, boolean z2, Integer num) {
            this.seconds = j10;
            this.nanos = i6;
            this.timeGiven = z2;
            this.tzShift = num;
        }
    }

    public static final class SecondsAndNanos implements Serializable {
        private final int nanos;
        private final long seconds;

        public static SecondsAndNanos ofSecondsAndNanos(long j10, int i6) {
            return new SecondsAndNanos(j10, i6);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || SecondsAndNanos.class != obj.getClass()) {
                return false;
            }
            SecondsAndNanos secondsAndNanos = (SecondsAndNanos) obj;
            return this.seconds == secondsAndNanos.seconds && this.nanos == secondsAndNanos.nanos;
        }

        public int getNanos() {
            return this.nanos;
        }

        public long getSeconds() {
            return this.seconds;
        }

        public int hashCode() {
            return java.util.Objects.hash(Long.valueOf(this.seconds), Integer.valueOf(this.nanos));
        }

        public String toString() {
            return String.format("Seconds: %d, Nanos: %d", Long.valueOf(this.seconds), Integer.valueOf(this.nanos));
        }

        private SecondsAndNanos(long j10, int i6) {
            this.seconds = j10;
            this.nanos = i6;
        }
    }

    public DateTime(Date date, TimeZone timeZone) {
        this(false, date.getTime(), timeZone == null ? null : Integer.valueOf(timeZone.getOffset(date.getTime()) / 60000));
    }

    private static void appendInt(StringBuilder sb2, int i6, int i10) {
        if (i6 < 0) {
            sb2.append('-');
            i6 = -i6;
        }
        int i11 = i6;
        while (i11 > 0) {
            i11 /= 10;
            i10--;
        }
        for (int i12 = 0; i12 < i10; i12++) {
            sb2.append('0');
        }
        if (i6 != 0) {
            sb2.append(i6);
        }
    }

    public static DateTime parseRfc3339(String str) {
        return parseRfc3339WithNanoSeconds(str).toDateTime();
    }

    public static SecondsAndNanos parseRfc3339ToSecondsAndNanos(String str) {
        return parseRfc3339WithNanoSeconds(str).toSecondsAndNanos();
    }

    private static Rfc3339ParseResult parseRfc3339WithNanoSeconds(String str) {
        int i6;
        int i10;
        int i11;
        int i12;
        Integer numValueOf;
        int i13;
        Matcher matcher = RFC3339_PATTERN.matcher(str);
        if (!matcher.matches()) {
            throw new NumberFormatException(e.q("Invalid date/time format: ", str));
        }
        int i14 = Integer.parseInt(matcher.group(1));
        int i15 = Integer.parseInt(matcher.group(2)) - 1;
        int i16 = Integer.parseInt(matcher.group(3));
        boolean z2 = matcher.group(4) != null;
        String strGroup = matcher.group(9);
        boolean z3 = strGroup != null;
        if (z3 && !z2) {
            throw new NumberFormatException(e.q("Invalid date/time format, cannot specify time zone shift without specifying time: ", str));
        }
        if (z2) {
            int i17 = Integer.parseInt(matcher.group(5));
            int i18 = Integer.parseInt(matcher.group(6));
            int i19 = Integer.parseInt(matcher.group(7));
            if (matcher.group(8) != null) {
                String strSubstring = matcher.group(8).substring(1);
                strSubstring.getClass();
                if (strSubstring.length() < 9) {
                    StringBuilder sb2 = new StringBuilder(9);
                    sb2.append(strSubstring);
                    for (int length = strSubstring.length(); length < 9; length++) {
                        sb2.append('0');
                    }
                    strSubstring = sb2.toString();
                }
                i13 = Integer.parseInt(strSubstring);
            } else {
                i13 = 0;
            }
            i12 = i13;
            i10 = i18;
            i11 = i19;
            i6 = i17;
        } else {
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
        }
        GregorianCalendar gregorianCalendar = new GregorianCalendar(GMT);
        gregorianCalendar.clear();
        gregorianCalendar.set(i14, i15, i16, i6, i10, i11);
        long timeInMillis = gregorianCalendar.getTimeInMillis();
        if (!z2 || !z3) {
            numValueOf = null;
        } else if (Character.toUpperCase(strGroup.charAt(0)) != 'Z') {
            int i20 = Integer.parseInt(matcher.group(12)) + (Integer.parseInt(matcher.group(11)) * 60);
            if (matcher.group(10).charAt(0) == '-') {
                i20 = -i20;
            }
            timeInMillis -= ((long) i20) * 60000;
            numValueOf = Integer.valueOf(i20);
        } else {
            numValueOf = 0;
        }
        return new Rfc3339ParseResult(timeInMillis / 1000, i12, z2, numValueOf);
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof DateTime)) {
            return false;
        }
        DateTime dateTime = (DateTime) obj;
        return this.dateOnly == dateTime.dateOnly && this.value == dateTime.value && this.tzShift == dateTime.tzShift;
    }

    public int getTimeZoneShift() {
        return this.tzShift;
    }

    public long getValue() {
        return this.value;
    }

    public int hashCode() {
        long[] jArr = new long[3];
        jArr[0] = this.value;
        jArr[1] = this.dateOnly ? 1L : 0L;
        jArr[2] = this.tzShift;
        return Arrays.hashCode(jArr);
    }

    public boolean isDateOnly() {
        return this.dateOnly;
    }

    public String toString() {
        return toStringRfc3339();
    }

    public String toStringRfc3339() {
        StringBuilder sb2 = new StringBuilder();
        GregorianCalendar gregorianCalendar = new GregorianCalendar(GMT);
        gregorianCalendar.setTimeInMillis((((long) this.tzShift) * 60000) + this.value);
        appendInt(sb2, gregorianCalendar.get(1), 4);
        sb2.append('-');
        appendInt(sb2, gregorianCalendar.get(2) + 1, 2);
        sb2.append('-');
        appendInt(sb2, gregorianCalendar.get(5), 2);
        if (!this.dateOnly) {
            sb2.append('T');
            appendInt(sb2, gregorianCalendar.get(11), 2);
            sb2.append(':');
            appendInt(sb2, gregorianCalendar.get(12), 2);
            sb2.append(':');
            appendInt(sb2, gregorianCalendar.get(13), 2);
            if (gregorianCalendar.isSet(14)) {
                sb2.append('.');
                appendInt(sb2, gregorianCalendar.get(14), 3);
            }
            int i6 = this.tzShift;
            if (i6 == 0) {
                sb2.append('Z');
            } else {
                if (i6 > 0) {
                    sb2.append('+');
                } else {
                    sb2.append('-');
                    i6 = -i6;
                }
                appendInt(sb2, i6 / 60, 2);
                sb2.append(':');
                appendInt(sb2, i6 % 60, 2);
            }
        }
        return sb2.toString();
    }

    public DateTime(long j10) {
        this(false, j10, null);
    }

    public DateTime(Date date) {
        this(date.getTime());
    }

    public DateTime(long j10, int i6) {
        this(false, j10, Integer.valueOf(i6));
    }

    public DateTime(boolean z2, long j10, Integer num) {
        int offset;
        this.dateOnly = z2;
        this.value = j10;
        if (z2) {
            offset = 0;
        } else {
            offset = num == null ? TimeZone.getDefault().getOffset(j10) / 60000 : num.intValue();
        }
        this.tzShift = offset;
    }

    public DateTime(String str) {
        DateTime rfc3339 = parseRfc3339(str);
        this.dateOnly = rfc3339.dateOnly;
        this.value = rfc3339.value;
        this.tzShift = rfc3339.tzShift;
    }
}
