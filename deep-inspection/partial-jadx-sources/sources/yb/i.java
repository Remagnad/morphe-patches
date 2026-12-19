package yb;

import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f26034e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ j f26035h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ i(j jVar, int i6) {
        super(0);
        this.f26034e = i6;
        this.f26035h = jVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f26034e;
        j jVar = this.f26035h;
        switch (i6) {
            case 0:
                return Integer.valueOf(jVar.p(R.fraction.screen_grid_cancel_save_button_side_padding_ratio, jVar.f26024b));
            case 1:
                return Integer.valueOf(jVar.p(R.fraction.screen_grid_cancel_save_button_side_margin_ratio, jVar.f26024b));
            case 2:
                return Integer.valueOf(jVar.p(R.fraction.screen_grid_cancel_save_button_top_margin_ratio, jVar.f26025c));
            case 3:
                return Integer.valueOf(jVar.p(R.fraction.screen_grid_button_container_bottom_margin_ratio, jVar.f26025c));
            case 4:
                return Integer.valueOf(jVar.p(R.fraction.screen_grid_title_start_margin_ratio, jVar.f26024b));
            default:
                return Integer.valueOf(jVar.p(R.fraction.screen_grid_title_top_margin_ratio, jVar.f26025c));
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f26034e) {
            case 0:
                break;
            case 1:
                break;
            case 2:
                break;
            case 3:
                break;
            case 4:
                break;
            default:
                break;
        }
        return mo181invoke();
    }
}
