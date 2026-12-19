package ha;

import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12954e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f12955h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ m(n nVar, int i6) {
        super(0);
        this.f12954e = i6;
        this.f12955h = nVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int iA;
        int iD;
        int i6 = this.f12954e;
        n nVar = this.f12955h;
        switch (i6) {
            case 0:
                return Integer.valueOf(nVar.J(R.fraction.screen_grid_panel_scale_y_height_ratio, nVar.f12958c));
            case 1:
                return Integer.valueOf(nVar.J(R.fraction.screen_grid_panel_scale_x_width_ratio, nVar.f12957b));
            case 2:
                return Integer.valueOf((nVar.q(nVar.l()) - nVar.f()) / 2);
            case 3:
                return Integer.valueOf((nVar.q(nVar.k()) - nVar.e()) / 2);
            case 4:
                return Integer.valueOf(nVar.J(R.fraction.screen_grid_page_indicator_height_ratio, nVar.f12958c));
            case 5:
            case 7:
            default:
                if (nVar.f12961f) {
                    iA = nVar.D();
                    iD = nVar.A();
                } else {
                    iA = nVar.A();
                    iD = nVar.D();
                }
                return Integer.valueOf((iA - iD) / 2);
            case 6:
                return Integer.valueOf((int) ((nVar.u() * ((Number) nVar.f12977v.getValue()).intValue()) + nVar.m()));
            case 8:
                return Integer.valueOf(nVar.f12959d.getInsetsIgnoreCutout().left);
            case 9:
                return Integer.valueOf(Math.max(nVar.D(), nVar.i() + 1) + (nVar.f12962g ? Math.max(nVar.A(), nVar.D()) : 0));
            case 10:
                return Integer.valueOf(nVar.f12959d.getInsetsIgnoreCutout().right);
            case 11:
                return Integer.valueOf(nVar.C());
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f12954e) {
            case 0:
                return mo181invoke();
            case 1:
                return mo181invoke();
            case 2:
                return mo181invoke();
            case 3:
                return mo181invoke();
            case 4:
                return mo181invoke();
            case 5:
                return mo181invoke();
            case 6:
                return mo181invoke();
            case 7:
                return mo181invoke();
            case 8:
                return mo181invoke();
            case 9:
                return mo181invoke();
            case 10:
                return mo181invoke();
            case 11:
                return mo181invoke();
            case 12:
                return mo181invoke();
            default:
                return mo181invoke();
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Float mo181invoke() {
        int i6 = this.f12954e;
        n nVar = this.f12955h;
        switch (i6) {
            case 5:
                return Float.valueOf((nVar.B() / 2) - ((nVar.r() + (nVar.s() / 2)) + nVar.f12959d.getInsets().bottom));
            case 6:
            default:
                return Float.valueOf((nVar.g() - (nVar.g() * nVar.f12968m)) / 2.0f);
            case 7:
                return Float.valueOf((nVar.n() - nVar.f12959d.getInsets().top) - ((nVar.q(nVar.k()) - nVar.k()) / 2.0f));
        }
    }
}
