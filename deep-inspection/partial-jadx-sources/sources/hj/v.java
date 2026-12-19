package hj;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.ui.common.ModelFeature;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ z f13811e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(z zVar, Continuation continuation) {
        super(2, continuation);
        this.f13811e = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new v(this.f13811e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v vVar = (v) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        vVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001b  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        String str;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        SALoggingUtils sALoggingUtils = SALoggingUtils.INSTANCE;
        if (ModelFeature.Companion.isFoldModel()) {
            boolean z2 = ki.c.f16551a;
            if (ki.b.a()) {
                str = "EG_201_S1";
            } else {
                str = "EG_201";
            }
        } else {
            str = "EG_201";
        }
        sALoggingUtils.sendEvent(str, (12 & 2) != 0 ? "" : null, (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
        AppsEdgeViewModel appsEdgeViewModel = this.f13811e.f13824h;
        appsEdgeViewModel.getClass();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel), appsEdgeViewModel.f7780t, null, new jj.u(appsEdgeViewModel, null), 2, null);
        return mm.n.f17980a;
    }
}
