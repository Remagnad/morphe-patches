package p2;

import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class f implements d, h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final o2.b f19592a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f19593b;

    public f(o2.b bVar, String str) {
        k.m(bVar, "appData");
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f19592a = bVar;
        this.f19593b = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return k.d(this.f19592a, fVar.f19592a) && k.d(this.f19593b, fVar.f19593b);
    }

    @Override // p2.h
    public final Object getKey() {
        return this.f19592a.f18540a;
    }

    public final int hashCode() {
        return this.f19593b.hashCode() + (this.f19592a.hashCode() * 31);
    }

    @Override // p2.d
    public final n2.b l() {
        return this.f19592a;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("GroupTitleViewData(appData=");
        sb2.append(this.f19592a);
        sb2.append(", label=");
        return i4.e.k(sb2, this.f19593b, ')');
    }
}
