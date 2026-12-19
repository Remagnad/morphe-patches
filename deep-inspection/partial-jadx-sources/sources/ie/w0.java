package ie;

import android.R;
import android.content.Context;
import android.view.ContextThemeWrapper;
import android.widget.Toast;
import com.honeyspace.common.log.LogTag;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class w0 extends kotlin.jvm.internal.j implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14511e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(int i6, LogTag logTag) {
        super(0, logTag, x0.class, "showNotSupportedSplitScreenToast", "showNotSupportedSplitScreenToast()V");
        this.f14511e = i6;
        if (i6 == 1) {
            super(0, logTag, q1.class, "onTaskViewEnterAnimReady", "onTaskViewEnterAnimReady()V");
        } else if (i6 != 2) {
        } else {
            super(0, logTag, q1.class, "onTaskViewAddComplete", "onTaskViewAddComplete()V");
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f14511e) {
            case 0:
                invoke();
                break;
            case 1:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }

    public final void invoke() {
        switch (this.f14511e) {
            case 0:
                x0 x0Var = (x0) this.receiver;
                x0Var.getClass();
                Context context = x0Var.f14517e;
                Toast.makeText(new ContextThemeWrapper(context, R.style.Theme.DeviceDefault.Light), context.getResources().getString(com.sec.android.app.launcher.R.string.cant_use_this_app_in_multi_window_view_tpop), 0).show();
                break;
            case 1:
                q1.c((q1) this.receiver);
                break;
            default:
                q1.b((q1) this.receiver);
                break;
        }
    }
}
