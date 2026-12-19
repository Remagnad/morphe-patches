package hb;

import android.os.Trace;
import androidx.databinding.ObservableArrayList;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.model.PackageEventOperator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i0 f13051e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f13052h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(i0 i0Var, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f13051e = i0Var;
        this.f13052h = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f13051e, this.f13052h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        i0 i0Var = this.f13051e;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        try {
            Trace.beginSection("folder loaded " + i0Var.f13069i);
            boolean z2 = this.f13052h;
            mm.n nVar = mm.n.f17980a;
            ObservableArrayList observableArrayList = i0Var.f13071j;
            if (z2 && observableArrayList.size() < 2) {
                um.c cVar = i0Var.f13081o;
                if (cVar != null) {
                    cVar.invoke(Boxing.boxBoolean(false));
                }
                i0Var.f13081o = null;
                um.c cVar2 = i0Var.f13079n;
                if (cVar2 != null) {
                    cVar2.invoke(Boxing.boxBoolean(false));
                }
                i0Var.f13079n = null;
                i0Var.I0(true);
                return nVar;
            }
            i0Var.j();
            PackageEventOperator.registerAppBadgeEvent$default(i0Var.g0(), i0Var.f13071j, ViewModelKt.getViewModelScope(i0Var), i0Var.getTag() + "|" + i0Var.f13069i, 0, 8, null);
            i0Var.g0().registerAppTimerEvent(observableArrayList, ViewModelKt.getViewModelScope(i0Var));
            i0Var.g0().checkValidationForSecureFolder(observableArrayList, new g(0, i0Var));
            i0Var.f13075l.setValue(Boxing.boxBoolean(false));
            um.c cVar3 = i0Var.f13081o;
            if (cVar3 != null) {
                cVar3.invoke(Boxing.boxBoolean(true));
            }
            i0Var.f13081o = null;
            i0.a(i0Var);
            um.c cVar4 = i0Var.f13079n;
            if (cVar4 != null) {
                cVar4.invoke(Boxing.boxBoolean(true));
            }
            i0Var.f13079n = null;
            i0Var.n1();
            um.a aVar = i0Var.f13096v0;
            if (aVar != null) {
                aVar.mo181invoke();
                i0Var.f13096v0 = null;
            }
            LogTagBuildersKt.info(i0Var, "load success: " + i0Var.d0());
            return nVar;
        } finally {
            Trace.endSection();
        }
    }
}
