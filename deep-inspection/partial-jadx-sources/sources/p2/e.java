package p2;

import androidx.picker.loader.select.CategorySelectableItem;
import androidx.picker.loader.select.SelectableItem;
import gi.k;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class e implements g, n2.f, d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final o2.a f19588a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SelectableItem f19589b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f19590c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List f19591d;

    public e(o2.a aVar, CategorySelectableItem categorySelectableItem, ArrayList arrayList) {
        k.m(aVar, "appData");
        this.f19588a = aVar;
        this.f19589b = categorySelectableItem;
        this.f19590c = arrayList;
        this.f19591d = uh.a.O(aVar.f18538c);
    }

    @Override // p2.g
    public final List c() {
        return this.f19591d;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        return k.d(this.f19588a, eVar.f19588a) && k.d(this.f19589b, eVar.f19589b) && k.d(this.f19590c, eVar.f19590c);
    }

    @Override // p2.h
    public final Object getKey() {
        return this.f19588a.f18536a;
    }

    public final int hashCode() {
        return this.f19590c.hashCode() + ((this.f19589b.hashCode() + (this.f19588a.hashCode() * 31)) * 31);
    }

    @Override // p2.d
    public final n2.b l() {
        return this.f19588a;
    }

    @Override // n2.f
    public final SelectableItem n() {
        return this.f19589b;
    }

    public final String toString() {
        return "CategoryViewData(appData=" + this.f19588a + ", selectableItem=" + this.f19589b + ", invisibleChildren=" + this.f19590c + ')';
    }
}
