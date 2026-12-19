package oc;

import android.content.Context;
import android.view.SemBlurInfo;
import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class u implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f18922a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final lc.a f18923b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f18924c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final mm.j f18925d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public SemBlurInfo f18926e;

    public u(Context context, lc.a aVar, boolean z2) {
        gi.k.m(context, "context");
        this.f18922a = context;
        this.f18923b = aVar;
        this.f18924c = z2;
        this.f18925d = gi.k.G(new hc.c(10, this));
    }

    @Override // oc.f
    public final void a() {
        if (this.f18924c) {
            return;
        }
        this.f18926e = new SemBlurInfo.Builder(0).setBackgroundColor(this.f18922a.getColor(R.color.all_apps_dim_color)).build();
    }

    @Override // oc.f
    public final void b() {
        boolean z2 = this.f18924c;
        lc.a aVar = this.f18923b;
        if (z2) {
            aVar.f16828i.setVisibility(8);
            return;
        }
        View view = aVar.f16826e;
        view.semSetBlurInfo(null);
        view.setVisibility(8);
    }

    @Override // oc.f
    public final void c() {
        boolean z2 = this.f18924c;
        lc.a aVar = this.f18923b;
        if (z2) {
            aVar.f16828i.setVisibility(0);
            return;
        }
        View view = aVar.f16826e;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        mm.j jVar = this.f18925d;
        layoutParams.width = ((WindowBounds) jVar.getValue()).getWidth();
        view.getLayoutParams().height = ((WindowBounds) jVar.getValue()).getHeight();
        view.setBackgroundColor(view.getContext().getColor(android.R.color.transparent));
        view.semSetBlurInfo(this.f18926e);
        view.setVisibility(0);
    }
}
