package p8;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.finderaccess.FinderAccessPlugin;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class t0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f19871e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u0 f19872h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t0(u0 u0Var, Continuation continuation) {
        super(2, continuation);
        this.f19872h = u0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        t0 t0Var = new t0(this.f19872h, continuation);
        t0Var.f19871e = ((Boolean) obj).booleanValue();
        return t0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        t0 t0Var = (t0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        t0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f19871e;
        x xVar = (x) this.f19872h.f19902i.get(Boxing.boxInt(2));
        if (xVar != null && z2) {
            Plugin plugin = xVar.f19899b;
            FinderAccessPlugin finderAccessPlugin = plugin instanceof FinderAccessPlugin ? (FinderAccessPlugin) plugin : null;
            if (finderAccessPlugin != null) {
                finderAccessPlugin.onExpandPanelSettingChanged(true);
            }
        }
        return mm.n.f17980a;
    }
}
