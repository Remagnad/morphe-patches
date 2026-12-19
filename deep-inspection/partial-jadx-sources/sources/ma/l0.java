package ma;

import android.graphics.Point;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17633e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17634h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(ApplistViewModel applistViewModel, Continuation continuation) {
        super(2, continuation);
        this.f17634h = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l0(this.f17634h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17633e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ApplistViewModel applistViewModel = this.f17634h;
            StateFlow<Point> folderGrid = applistViewModel.f6659j.getFolderGrid();
            q4.e eVar = new q4.e(14, applistViewModel);
            this.f17633e = 1;
            if (folderGrid.collect(eVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new androidx.fragment.app.y();
    }
}
