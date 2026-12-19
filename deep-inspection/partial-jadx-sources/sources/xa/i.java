package xa;

import android.os.UserHandle;
import android.os.UserManager;
import com.honeyspace.ui.common.entity.HoneyPot;
import hc.q1;
import mm.n;
import of.b5;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25269e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HoneyPot f25270h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ i(HoneyPot honeyPot, int i6) {
        super(1);
        this.f25269e = i6;
        this.f25270h = honeyPot;
    }

    public final void invoke(String str) {
        int i6 = this.f25269e;
        HoneyPot honeyPot = this.f25270h;
        switch (i6) {
            case 1:
                gi.k.m(str, "it");
                q1 q1Var = (q1) honeyPot;
                q1.f(q1Var).c(q1Var.getContext().getResources().getConfiguration().semDisplayDeviceType, str);
                break;
            default:
                gi.k.m(str, "it");
                b5 b5Var = (b5) honeyPot;
                b5Var.j().b(b5Var.getContext().getResources().getConfiguration().semDisplayDeviceType, str);
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        n nVar = n.f17980a;
        switch (this.f25269e) {
            case 0:
                n2.d dVar = (n2.d) obj;
                gi.k.m(dVar, "it");
                return Boolean.valueOf(((UserManager) ((l) this.f25270h).getContext().getSystemService(UserManager.class)).isQuietModeEnabled(UserHandle.semOf(dVar.f().a())));
            case 1:
                invoke((String) obj);
                return nVar;
            default:
                invoke((String) obj);
                return nVar;
        }
    }
}
