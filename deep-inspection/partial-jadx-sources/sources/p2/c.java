package p2;

import android.graphics.drawable.Drawable;
import androidx.picker.features.observable.ObservableProperty;
import androidx.picker.features.observable.UpdateObservableProperty;
import androidx.picker.loader.select.SelectableItem;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c implements g, n2.d, d, n2.g, n2.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final n2.d f19581a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l2.b f19582b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final SelectableItem f19583c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f19584d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final um.c f19585e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final UpdateObservableProperty f19586f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ObservableProperty f19587g;

    /* JADX WARN: Multi-variable type inference failed */
    public c(n2.d dVar, l2.b bVar, SelectableItem selectableItem, int i6, um.c cVar) {
        k.m(dVar, "appInfoData");
        this.f19581a = dVar;
        this.f19582b = bVar;
        this.f19583c = selectableItem;
        this.f19584d = i6;
        this.f19585e = cVar;
        int i10 = 2;
        this.f19586f = new UpdateObservableProperty(new b(dVar, 0), null, i10, 0 == true ? 1 : 0);
        this.f19587g = new ObservableProperty(new androidx.picker.features.observable.d(), 0 == true ? 1 : 0, i10, 0 == true ? 1 : 0);
    }

    @Override // n2.d
    public final void a(boolean z2) {
        this.f19581a.a(z2);
    }

    @Override // n2.d
    public final void b(boolean z2) {
        this.f19581a.b(z2);
    }

    @Override // p2.g
    public final List c() {
        return uh.a.O(this.f19581a.getLabel());
    }

    @Override // n2.d
    public final int d() {
        return this.f19581a.d();
    }

    @Override // n2.d
    public final Drawable e() {
        return this.f19581a.e();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return k.d(this.f19581a, cVar.f19581a) && k.d(this.f19582b, cVar.f19582b) && k.d(this.f19583c, cVar.f19583c) && this.f19584d == cVar.f19584d && k.d(this.f19585e, cVar.f19585e);
    }

    @Override // n2.b
    public final n2.c f() {
        return this.f19581a.f();
    }

    @Override // n2.d
    public final boolean g() {
        return this.f19581a.g();
    }

    @Override // n2.d
    public final Drawable getIcon() {
        return this.f19581a.getIcon();
    }

    @Override // p2.h
    public final Object getKey() {
        return this.f19581a.f();
    }

    @Override // n2.d
    public final String getLabel() {
        return this.f19581a.getLabel();
    }

    @Override // n2.d
    public final boolean h() {
        return this.f19581a.h();
    }

    public final int hashCode() {
        int iHashCode = (this.f19582b.hashCode() + (this.f19581a.hashCode() * 31)) * 31;
        SelectableItem selectableItem = this.f19583c;
        int iE = i4.e.e(this.f19584d, (iHashCode + (selectableItem == null ? 0 : selectableItem.hashCode())) * 31, 31);
        um.c cVar = this.f19585e;
        return iE + (cVar != null ? cVar.hashCode() : 0);
    }

    @Override // n2.d
    public final String i() {
        return this.f19581a.i();
    }

    @Override // n2.d
    public final boolean j() {
        return this.f19581a.j();
    }

    @Override // n2.d
    public final Drawable k() {
        return this.f19581a.k();
    }

    @Override // p2.d
    public final n2.b l() {
        return this.f19581a;
    }

    @Override // n2.d
    public final String m() {
        return this.f19581a.m();
    }

    @Override // n2.f
    public final SelectableItem n() {
        return this.f19583c;
    }

    @Override // n2.d
    public final String o() {
        return this.f19581a.o();
    }

    @Override // n2.d
    public final void setIcon(Drawable drawable) {
        this.f19581a.setIcon(drawable);
    }

    @Override // n2.d
    public final void setLabel(String str) {
        this.f19581a.setLabel(str);
    }

    public final String toString() {
        return "AppInfoViewData(appInfoData=" + this.f19581a + ", iconFlow=" + this.f19582b + ", selectableItem=" + this.f19583c + ", spanCount=" + this.f19584d + ", onActionClick=" + this.f19585e + ')';
    }
}
