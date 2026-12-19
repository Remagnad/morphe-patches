package k;

import android.view.MenuItem;

/* JADX INFO: loaded from: classes.dex */
public final class r implements MenuItem.OnActionExpandListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MenuItem.OnActionExpandListener f15975a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ t f15976b;

    public r(t tVar, MenuItem.OnActionExpandListener onActionExpandListener) {
        this.f15976b = tVar;
        this.f15975a = onActionExpandListener;
    }

    @Override // android.view.MenuItem.OnActionExpandListener
    public final boolean onMenuItemActionCollapse(MenuItem menuItem) {
        return this.f15975a.onMenuItemActionCollapse(this.f15976b.f(menuItem));
    }

    @Override // android.view.MenuItem.OnActionExpandListener
    public final boolean onMenuItemActionExpand(MenuItem menuItem) {
        return this.f15975a.onMenuItemActionExpand(this.f15976b.f(menuItem));
    }
}
