package fd;

import android.app.Activity;
import android.content.Context;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class v extends kotlin.jvm.internal.j implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11138e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(int i6, Object obj) {
        super(1, obj, y.class, "onCancelCallback", "onCancelCallback(Z)V");
        this.f11138e = i6;
        if (i6 != 1) {
        } else {
            super(1, obj, v0.class, "startWidgetConfigActivity", "startWidgetConfigActivity(I)Z");
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        switch (this.f11138e) {
            case 0:
                boolean zBooleanValue = ((Boolean) obj).booleanValue();
                y yVar = (y) this.receiver;
                LogTagBuildersKt.info(yVar, "Id=" + yVar.f11165m.f7145r + " onCancelCallback - itemMoved: " + zBooleanValue);
                if (!zBooleanValue) {
                    yVar.f11167o.mo181invoke();
                }
                return mm.n.f17980a;
            default:
                int iIntValue = ((Number) obj).intValue();
                v0 v0Var = (v0) this.receiver;
                HoneyAppWidgetHost currentHost = v0Var.f11140h.getCurrentHost();
                Context context = v0Var.getContext();
                gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
                return Boolean.valueOf(currentHost.startConfigActivityIfNeeded((Activity) context, iIntValue, 5));
        }
    }
}
