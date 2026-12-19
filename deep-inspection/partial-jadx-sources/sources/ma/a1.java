package ma;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class a1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17566e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17567h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a1(ApplistViewModel applistViewModel, Continuation continuation) {
        super(2, continuation);
        this.f17567h = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a1(this.f17567h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17566e;
        ApplistViewModel applistViewModel = this.f17567h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        PackageEventOperator packageEventOperator = applistViewModel.f6656i;
        ObservableArrayList observableArrayList = applistViewModel.D;
        this.f17566e = 1;
        if (packageEventOperator.handleIconCacheUpdated(observableArrayList, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        PackageEventOperator packageEventOperator2 = applistViewModel.f6656i;
        ArrayList arrayList = applistViewModel.E;
        this.f17566e = 2;
        if (packageEventOperator2.handleIconCacheUpdated(arrayList, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
