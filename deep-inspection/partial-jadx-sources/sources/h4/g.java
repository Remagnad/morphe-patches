package h4;

import a4.x;

/* JADX INFO: loaded from: classes.dex */
public final class g implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f12683a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f12684b;

    public g(String str, int i6, boolean z2) {
        this.f12683a = i6;
        this.f12684b = z2;
    }

    @Override // h4.b
    public final c4.d a(x xVar, i4.b bVar) {
        if (xVar.f142p) {
            return new c4.m(this);
        }
        m4.b.b("Animation contains merge paths but they are disabled.");
        return null;
    }

    public final String toString() {
        return "MergePaths{mode=" + com.honeyspace.ui.common.parser.a.A(this.f12683a) + '}';
    }
}
