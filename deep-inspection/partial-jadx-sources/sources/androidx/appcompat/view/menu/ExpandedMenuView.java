package androidx.appcompat.view.menu;

import android.R;
import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ListView;
import androidx.appcompat.widget.x2;
import k.b0;
import k.k;
import k.l;
import k.n;

/* JADX INFO: loaded from: classes.dex */
public final class ExpandedMenuView extends ListView implements k, b0, AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final int[] f714h = {R.attr.background, R.attr.divider};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public l f715e;

    public ExpandedMenuView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        setOnItemClickListener(this);
        x2 x2Var = new x2(context, context.obtainStyledAttributes(attributeSet, f714h, R.attr.listViewStyle, 0));
        if (x2Var.l(0)) {
            setBackgroundDrawable(x2Var.e(0));
        }
        if (x2Var.l(1)) {
            setDivider(x2Var.e(1));
        }
        x2Var.n();
    }

    @Override // k.k
    public final boolean a(n nVar) {
        return this.f715e.q(nVar, null, 0);
    }

    @Override // k.b0
    public final void d(l lVar) {
        this.f715e = lVar;
    }

    public int getWindowAnimations() {
        return 0;
    }

    @Override // android.widget.ListView, android.widget.AbsListView, android.widget.AdapterView, android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        setChildrenDrawingCacheEnabled(false);
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView adapterView, View view, int i6, long j10) {
        a((n) getAdapter().getItem(i6));
    }
}
