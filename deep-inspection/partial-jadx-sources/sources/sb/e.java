package sb;

import android.graphics.drawable.Drawable;
import com.sec.android.app.launcher.R;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22372e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f f22373h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e(f fVar, int i6) {
        super(0);
        this.f22372e = i6;
        this.f22373h = fVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f22372e;
        f fVar = this.f22373h;
        switch (i6) {
            case 0:
                return Integer.valueOf(fVar.f22375b.getInsets().left + fVar.f22375b.getCutout().left);
            case 1:
                return Integer.valueOf((fVar.c() - fVar.l()) / 2);
            case 2:
                return Integer.valueOf(fVar.f22375b.getInsets().bottom);
            case 3:
                return Integer.valueOf(((Number) fVar.f22378e.getValue()).intValue() + fVar.k());
            case 4:
                return Integer.valueOf(fVar.k());
            case 5:
            default:
                return Integer.valueOf(fVar.f22375b.getInsets().right + fVar.f22375b.getCutout().right);
            case 6:
                return Integer.valueOf(((fVar.j() - fVar.g()) - fVar.e()) - fVar.f());
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Drawable mo181invoke() {
        int i6 = this.f22372e;
        f fVar = this.f22373h;
        switch (i6) {
            case 5:
                return f.a(fVar, R.drawable.ic_page_edit_settings, fVar.e());
            case 6:
            default:
                return f.a(fVar, R.drawable.ic_page_edit_widgets, fVar.e());
            case 7:
                return f.a(fVar, R.drawable.ic_page_edit_theme, fVar.e());
            case 8:
                return f.a(fVar, R.drawable.ic_page_edit_wallpapers, fVar.e());
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f22372e) {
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
            default:
                return mo181invoke();
        }
    }
}
