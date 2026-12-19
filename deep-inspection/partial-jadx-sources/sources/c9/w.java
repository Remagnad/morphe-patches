package c9;

/* JADX INFO: loaded from: classes.dex */
public final class w extends i0 {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f4267m;

    public w(String str) {
        gi.k.m(str, "primaryText");
        this.f4267m = str;
    }

    @Override // c9.i0
    public final String d() {
        return this.f4267m;
    }

    @Override // c9.i0
    public final String g() {
        int length = this.f4267m.length();
        int i6 = this.f4208e;
        return com.honeyspace.ui.common.parser.a.m(android.support.v4.media.e.s("[content= tl=", length, " ", i6, " "), nm.m.M0(this.f4207d, ",", null, null, j8.j0.f15018o, 30), "]");
    }

    @Override // c9.i0
    public final void i(String str) {
        this.f4267m = str;
    }
}
