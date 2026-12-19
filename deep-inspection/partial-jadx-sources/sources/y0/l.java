package y0;

import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleController;
import androidx.lifecycle.LifecycleEventObserver;
import androidx.lifecycle.LifecycleOwner;
import com.android.systemui.statusbar.policy.CallbackController;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l implements LifecycleEventObserver {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25868e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f25869h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f25870i;

    public /* synthetic */ l(int i6, Object obj, Object obj2) {
        this.f25868e = i6;
        this.f25869h = obj;
        this.f25870i = obj2;
    }

    @Override // androidx.lifecycle.LifecycleEventObserver
    public final void onStateChanged(LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
        int i6 = this.f25868e;
        Object obj = this.f25870i;
        Object obj2 = this.f25869h;
        switch (i6) {
            case 0:
                o oVar = (o) obj2;
                q qVar = (q) obj;
                oVar.getClass();
                if (event == Lifecycle.Event.ON_DESTROY) {
                    oVar.c(qVar);
                }
                break;
            case 1:
                LifecycleController.m9observer$lambda0((LifecycleController) obj2, (Job) obj, lifecycleOwner, event);
                break;
            default:
                ((CallbackController) obj2).lambda$observe$0(obj, lifecycleOwner, event);
                break;
        }
    }
}
