package fd;

import android.content.ComponentName;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.DoAutoRotationEventData;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class n0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f11102e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v0 f11103h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(v0 v0Var, Continuation continuation) {
        super(2, continuation);
        this.f11103h = v0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n0 n0Var = new n0(this.f11103h, continuation);
        n0Var.f11102e = obj;
        return n0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        n0 n0Var = (n0) create((DoAutoRotationEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        n0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        cd.e eVar;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        DoAutoRotationEventData doAutoRotationEventData = (DoAutoRotationEventData) this.f11102e;
        int id2 = doAutoRotationEventData.getId();
        v0 v0Var = this.f11103h;
        if (id2 == v0Var.getHoneyData().getId()) {
            LogTagBuildersKt.info(v0Var, "DoAutoRotation itemId=" + v0Var.getHoneyData().getId() + ", componentName=" + doAutoRotationEventData.getComponentName() + ", duration=" + doAutoRotationEventData + ".duration, isVisible=" + doAutoRotationEventData + ".isVisible");
            if (doAutoRotationEventData.isVisible()) {
                StackedWidgetViewModel stackedWidgetViewModelE = v0Var.e();
                ComponentName componentName = doAutoRotationEventData.getComponentName();
                long duration = doAutoRotationEventData.getDuration();
                cd.g gVar = stackedWidgetViewModelE.f7146s;
                if (((gVar == null || gVar.f4549e) ? false : true) || componentName == null) {
                    Integer numValueOf = gVar != null ? Integer.valueOf(gVar.f4545a) : null;
                    cd.g gVar2 = stackedWidgetViewModelE.f7146s;
                    LogTagBuildersKt.info(stackedWidgetViewModelE, "doAutoRotation() not worked. stackedWidgetItem: " + numValueOf + ", autoRotation: " + (gVar2 != null ? Boolean.valueOf(gVar2.f4549e) : null) + ", componentName: " + componentName);
                } else {
                    Iterator it = stackedWidgetViewModelE.w.iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                        eVar = (cd.e) next;
                    } while (!(gi.k.d(eVar.f4532a.f4537i, componentName.flattenToString()) || gi.k.d(eVar.f4532a.f4537i, componentName.flattenToShortString())));
                    cd.e eVar2 = (cd.e) next;
                    if (eVar2 != null) {
                        int i6 = eVar2.f4532a.f4541m;
                        LogTagBuildersKt.info(stackedWidgetViewModelE, "doAutoRotation() snapIdx: " + i6 + ", duration: " + duration);
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(stackedWidgetViewModelE), null, null, new hd.a(stackedWidgetViewModelE, i6, null), 3, null);
                        if (duration > 0 && stackedWidgetViewModelE.f7127e0 == null) {
                            stackedWidgetViewModelE.f7127e0 = BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(stackedWidgetViewModelE), null, null, new hd.b(duration, stackedWidgetViewModelE, null), 3, null);
                        }
                    }
                }
            } else {
                v0Var.e().u();
            }
        }
        return mm.n.f17980a;
    }
}
