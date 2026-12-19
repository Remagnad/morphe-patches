package j;

import android.content.Context;
import android.view.ActionMode;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.View;
import k.c0;

/* JADX INFO: loaded from: classes.dex */
public final class h extends ActionMode {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f14658a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f14659b;

    public h(Context context, c cVar) {
        this.f14658a = context;
        this.f14659b = cVar;
    }

    @Override // android.view.ActionMode
    public final void finish() {
        this.f14659b.a();
    }

    @Override // android.view.ActionMode
    public final View getCustomView() {
        return this.f14659b.b();
    }

    @Override // android.view.ActionMode
    public final Menu getMenu() {
        return new c0(this.f14658a, this.f14659b.c());
    }

    @Override // android.view.ActionMode
    public final MenuInflater getMenuInflater() {
        return this.f14659b.d();
    }

    @Override // android.view.ActionMode
    public final CharSequence getSubtitle() {
        return this.f14659b.e();
    }

    @Override // android.view.ActionMode
    public final Object getTag() {
        return this.f14659b.f14644e;
    }

    @Override // android.view.ActionMode
    public final CharSequence getTitle() {
        return this.f14659b.f();
    }

    @Override // android.view.ActionMode
    public final boolean getTitleOptionalHint() {
        return this.f14659b.f14645h;
    }

    @Override // android.view.ActionMode
    public final void invalidate() {
        this.f14659b.g();
    }

    @Override // android.view.ActionMode
    public final boolean isTitleOptional() {
        return this.f14659b.i();
    }

    @Override // android.view.ActionMode
    public final void setCustomView(View view) {
        this.f14659b.j(view);
    }

    @Override // android.view.ActionMode
    public final void setSubtitle(CharSequence charSequence) {
        this.f14659b.m(charSequence);
    }

    @Override // android.view.ActionMode
    public final void setTag(Object obj) {
        this.f14659b.f14644e = obj;
    }

    @Override // android.view.ActionMode
    public final void setTitle(CharSequence charSequence) {
        this.f14659b.o(charSequence);
    }

    @Override // android.view.ActionMode
    public final void setTitleOptionalHint(boolean z2) {
        this.f14659b.p(z2);
    }

    @Override // android.view.ActionMode
    public final void setSubtitle(int i6) {
        this.f14659b.l(i6);
    }

    @Override // android.view.ActionMode
    public final void setTitle(int i6) {
        this.f14659b.n(i6);
    }
}
