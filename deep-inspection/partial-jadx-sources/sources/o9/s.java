package o9;

import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final class s implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f18725e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k0 f18726h;

    public /* synthetic */ s(k0 k0Var, int i6) {
        this.f18725e = i6;
        this.f18726h = k0Var;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        int i6 = this.f18725e;
        k0 k0Var = this.f18726h;
        switch (i6) {
            case 0:
                return gi.k.q(Integer.valueOf(k0Var.f18684i.a((String) obj)), Integer.valueOf(k0Var.f18684i.a((String) obj2)));
            case 1:
                return gi.k.q(Integer.valueOf(k0Var.f18684i.a((String) obj)), Integer.valueOf(k0Var.f18684i.a((String) obj2)));
            default:
                return gi.k.q(Integer.valueOf(k0Var.f18684i.a((String) obj)), Integer.valueOf(k0Var.f18684i.a((String) obj2)));
        }
    }
}
