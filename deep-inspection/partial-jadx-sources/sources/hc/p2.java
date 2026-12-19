package hc;

/* JADX INFO: loaded from: classes2.dex */
public final class p2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public androidx.recyclerview.widget.t2 f13429a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public androidx.recyclerview.widget.t2 f13430b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f13431c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f13432d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f13433e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f13434f;

    public p2(androidx.recyclerview.widget.t2 t2Var, androidx.recyclerview.widget.t2 t2Var2, int i6, int i10, int i11, int i12) {
        gi.k.m(t2Var, "oldHolder");
        gi.k.m(t2Var2, "newHolder");
        this.f13429a = t2Var;
        this.f13430b = t2Var2;
        this.f13431c = i6;
        this.f13432d = i10;
        this.f13433e = i11;
        this.f13434f = i12;
    }

    public final String toString() {
        androidx.recyclerview.widget.t2 t2Var = this.f13429a;
        androidx.recyclerview.widget.t2 t2Var2 = this.f13430b;
        StringBuilder sb2 = new StringBuilder("ChangeInfo{oldHolder=");
        sb2.append(t2Var);
        sb2.append(", newHolder=");
        sb2.append(t2Var2);
        sb2.append(", fromX=");
        sb2.append(this.f13431c);
        sb2.append(", fromY=");
        sb2.append(this.f13432d);
        sb2.append(", toX=");
        sb2.append(this.f13433e);
        sb2.append(", toY=");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.f13434f, "}");
    }
}
