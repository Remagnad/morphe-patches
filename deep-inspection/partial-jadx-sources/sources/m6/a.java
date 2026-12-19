package m6;

import android.graphics.Typeface;
import com.google.android.material.chip.Chip;

/* JADX INFO: loaded from: classes.dex */
public final class a extends xn.s {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f17484l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ Object f17485m;

    public /* synthetic */ a(int i6, Object obj) {
        this.f17484l = i6;
        this.f17485m = obj;
    }

    @Override // xn.s
    public final void T(int i6) {
        switch (this.f17484l) {
            case 0:
                break;
            default:
                r6.m mVar = (r6.m) this.f17485m;
                mVar.f21309d = true;
                r6.l lVar = (r6.l) mVar.f21310e.get();
                if (lVar != null) {
                    lVar.a();
                }
                break;
        }
    }

    @Override // xn.s
    public final void U(Typeface typeface, boolean z2) {
        int i6 = this.f17484l;
        Object obj = this.f17485m;
        switch (i6) {
            case 0:
                Chip chip = (Chip) obj;
                e eVar = chip.f5082k;
                chip.setText(eVar.J0 ? eVar.K : chip.getText());
                chip.requestLayout();
                chip.invalidate();
                break;
            default:
                if (!z2) {
                    r6.m mVar = (r6.m) obj;
                    mVar.f21309d = true;
                    r6.l lVar = (r6.l) mVar.f21310e.get();
                    if (lVar != null) {
                        lVar.a();
                    }
                    break;
                }
                break;
        }
    }
}
