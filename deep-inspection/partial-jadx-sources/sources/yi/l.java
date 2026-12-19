package yi;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import eb.b4;
import eb.c4;
import gi.n;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends qh.a {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Context f26142m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final View f26143n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f26144o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final mm.j f26145p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final mm.j f26146q;

    public l(Context context, View view, boolean z2) {
        gi.k.m(context, "context");
        this.f26142m = context;
        this.f26143n = view;
        this.f26144o = z2;
        this.f26145p = gi.k.G(new k(this, 0));
        this.f26146q = gi.k.G(new k(this, 1));
    }

    @Override // qh.a
    public final b4 t(boolean z2, c4 c4Var, boolean z3, boolean z9) {
        Integer num;
        View view = this.f26143n;
        ViewGroup.LayoutParams layoutParams = view != null ? view.getLayoutParams() : null;
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        int i6 = layoutParams2.topMargin;
        int i10 = layoutParams2.leftMargin;
        mm.j jVar = this.f26146q;
        return new b4(((((WindowBounds) jVar.getValue()).getHeight() - i6) - n.f12250a.y) / 2, i6, i10, (this.f26144o && (num = (Integer) ((GlobalSettingsDataSource) this.f26145p.getValue()).get(ki.a.f16540a).getValue()) != null && num.intValue() == 0) ? 0 : (((WindowBounds) jVar.getValue()).getWidth() - i10) - n.f12250a.x);
    }
}
