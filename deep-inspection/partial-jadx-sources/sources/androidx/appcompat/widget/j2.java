package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public final class j2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f1086a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1087b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1088c = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f1089d = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1090e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f1091f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f1092g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f1093h = false;

    public final void a(int i6, int i10) {
        this.f1088c = i6;
        this.f1089d = i10;
        this.f1093h = true;
        if (this.f1092g) {
            if (i10 != Integer.MIN_VALUE) {
                this.f1086a = i10;
            }
            if (i6 != Integer.MIN_VALUE) {
                this.f1087b = i6;
                return;
            }
            return;
        }
        if (i6 != Integer.MIN_VALUE) {
            this.f1086a = i6;
        }
        if (i10 != Integer.MIN_VALUE) {
            this.f1087b = i10;
        }
    }
}
