package ma;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17677e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17678h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(ApplistViewModel applistViewModel, Continuation continuation) {
        super(2, continuation);
        this.f17678h = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t(this.f17678h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17677e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f17677e = 1;
            if (DelayKt.delay(450L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        ApplistViewModel applistViewModel = this.f17678h;
        applistViewModel.R1 = null;
        if (!applistViewModel.P1) {
            ArrayList arrayList = applistViewModel.Q1;
            if (!arrayList.isEmpty()) {
                LogTagBuildersKt.info(applistViewModel, "start pending operations. size = " + arrayList.size());
                Iterator it = nm.m.Q0(arrayList).iterator();
                while (it.hasNext()) {
                    applistViewModel.f6656i.pendingPackageOperation((PackageOperation) it.next());
                }
                arrayList.clear();
                applistViewModel.v0();
            }
        }
        return mm.n.f17980a;
    }
}
