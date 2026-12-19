package ka;

import android.view.View;
import com.honeyspace.ui.common.tips.TipPopup;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class e0 implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16245e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TipPopup f16246h;

    public /* synthetic */ e0(TipPopup tipPopup, int i6) {
        this.f16245e = i6;
        this.f16246h = tipPopup;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f16245e;
        TipPopup tipPopup = this.f16246h;
        switch (i6) {
            case 0:
                gi.k.m(tipPopup, "$this_apply");
                tipPopup.dismiss(false);
                break;
            default:
                int i10 = eb.u1.f9574q;
                gi.k.m(tipPopup, "$this_apply");
                tipPopup.dismiss(false);
                break;
        }
    }
}
