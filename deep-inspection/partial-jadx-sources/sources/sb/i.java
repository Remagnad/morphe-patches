package sb;

import com.sec.android.app.launcher.R;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22399e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ j f22400h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ i(j jVar, int i6) {
        super(0);
        this.f22399e = i6;
        this.f22400h = jVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f22399e) {
            case 0:
                break;
            case 1:
                break;
            case 2:
                break;
            default:
                break;
        }
        return mo181invoke();
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f22399e;
        j jVar = this.f22400h;
        switch (i6) {
            case 0:
                return Integer.valueOf(jVar.m(R.fraction.page_edit_button_icon_size_tablet, jVar.b()));
            case 1:
                return Integer.valueOf(jVar.m(R.fraction.page_edit_button_icon_spacing_tablet, jVar.b()));
            case 2:
                return Integer.valueOf(jVar.m(R.fraction.page_edit_button_padding_top_ratio_tablet, jVar.b()));
            default:
                return Integer.valueOf(jVar.m(R.fraction.page_edit_panel_height_ratio_tablet, jVar.b()));
        }
    }
}
