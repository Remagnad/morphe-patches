package p5;

import java.util.concurrent.atomic.AtomicReferenceArray;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int[] f19691c = {8000, 8000, 2000, 2000};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int[] f19692d = {4000, 4000, 200, 200};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicReferenceArray f19693a = new AtomicReferenceArray(4);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AtomicReferenceArray f19694b = new AtomicReferenceArray(4);

    public final char[] a(int i6, int i10) {
        int i11 = f19692d[i6];
        if (i10 < i11) {
            i10 = i11;
        }
        char[] cArr = (char[]) this.f19694b.getAndSet(i6, null);
        return (cArr == null || cArr.length < i10) ? new char[i10] : cArr;
    }
}
