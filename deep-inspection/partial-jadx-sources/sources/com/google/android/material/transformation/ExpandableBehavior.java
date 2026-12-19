package com.google.android.material.transformation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import java.util.List;
import java.util.WeakHashMap;
import k0.c;
import p6.a;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public abstract class ExpandableBehavior extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f5439a;

    public ExpandableBehavior() {
        this.f5439a = 0;
    }

    @Override // k0.c
    public abstract boolean c(View view, View view2);

    /* JADX WARN: Multi-variable type inference failed */
    @Override // k0.c
    public final boolean e(CoordinatorLayout coordinatorLayout, View view, View view2) {
        int i6;
        Object obj = (a) view2;
        boolean z2 = ((FloatingActionButton) obj).f5216u.f24595a;
        if (!(!z2 ? this.f5439a != 1 : !((i6 = this.f5439a) == 0 || i6 == 2))) {
            return false;
        }
        this.f5439a = z2 ? 1 : 2;
        t((View) obj, view, z2, true);
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // k0.c
    public final boolean i(CoordinatorLayout coordinatorLayout, View view, int i6) {
        a aVar;
        int i10;
        WeakHashMap weakHashMap = y0.f25901a;
        if (!n0.c(view)) {
            List listK = coordinatorLayout.k(view);
            int size = listK.size();
            int i11 = 0;
            while (true) {
                if (i11 >= size) {
                    aVar = null;
                    break;
                }
                View view2 = (View) listK.get(i11);
                if (c(view, view2)) {
                    aVar = (a) view2;
                    break;
                }
                i11++;
            }
            if (aVar != null) {
                boolean z2 = ((FloatingActionButton) aVar).f5216u.f24595a;
                if (!z2 ? this.f5439a != 1 : !((i10 = this.f5439a) == 0 || i10 == 2)) {
                    int i12 = z2 ? 1 : 2;
                    this.f5439a = i12;
                    view.getViewTreeObserver().addOnPreDrawListener(new d7.a(this, view, i12, aVar));
                }
            }
        }
        return false;
    }

    public abstract void t(View view, View view2, boolean z2, boolean z3);

    public ExpandableBehavior(Context context, AttributeSet attributeSet) {
        super(0);
        this.f5439a = 0;
    }
}
