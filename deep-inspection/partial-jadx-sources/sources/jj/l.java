package jj;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;
import of.f1;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15677e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15678h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15679i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(AppsEdgeViewModel appsEdgeViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15679i = appsEdgeViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l lVar = new l(this.f15679i, continuation);
        lVar.f15678h = obj;
        return lVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((PackageOperation) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:30:0x009a A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objEmit;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15677e;
        mm.n nVar = mm.n.f17980a;
        int i10 = 1;
        if (i6 == 0) {
            uh.a.l0(obj);
            PackageOperation packageOperation = (PackageOperation) this.f15678h;
            this.f15677e = 1;
            AppsEdgeViewModel appsEdgeViewModel = this.f15679i;
            appsEdgeViewModel.getClass();
            boolean z2 = packageOperation instanceof PackageOperation.Removed;
            MutableStateFlow mutableStateFlow = appsEdgeViewModel.I;
            if (z2) {
                h hVar = new h(appsEdgeViewModel, 0);
                appsEdgeViewModel.f7777q.handlePackageRemoved((List) mutableStateFlow.getValue(), (PackageOperation.Removed) packageOperation, hVar);
            } else {
                if (packageOperation instanceof PackageOperation.Changed) {
                    objEmit = appsEdgeViewModel.f7777q.handlePackageChanged((List) mutableStateFlow.getValue(), (PackageOperation.Changed) packageOperation, true, null, f1.D, f1.E, new h(appsEdgeViewModel, i10), new h(appsEdgeViewModel, 2), this);
                    if (objEmit != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    }
                } else if (packageOperation instanceof PackageOperation.Suspended) {
                    objEmit = appsEdgeViewModel.Q.emit(packageOperation, this);
                    if (objEmit != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    }
                } else if (!(packageOperation instanceof PackageOperation.Added) && !(packageOperation instanceof PackageOperation.Available) && !(packageOperation instanceof PackageOperation.Unavailable)) {
                    boolean z3 = packageOperation instanceof PackageOperation.ShortcutChanged;
                }
                if (objEmit == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            objEmit = nVar;
            if (objEmit == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}
