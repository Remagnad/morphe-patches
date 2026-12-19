package androidx.appcompat.widget;

import android.content.Context;
import android.view.MenuItem;

/* JADX INFO: loaded from: classes.dex */
public final class c2 extends y1 implements z1 {
    public c2(Context context, int i6, int i10) {
        super(context, null, i6, i10);
    }

    @Override // androidx.appcompat.widget.z1
    public final void l(k.l lVar, k.n nVar) {
    }

    @Override // androidx.appcompat.widget.z1
    public final void m(k.l lVar, MenuItem menuItem) {
    }

    @Override // androidx.appcompat.widget.y1
    public final l1 o(Context context, boolean z2) {
        b2 b2Var = new b2(context, z2);
        b2Var.setHoverListener(this);
        return b2Var;
    }
}
