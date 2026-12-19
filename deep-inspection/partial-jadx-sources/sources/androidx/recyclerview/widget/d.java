package androidx.recyclerview.widget;

import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;

/* JADX INFO: loaded from: classes.dex */
public final class d extends zn.a {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final /* synthetic */ e f3162x;

    public d(e eVar) {
        this.f3162x = eVar;
    }

    @Override // zn.a
    public final boolean c(int i6, int i10) {
        e eVar = this.f3162x;
        Object obj = eVar.f3183e.get(i6);
        Object obj2 = eVar.f3184h.get(i10);
        if (obj == null || obj2 == null) {
            if (obj == null && obj2 == null) {
                return true;
            }
            throw new AssertionError();
        }
        nb.a aVar = (nb.a) ((gi.k) eVar.f3187k.f3228b.f11187j);
        switch (aVar.f18124q) {
            case 0:
                return gi.k.d((lb.a) obj, (lb.a) obj2);
            case 1:
                return ((yc.g) obj).f26066e == ((yc.g) obj2).f26066e;
            case 2:
                return gi.k.d((ye.a) obj, (ye.a) obj2);
            case 3:
                return aVar.e0((AppsEdgeItem) obj, (AppsEdgeItem) obj2);
            default:
                return aVar.e0((AppsEdgeItem) obj, (AppsEdgeItem) obj2);
        }
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0043  */
    @Override // zn.a
    public final boolean d(int i6, int i10) {
        e eVar = this.f3162x;
        Object obj = eVar.f3183e.get(i6);
        Object obj2 = eVar.f3184h.get(i10);
        boolean z2 = true;
        if (obj == null || obj2 == null) {
            return obj == null && obj2 == null;
        }
        nb.a aVar = (nb.a) ((gi.k) eVar.f3187k.f3228b.f11187j);
        switch (aVar.f18124q) {
            case 0:
                return gi.k.d((lb.a) obj, (lb.a) obj2);
            case 1:
                if (((yc.g) obj).f26066e != ((yc.g) obj2).f26066e) {
                    z2 = false;
                }
                return z2;
            case 2:
                if (((ye.a) obj).f26097a != ((ye.a) obj2).f26097a) {
                    z2 = false;
                }
                return z2;
            case 3:
                return aVar.f0((AppsEdgeItem) obj, (AppsEdgeItem) obj2);
            default:
                return aVar.f0((AppsEdgeItem) obj, (AppsEdgeItem) obj2);
        }
    }

    @Override // zn.a
    public final Object s(int i6, int i10) {
        e eVar = this.f3162x;
        Object obj = eVar.f3183e.get(i6);
        Object obj2 = eVar.f3184h.get(i10);
        if (obj == null || obj2 == null) {
            throw new AssertionError();
        }
        ((gi.k) eVar.f3187k.f3228b.f11187j).getClass();
        return null;
    }

    @Override // zn.a
    public final int w() {
        return this.f3162x.f3184h.size();
    }

    @Override // zn.a
    public final int x() {
        return this.f3162x.f3183e.size();
    }
}
