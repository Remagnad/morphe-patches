package xd;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.samsung.app.honeyspace.edge.controller.traystate.TrayStateTrigger;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class i0 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25518e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f25519h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f25520i;

    public /* synthetic */ i0(r0 r0Var, boolean z2) {
        this.f25518e = 1;
        this.f25519h = z2;
        this.f25520i = r0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        MutableStateFlow state;
        StateFlow stateFlow;
        boolean z2 = false;
        int i6 = this.f25518e;
        boolean z3 = this.f25519h;
        Object obj = this.f25520i;
        switch (i6) {
            case 0:
                r0 r0Var = (r0) obj;
                gi.k.m(r0Var, "this$0");
                yd.c cVar = r0Var.L;
                if (cVar != null && (stateFlow = ((yd.b) cVar).f26090x) != null && ((Boolean) stateFlow.getValue()).booleanValue()) {
                    z2 = true;
                }
                if ((!z2 || !z3) && (state = HoneySharedDataKt.getState(r0Var.f25562h, "IsTaskbarStashed")) != null) {
                    state.setValue(Boolean.valueOf(z3));
                }
                break;
            case 1:
                r0 r0Var2 = (r0) obj;
                if (!z3) {
                    yd.c cVar2 = r0Var2.L;
                } else {
                    yd.c cVar3 = r0Var2.L;
                    if (cVar3 != null) {
                        ((yd.b) cVar3).f26094j.getProperty(0).setValue(1.0f);
                    }
                }
                break;
            default:
                ((TrayStateTrigger) obj).lambda$requestSystemKeyEvent$3(z3);
                break;
        }
    }

    public /* synthetic */ i0(boolean z2, int i6, Object obj) {
        this.f25518e = i6;
        this.f25520i = obj;
        this.f25519h = z2;
    }
}
