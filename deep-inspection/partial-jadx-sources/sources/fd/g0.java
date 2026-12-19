package fd;

import android.content.ComponentName;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11055e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v0 f11056h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g0(v0 v0Var, int i6) {
        super(1);
        this.f11055e = i6;
        this.f11056h = v0Var;
    }

    public final void a(Boolean bool) {
        cd.g gVar;
        int i6 = this.f11055e;
        v0 v0Var = this.f11056h;
        switch (i6) {
            case 0:
                T value = v0Var.e().f7152z.getValue();
                Boolean bool2 = Boolean.TRUE;
                if (gi.k.d(value, bool2)) {
                    boolean zD = gi.k.d(bool, bool2);
                    IntelligentPlatformManager intelligentPlatformManager = v0Var.f11142j;
                    if (!zD) {
                        LogTagBuildersKt.info(v0Var, "disableAndUnsubscribeWidgetFocus from autoRotationOption");
                        v0.a(v0Var, intelligentPlatformManager);
                    } else {
                        LogTagBuildersKt.info(v0Var, "enableAndSubscribeWidgetFocus from autoRotationOption");
                        v0Var.c(intelligentPlatformManager);
                    }
                    break;
                }
                break;
            case 1:
                if (gi.k.d(v0Var.e().f7152z.getValue(), Boolean.TRUE) && gi.k.d(bool, Boolean.FALSE) && (gVar = v0Var.e().f7146s) != null && gVar.f4549e) {
                    IntelligentPlatformManager intelligentPlatformManager2 = v0Var.f11142j;
                    LogTagBuildersKt.info(intelligentPlatformManager2, "updateWidgetFocus");
                    ArrayList arrayListK = v0Var.e().k();
                    if (!arrayListK.isEmpty()) {
                        ArrayList<ComponentName> arrayList = new ArrayList<>();
                        arrayList.addAll(arrayListK);
                        intelligentPlatformManager2.updateWidgetFocus(v0Var.getHoneyData().getId(), arrayList);
                    }
                }
                break;
            default:
                if (!gi.k.d(bool, Boolean.TRUE)) {
                    v0.a(v0Var, v0Var.f11142j);
                } else {
                    v0Var.c(v0Var.f11142j);
                }
                break;
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f11055e) {
            case 0:
                a((Boolean) obj);
                break;
            case 1:
                a((Boolean) obj);
                break;
            default:
                a((Boolean) obj);
                break;
        }
        return nVar;
    }
}
