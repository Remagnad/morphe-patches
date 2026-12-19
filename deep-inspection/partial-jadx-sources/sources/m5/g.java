package m5;

/* JADX INFO: loaded from: classes.dex */
public abstract class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f17460a = String.valueOf(Long.MIN_VALUE).substring(1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f17461b = String.valueOf(Long.MAX_VALUE);

    public static int a(char[] cArr, int i6, int i10) {
        int i11 = cArr[(i6 + i10) - 1] - '0';
        switch (i10) {
            case 9:
                i11 += (cArr[i6] - '0') * 100000000;
                i6++;
            case 8:
                i11 += (cArr[i6] - '0') * 10000000;
                i6++;
            case 7:
                i11 += (cArr[i6] - '0') * 1000000;
                i6++;
            case 6:
                i11 += (cArr[i6] - '0') * 100000;
                i6++;
            case 5:
                i11 += (cArr[i6] - '0') * 10000;
                i6++;
            case 4:
                i11 += (cArr[i6] - '0') * 1000;
                i6++;
            case 3:
                i11 += (cArr[i6] - '0') * 100;
                i6++;
            case 2:
                return i11 + ((cArr[i6] - '0') * 10);
            default:
                return i11;
        }
    }

    public static long b(char[] cArr, int i6, int i10) {
        int i11 = i10 - 9;
        return (((long) a(cArr, i6, i11)) * 1000000000) + ((long) a(cArr, i6 + i11, 9));
    }
}
