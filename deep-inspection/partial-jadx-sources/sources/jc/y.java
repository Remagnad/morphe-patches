package jc;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15431e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f15432h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ PackageOperation f15433i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(HotseatViewModel hotseatViewModel, List list, PackageOperation packageOperation, Continuation continuation) {
        super(2, continuation);
        this.f15431e = hotseatViewModel;
        this.f15432h = list;
        this.f15433i = packageOperation;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new y(this.f15431e, this.f15432h, this.f15433i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        y yVar = (y) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        yVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HotseatViewModel hotseatViewModel = this.f15431e;
        PackageEventOperator packageEventOperator = hotseatViewModel.f6990j;
        PackageOperation packageOperation = this.f15433i;
        v vVar = new v(hotseatViewModel, 1);
        v vVar2 = new v(hotseatViewModel, 2);
        packageEventOperator.handleShortcutChanged(this.f15432h, (PackageOperation.ShortcutChanged) packageOperation, vVar, vVar2);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new x(hotseatViewModel, packageOperation, null), 3, null);
        return mm.n.f17980a;
    }
}
