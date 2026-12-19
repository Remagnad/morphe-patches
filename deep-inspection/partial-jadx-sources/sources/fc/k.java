package fc;

import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10993e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f10994h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ k(l lVar, int i6) {
        super(0);
        this.f10993e = i6;
        this.f10994h = lVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f10993e;
        l lVar = this.f10994h;
        switch (i6) {
            case 0:
                return Integer.valueOf(lVar.f(R.fraction.cell_gap_x_ratio, lVar.g()) / 2);
            default:
                return Integer.valueOf(lVar.f(R.fraction.cell_gap_y_ratio, lVar.a()) / 2);
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f10993e) {
            case 0:
                break;
            default:
                break;
        }
        return mo181invoke();
    }
}
