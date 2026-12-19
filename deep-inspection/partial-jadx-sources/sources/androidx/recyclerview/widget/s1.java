package androidx.recyclerview.widget;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class s1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f3437a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3438b;

    public final void a(t2 t2Var) {
        View view = t2Var.itemView;
        this.f3437a = view.getLeft();
        this.f3438b = view.getTop();
        view.getRight();
        view.getBottom();
    }
}
