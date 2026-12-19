package p8;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.apptray.ExpandableAppsGrid;
import com.sec.android.app.launcher.plugins.home.ExpandableHomeGrid;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class b extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19753e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ int f19754h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ int f19755i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ LogTag f19756j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(LogTag logTag, Continuation continuation, int i6) {
        super(3, continuation);
        this.f19753e = i6;
        this.f19756j = logTag;
    }

    public final Object a(int i6, int i10, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i11 = this.f19753e;
        LogTag logTag = this.f19756j;
        switch (i11) {
            case 0:
                b bVar = new b((c) logTag, continuation, 0);
                bVar.f19754h = i6;
                bVar.f19755i = i10;
                return bVar.invokeSuspend(nVar);
            case 1:
                b bVar2 = new b((u0) logTag, continuation, 1);
                bVar2.f19754h = i6;
                bVar2.f19755i = i10;
                return bVar2.invokeSuspend(nVar);
            default:
                b bVar3 = new b((xd.r0) logTag, continuation, 2);
                bVar3.f19754h = i6;
                bVar3.f19755i = i10;
                return bVar3.invokeSuspend(nVar);
        }
    }

    @Override // um.f
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        switch (this.f19753e) {
            case 0:
                break;
            case 1:
                break;
            default:
                break;
        }
        return a(((Number) obj).intValue(), ((Number) obj2).intValue(), (Continuation) obj3);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Integer num;
        Integer num2;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f19753e;
        LogTag logTag = this.f19756j;
        switch (i6) {
            case 0:
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                uh.a.l0(obj);
                int i10 = this.f19754h;
                int i11 = this.f19755i;
                x xVar = (x) ((c) logTag).f19902i.get(Boxing.boxInt(1));
                if (xVar != null) {
                    Plugin plugin = xVar.f19899b;
                    ExpandableAppsGrid expandableAppsGrid = plugin instanceof ExpandableAppsGrid ? (ExpandableAppsGrid) plugin : null;
                    if (expandableAppsGrid != null) {
                        expandableAppsGrid.setCurrentAppsGrid(i10, i11);
                        return nVar;
                    }
                }
                return null;
            case 1:
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                uh.a.l0(obj);
                int i12 = this.f19754h;
                int i13 = this.f19755i;
                x xVar2 = (x) ((u0) logTag).f19902i.get(Boxing.boxInt(0));
                if (xVar2 != null) {
                    Plugin plugin2 = xVar2.f19899b;
                    ExpandableHomeGrid expandableHomeGrid = plugin2 instanceof ExpandableHomeGrid ? (ExpandableHomeGrid) plugin2 : null;
                    if (expandableHomeGrid != null) {
                        expandableHomeGrid.setCurrentHomeGrid(i12, i13);
                        return nVar;
                    }
                }
                return null;
            default:
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                uh.a.l0(obj);
                int i14 = this.f19754h;
                int i15 = this.f19755i;
                xd.r0 r0Var = (xd.r0) logTag;
                if (!((Boolean) r0Var.l().f7259p.getValue()).booleanValue() && ((num2 = (Integer) r0Var.l().w.get()) == null || num2.intValue() != i14)) {
                    LogTagBuildersKt.info(r0Var, "update history : " + i14);
                    r0Var.l().w.set(Boxing.boxInt(i14));
                } else if (((Boolean) r0Var.l().f7259p.getValue()).booleanValue() && ((num = (Integer) r0Var.l().f7266x.get()) == null || num.intValue() != i15)) {
                    LogTagBuildersKt.info(r0Var, "update running : " + i15);
                    r0Var.l().f7266x.set(Boxing.boxInt(i15));
                }
                return nVar;
        }
    }
}
