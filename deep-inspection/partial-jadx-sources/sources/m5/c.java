package m5;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f17446a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public j5.a f17447b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f17448c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final p5.a f17449d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public byte[] f17450e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public byte[] f17451f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public char[] f17452g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public char[] f17453h;

    public c(p5.a aVar, Object obj, boolean z2) {
        this.f17449d = aVar;
        this.f17446a = obj;
        this.f17448c = z2;
    }

    public static void a(Object obj) {
        if (obj != null) {
            throw new IllegalStateException("Trying to call same allocXxx() method second time");
        }
    }

    public final void b(byte[] bArr) {
        byte[] bArr2 = this.f17450e;
        if (bArr != bArr2 && bArr.length < bArr2.length) {
            throw new IllegalArgumentException("Trying to release buffer smaller than original");
        }
        this.f17450e = null;
        this.f17449d.f19693a.set(0, bArr);
    }
}
