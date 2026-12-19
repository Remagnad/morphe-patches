package f;

import android.content.Context;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.widget.ActionBarContextView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class b1 extends j.c implements k.j {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f9925i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final k.l f9926j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public j.b f9927k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public WeakReference f9928l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ c1 f9929m;

    public b1(c1 c1Var, Context context, b0 b0Var) {
        this.f9929m = c1Var;
        this.f9925i = context;
        this.f9927k = b0Var;
        k.l lVar = new k.l(context);
        lVar.f15931l = 1;
        this.f9926j = lVar;
        lVar.f15924e = this;
    }

    @Override // j.c
    public final void a() {
        c1 c1Var = this.f9929m;
        if (c1Var.f9940i != this) {
            return;
        }
        if (!c1Var.f9947p) {
            this.f9927k.a(this);
        } else {
            c1Var.f9941j = this;
            c1Var.f9942k = this.f9927k;
        }
        this.f9927k = null;
        c1Var.y(false);
        ActionBarContextView actionBarContextView = c1Var.f9937f;
        if (actionBarContextView.f746q == null) {
            actionBarContextView.h();
        }
        c1Var.f9934c.setHideOnContentScrollEnabled(c1Var.f9952u);
        c1Var.f9940i = null;
    }

    @Override // j.c
    public final View b() {
        WeakReference weakReference = this.f9928l;
        if (weakReference != null) {
            return (View) weakReference.get();
        }
        return null;
    }

    @Override // j.c
    public final k.l c() {
        return this.f9926j;
    }

    @Override // j.c
    public final MenuInflater d() {
        return new j.k(this.f9925i);
    }

    @Override // j.c
    public final CharSequence e() {
        return this.f9929m.f9937f.getSubtitle();
    }

    @Override // j.c
    public final CharSequence f() {
        return this.f9929m.f9937f.getTitle();
    }

    @Override // j.c
    public final void g() {
        if (this.f9929m.f9940i != this) {
            return;
        }
        k.l lVar = this.f9926j;
        lVar.w();
        try {
            this.f9927k.d(this, lVar);
        } finally {
            lVar.v();
        }
    }

    @Override // k.j
    public final boolean h(k.l lVar, MenuItem menuItem) {
        j.b bVar = this.f9927k;
        if (bVar != null) {
            return bVar.b(this, menuItem);
        }
        return false;
    }

    @Override // j.c
    public final boolean i() {
        return this.f9929m.f9937f.f753y;
    }

    @Override // j.c
    public final void j(View view) {
        this.f9929m.f9937f.setCustomView(view);
        this.f9928l = new WeakReference(view);
    }

    @Override // k.j
    public final void k(k.l lVar) {
        if (this.f9927k == null) {
            return;
        }
        g();
        androidx.appcompat.widget.n nVar = this.f9929m.f9937f.f955j;
        if (nVar != null) {
            nVar.l();
        }
    }

    @Override // j.c
    public final void l(int i6) {
        m(this.f9929m.f9932a.getResources().getString(i6));
    }

    @Override // j.c
    public final void m(CharSequence charSequence) {
        this.f9929m.f9937f.setSubtitle(charSequence);
    }

    @Override // j.c
    public final void n(int i6) {
        o(this.f9929m.f9932a.getResources().getString(i6));
    }

    @Override // j.c
    public final void o(CharSequence charSequence) {
        this.f9929m.f9937f.setTitle(charSequence);
    }

    @Override // j.c
    public final void p(boolean z2) {
        this.f14645h = z2;
        this.f9929m.f9937f.setTitleOptional(z2);
    }
}
