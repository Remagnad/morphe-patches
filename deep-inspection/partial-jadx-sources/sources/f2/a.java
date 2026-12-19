package f2;

import androidx.picker.features.composable.custom.CustomStrategy;
import androidx.picker.features.composable.widget.d;
import java.util.List;
import kotlin.jvm.internal.k;
import nm.j;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10141e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ CustomStrategy f10142h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(CustomStrategy customStrategy, int i6) {
        super(0);
        this.f10141e = i6;
        this.f10142h = customStrategy;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f10141e) {
            case 0:
                break;
            default:
                break;
        }
        return mo181invoke();
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List mo181invoke() {
        int i6 = this.f10141e;
        CustomStrategy customStrategy = this.f10142h;
        switch (i6) {
            case 0:
                return customStrategy.getCustomFrameList();
            default:
                return m.P0(customStrategy.getCustomWidgetList(), j.m1(d.values()));
        }
    }
}
