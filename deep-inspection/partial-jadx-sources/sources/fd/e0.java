package fd;

import android.view.View;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class e0 implements w3.m, z6.k {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ v0 f11050e;

    @Override // w3.m
    public final void a(View view, float f10) {
        v0 v0Var = this.f11050e;
        gi.k.m(v0Var, "this$0");
        float fO = v0Var.e().o() * f10;
        if (!v0Var.w) {
            fO = -fO;
        }
        view.setTranslationX(fO);
    }

    @Override // z6.k
    public final void b(z6.g gVar, int i6) {
        v0 v0Var = this.f11050e;
        gi.k.m(v0Var, "this$0");
        gVar.f26222d = v0Var.getContext().getResources().getString(R.string.default_scroll_format, Integer.valueOf(i6 + 1), Integer.valueOf(v0Var.e().f7150x.size() + 1));
        z6.i iVar = gVar.f26226h;
        if (iVar != null) {
            iVar.f();
        }
    }
}
