package k;

import android.view.ActionProvider;
import android.view.MenuItem;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class p extends o implements ActionProvider.VisibilityListener {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public j4.c f15973c;

    public p(t tVar, ActionProvider actionProvider) {
        super(tVar, actionProvider);
    }

    @Override // k.o
    public final boolean a() {
        return this.f15971a.isVisible();
    }

    @Override // k.o
    public final View b(MenuItem menuItem) {
        return this.f15971a.onCreateActionView(menuItem);
    }

    @Override // k.o
    public final boolean c() {
        return this.f15971a.overridesItemVisibility();
    }

    @Override // k.o
    public final void d(j4.c cVar) {
        this.f15973c = cVar;
        this.f15971a.setVisibilityListener(this);
    }

    @Override // android.view.ActionProvider.VisibilityListener
    public final void onActionProviderVisibilityChanged(boolean z2) {
        j4.c cVar = this.f15973c;
        if (cVar != null) {
            l lVar = ((n) cVar.f14778h).f15959n;
            lVar.f15927h = true;
            lVar.p(true);
        }
    }
}
