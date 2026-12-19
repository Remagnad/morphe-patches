package k;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends l implements SubMenu {
    public final n A;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final l f15902z;

    public f0(Context context, l lVar, n nVar) {
        super(context);
        this.f15902z = lVar;
        this.A = nVar;
    }

    @Override // k.l
    public final boolean d(n nVar) {
        return this.f15902z.d(nVar);
    }

    @Override // k.l
    public final boolean e(l lVar, MenuItem menuItem) {
        return super.e(lVar, menuItem) || this.f15902z.e(lVar, menuItem);
    }

    @Override // k.l
    public final boolean f(n nVar) {
        return this.f15902z.f(nVar);
    }

    @Override // android.view.SubMenu
    public final MenuItem getItem() {
        return this.A;
    }

    @Override // k.l
    public final String j() {
        n nVar = this.A;
        int i6 = nVar != null ? nVar.f15946a : 0;
        if (i6 == 0) {
            return null;
        }
        return android.support.v4.media.e.l("android:menu:actionviewstates:", i6);
    }

    @Override // k.l
    public final l k() {
        return this.f15902z.k();
    }

    @Override // k.l
    public final boolean m() {
        return this.f15902z.m();
    }

    @Override // k.l
    public final boolean n() {
        return this.f15902z.n();
    }

    @Override // k.l
    public final boolean o() {
        return this.f15902z.o();
    }

    @Override // k.l, android.view.Menu
    public final void setGroupDividerEnabled(boolean z2) {
        this.f15902z.setGroupDividerEnabled(z2);
    }

    @Override // android.view.SubMenu
    public final SubMenu setHeaderIcon(Drawable drawable) {
        u(0, null, 0, drawable, null);
        return this;
    }

    @Override // android.view.SubMenu
    public final SubMenu setHeaderTitle(CharSequence charSequence) {
        u(0, charSequence, 0, null, null);
        return this;
    }

    @Override // android.view.SubMenu
    public final SubMenu setHeaderView(View view) {
        u(0, null, 0, null, view);
        return this;
    }

    @Override // android.view.SubMenu
    public final SubMenu setIcon(Drawable drawable) {
        this.A.setIcon(drawable);
        return this;
    }

    @Override // k.l, android.view.Menu
    public final void setQwertyMode(boolean z2) {
        this.f15902z.setQwertyMode(z2);
    }

    @Override // android.view.SubMenu
    public final SubMenu setHeaderIcon(int i6) {
        u(0, null, i6, null, null);
        return this;
    }

    @Override // android.view.SubMenu
    public final SubMenu setHeaderTitle(int i6) {
        u(i6, null, 0, null, null);
        return this;
    }

    @Override // android.view.SubMenu
    public final SubMenu setIcon(int i6) {
        this.A.setIcon(i6);
        return this;
    }
}
