package androidx.appcompat.widget;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends o1 {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ l0 f1019p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ AppCompatSpinner f1020q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(AppCompatSpinner appCompatSpinner, View view, l0 l0Var) {
        super(view);
        this.f1020q = appCompatSpinner;
        this.f1019p = l0Var;
    }

    @Override // androidx.appcompat.widget.o1
    public final k.d0 b() {
        return this.f1019p;
    }

    @Override // androidx.appcompat.widget.o1
    public final boolean c() {
        AppCompatSpinner appCompatSpinner = this.f1020q;
        if (appCompatSpinner.getInternalPopup().a()) {
            return true;
        }
        appCompatSpinner.f802l.j(g0.b(appCompatSpinner), g0.a(appCompatSpinner));
        return true;
    }
}
