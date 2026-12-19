package fd;

import androidx.recyclerview.widget.k1;
import androidx.viewpager2.widget.ViewPager2;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ v0 f11068e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(v0 v0Var) {
        super(1);
        this.f11068e = v0Var;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        ViewPager2 viewPager2;
        Boolean bool = (Boolean) obj;
        v0 v0Var = this.f11068e;
        T value = v0Var.e().f7152z.getValue();
        Boolean bool2 = Boolean.TRUE;
        if (gi.k.d(value, bool2) && gi.k.d(bool, bool2)) {
            LogTagBuildersKt.info(v0Var, "Id=" + v0Var.e().f7145r + ", childItemRemoved");
            HoneyState honeyState = v0Var.e().f7147t;
            if (gi.k.d(honeyState, HomeScreen.StackedWidgetEdit.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.EditStackWidgetList.INSTANCE)) {
                bd.e eVar = v0Var.f11151s;
                k1 adapter = (eVar == null || (viewPager2 = eVar.f3765j) == null) ? null : viewPager2.getAdapter();
                if (adapter instanceof h) {
                    LogTagBuildersKt.info(v0Var, "updateEditStackedWidgetItem");
                    ((h) adapter).d(v0Var.e().f7150x, v0Var.e().f7146s);
                }
            } else if (v0Var.e().r()) {
                v0Var.e().v();
            } else {
                v0Var.j();
            }
        }
        return mm.n.f17980a;
    }
}
