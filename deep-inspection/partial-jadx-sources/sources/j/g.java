package j;

import android.content.Context;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.widget.ActionBarContextView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class g extends c implements k.j {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f14652i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ActionBarContextView f14653j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final b f14654k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public WeakReference f14655l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f14656m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final k.l f14657n;

    public g(Context context, ActionBarContextView actionBarContextView, b bVar) {
        this.f14652i = context;
        this.f14653j = actionBarContextView;
        this.f14654k = bVar;
        k.l lVar = new k.l(actionBarContextView.getContext());
        lVar.f15931l = 1;
        this.f14657n = lVar;
        lVar.f15924e = this;
    }

    @Override // j.c
    public final void a() {
        if (this.f14656m) {
            return;
        }
        this.f14656m = true;
        this.f14654k.a(this);
    }

    @Override // j.c
    public final View b() {
        WeakReference weakReference = this.f14655l;
        if (weakReference != null) {
            return (View) weakReference.get();
        }
        return null;
    }

    @Override // j.c
    public final k.l c() {
        return this.f14657n;
    }

    @Override // j.c
    public final MenuInflater d() {
        return new k(this.f14653j.getContext());
    }

    @Override // j.c
    public final CharSequence e() {
        return this.f14653j.getSubtitle();
    }

    @Override // j.c
    public final CharSequence f() {
        return this.f14653j.getTitle();
    }

    @Override // j.c
    public final void g() {
        this.f14654k.d(this, this.f14657n);
    }

    @Override // k.j
    public final boolean h(k.l lVar, MenuItem menuItem) {
        return this.f14654k.b(this, menuItem);
    }

    @Override // j.c
    public final boolean i() {
        return this.f14653j.f753y;
    }

    @Override // j.c
    public final void j(View view) {
        this.f14653j.setCustomView(view);
        this.f14655l = view != null ? new WeakReference(view) : null;
    }

    @Override // k.j
    public final void k(k.l lVar) {
        g();
        androidx.appcompat.widget.n nVar = this.f14653j.f955j;
        if (nVar != null) {
            nVar.l();
        }
    }

    @Override // j.c
    public final void l(int i6) {
        m(this.f14652i.getString(i6));
    }

    @Override // j.c
    public final void m(CharSequence charSequence) {
        this.f14653j.setSubtitle(charSequence);
    }

    @Override // j.c
    public final void n(int i6) {
        o(this.f14652i.getString(i6));
    }

    @Override // j.c
    public final void o(CharSequence charSequence) {
        this.f14653j.setTitle(charSequence);
    }

    @Override // j.c
    public final void p(boolean z2) {
        this.f14645h = z2;
        this.f14653j.setTitleOptional(z2);
    }
}
