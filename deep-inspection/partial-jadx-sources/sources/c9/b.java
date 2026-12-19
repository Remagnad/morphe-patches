package c9;

/* JADX INFO: loaded from: classes.dex */
public final class b extends i0 {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f4178o;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f4176m = "";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public String f4177n = "";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final long f4179p = System.currentTimeMillis();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f4180q = System.currentTimeMillis();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public String f4181r = "";

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return this.f4178o == bVar.f4178o && gi.k.d(this.f4176m, bVar.f4176m) && gi.k.d(this.f4177n, bVar.f4177n);
    }

    public final boolean k(b bVar) {
        gi.k.m(bVar, "other");
        return gi.k.d(this.f4176m, bVar.f4176m) && gi.k.d(this.f4177n, bVar.f4177n);
    }

    public final void l(String str) {
        this.f4177n = str;
    }

    public final void m(String str) {
        this.f4176m = str;
    }

    public final void n() {
        this.f4181r = "DPS";
    }

    public final void o(int i6) {
        this.f4178o = i6;
    }
}
