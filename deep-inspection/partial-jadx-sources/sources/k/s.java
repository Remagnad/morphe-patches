package k;

import android.view.MenuItem;

/* JADX INFO: loaded from: classes.dex */
public final class s implements MenuItem.OnMenuItemClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final MenuItem.OnMenuItemClickListener f15977e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ t f15978h;

    public s(t tVar, MenuItem.OnMenuItemClickListener onMenuItemClickListener) {
        this.f15978h = tVar;
        this.f15977e = onMenuItemClickListener;
    }

    @Override // android.view.MenuItem.OnMenuItemClickListener
    public final boolean onMenuItemClick(MenuItem menuItem) {
        return this.f15977e.onMenuItemClick(this.f15978h.f(menuItem));
    }
}
