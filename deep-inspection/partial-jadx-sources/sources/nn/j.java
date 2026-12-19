package nn;

import java.text.DateFormat;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes2.dex */
public final class j {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final Pattern f18414j = Pattern.compile("(\\d{2,4})[^\\d]*");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Pattern f18415k = Pattern.compile("(?i)(jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec).*");

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final Pattern f18416l = Pattern.compile("(\\d{1,2})[^\\d]*");

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final Pattern f18417m = Pattern.compile("(\\d{1,2}):(\\d{1,2}):(\\d{1,2})[^\\d]*");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f18418a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f18419b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f18420c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f18421d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f18422e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f18423f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f18424g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f18425h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f18426i;

    public j(String str, String str2, long j10, String str3, String str4, boolean z2, boolean z3, boolean z9, boolean z10) {
        this.f18418a = str;
        this.f18419b = str2;
        this.f18420c = j10;
        this.f18421d = str3;
        this.f18422e = str4;
        this.f18423f = z2;
        this.f18424g = z3;
        this.f18426i = z9;
        this.f18425h = z10;
    }

    public static int a(String str, int i6, boolean z2, int i10) {
        while (i6 < i10) {
            char cCharAt = str.charAt(i6);
            if (((cCharAt < ' ' && cCharAt != '\t') || cCharAt >= 127 || (cCharAt >= '0' && cCharAt <= '9') || ((cCharAt >= 'a' && cCharAt <= 'z') || ((cCharAt >= 'A' && cCharAt <= 'Z') || cCharAt == ':'))) == (true ^ z2)) {
                return i6;
            }
            i6++;
        }
        return i10;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x007f  */
    public static long b(int i6, String str) {
        int iA = a(str, 0, false, i6);
        Pattern pattern = f18417m;
        Matcher matcher = pattern.matcher(str);
        int i10 = -1;
        int i11 = -1;
        int i12 = -1;
        int iIndexOf = -1;
        int i13 = -1;
        int i14 = -1;
        while (iA < i6) {
            int iA2 = a(str, iA + 1, true, i6);
            matcher.region(iA, iA2);
            if (i11 == -1 && matcher.usePattern(pattern).matches()) {
                i11 = Integer.parseInt(matcher.group(1));
                i13 = Integer.parseInt(matcher.group(2));
                i14 = Integer.parseInt(matcher.group(3));
            } else if (i12 == -1 && matcher.usePattern(f18416l).matches()) {
                i12 = Integer.parseInt(matcher.group(1));
            } else if (iIndexOf == -1) {
                Pattern pattern2 = f18415k;
                if (matcher.usePattern(pattern2).matches()) {
                    iIndexOf = pattern2.pattern().indexOf(matcher.group(1).toLowerCase(Locale.US)) / 4;
                } else if (i10 != -1 && matcher.usePattern(f18414j).matches()) {
                    i10 = Integer.parseInt(matcher.group(1));
                }
            } else if (i10 != -1) {
            }
            iA = a(str, iA2 + 1, false, i6);
        }
        if (i10 >= 70 && i10 <= 99) {
            i10 += 1900;
        }
        if (i10 >= 0 && i10 <= 69) {
            i10 += 2000;
        }
        if (i10 < 1601) {
            throw new IllegalArgumentException();
        }
        if (iIndexOf == -1) {
            throw new IllegalArgumentException();
        }
        if (i12 < 1 || i12 > 31) {
            throw new IllegalArgumentException();
        }
        if (i11 < 0 || i11 > 23) {
            throw new IllegalArgumentException();
        }
        if (i13 < 0 || i13 > 59) {
            throw new IllegalArgumentException();
        }
        if (i14 < 0 || i14 > 59) {
            throw new IllegalArgumentException();
        }
        GregorianCalendar gregorianCalendar = new GregorianCalendar(on.c.f19558n);
        gregorianCalendar.setLenient(false);
        gregorianCalendar.set(1, i10);
        gregorianCalendar.set(2, iIndexOf - 1);
        gregorianCalendar.set(5, i12);
        gregorianCalendar.set(11, i11);
        gregorianCalendar.set(12, i13);
        gregorianCalendar.set(13, i14);
        gregorianCalendar.set(14, 0);
        return gregorianCalendar.getTimeInMillis();
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof j)) {
            return false;
        }
        j jVar = (j) obj;
        return jVar.f18418a.equals(this.f18418a) && jVar.f18419b.equals(this.f18419b) && jVar.f18421d.equals(this.f18421d) && jVar.f18422e.equals(this.f18422e) && jVar.f18420c == this.f18420c && jVar.f18423f == this.f18423f && jVar.f18424g == this.f18424g && jVar.f18425h == this.f18425h && jVar.f18426i == this.f18426i;
    }

    public final int hashCode() {
        int iF = i4.e.f(this.f18422e, i4.e.f(this.f18421d, i4.e.f(this.f18419b, i4.e.f(this.f18418a, 527, 31), 31), 31), 31);
        long j10 = this.f18420c;
        return ((((((((iF + ((int) (j10 ^ (j10 >>> 32)))) * 31) + (!this.f18423f ? 1 : 0)) * 31) + (!this.f18424g ? 1 : 0)) * 31) + (!this.f18425h ? 1 : 0)) * 31) + (!this.f18426i ? 1 : 0);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f18418a);
        sb2.append('=');
        sb2.append(this.f18419b);
        if (this.f18425h) {
            long j10 = this.f18420c;
            if (j10 == Long.MIN_VALUE) {
                sb2.append("; max-age=0");
            } else {
                sb2.append("; expires=");
                sb2.append(((DateFormat) rn.e.f21828a.get()).format(new Date(j10)));
            }
        }
        if (!this.f18426i) {
            sb2.append("; domain=");
            sb2.append(this.f18421d);
        }
        sb2.append("; path=");
        sb2.append(this.f18422e);
        if (this.f18423f) {
            sb2.append("; secure");
        }
        if (this.f18424g) {
            sb2.append("; httponly");
        }
        return sb2.toString();
    }
}
