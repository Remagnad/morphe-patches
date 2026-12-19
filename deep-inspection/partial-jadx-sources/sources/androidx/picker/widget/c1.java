package androidx.picker.widget;

import android.view.ViewTreeObserver;

/* JADX INFO: loaded from: classes.dex */
public final class c1 implements ViewTreeObserver.OnPreDrawListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2532e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f2533h;

    public /* synthetic */ c1(int i6) {
        this.f2532e = i6;
        this.f2533h = false;
    }

    @Override // android.view.ViewTreeObserver.OnPreDrawListener
    public final boolean onPreDraw() {
        switch (this.f2532e) {
            case 0:
                this.f2533h = false;
                break;
            default:
                this.f2533h = false;
                break;
        }
        return true;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c1(Object obj) {
        this(1);
        this.f2532e = 1;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c1() {
        this(0);
        this.f2532e = 0;
    }
}
