package r3;

import android.view.View;
import android.view.ViewGroup;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends s {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f21117e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f21118h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f21119i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i f21120j;

    public e0(i iVar, ViewGroup viewGroup, View view, View view2) {
        this.f21120j = iVar;
        this.f21117e = viewGroup;
        this.f21118h = view;
        this.f21119i = view2;
    }

    @Override // r3.s, r3.q
    public final void a() {
        this.f21117e.getOverlay().remove(this.f21118h);
    }

    @Override // r3.q
    public final void c(r rVar) {
        this.f21119i.setTag(R.id.save_overlay_view, null);
        this.f21117e.getOverlay().remove(this.f21118h);
        rVar.w(this);
    }

    @Override // r3.s, r3.q
    public final void d() {
        View view = this.f21118h;
        if (view.getParent() == null) {
            this.f21117e.getOverlay().add(view);
        } else {
            this.f21120j.d();
        }
    }
}
