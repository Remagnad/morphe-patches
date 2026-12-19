package p2;

import androidx.picker.loader.select.AllAppsSelectableItem;
import androidx.picker.loader.select.SelectableItem;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class a implements h, n2.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SelectableItem f19579a;

    public a(AllAppsSelectableItem allAppsSelectableItem) {
        this.f19579a = allAppsSelectableItem;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof a) {
            return k.d(this.f19579a, ((a) obj).f19579a);
        }
        return false;
    }

    @Override // p2.h
    public final Object getKey() {
        return this;
    }

    public final int hashCode() {
        return this.f19579a.hashCode();
    }

    @Override // n2.f
    public final SelectableItem n() {
        return this.f19579a;
    }

    public final String toString() {
        return "AllAppsViewData(selectableItem=" + this.f19579a + ')';
    }
}
