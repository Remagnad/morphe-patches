package of;

import android.os.Bundle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class b3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f18957e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f18958h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerViewModel f18959i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b3(b5 b5Var, WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel, Continuation continuation) {
        super(2, continuation);
        this.f18958h = b5Var;
        this.f18959i = workspaceFastRecyclerViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b3 b3Var = new b3(this.f18958h, this.f18959i, continuation);
        b3Var.f18957e = ((Number) obj).intValue();
        return b3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b3) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f18957e;
        b5 b5Var = this.f18958h;
        boolean zL = b5Var.l();
        mm.n nVar = mm.n.f17980a;
        if (zL) {
            LogTagBuildersKt.info(this.f18959i, "isPreview, so not update current page. (page=" + i6 + ")");
            return nVar;
        }
        if (i6 == 0) {
            Bundle bundleI = b5Var.i();
            if (bundleI != null) {
                bundleI.putBoolean(SharedDataConstants.WORKSPACE_IS_MINUSONE_PAGE, true);
                LogTagBuildersKt.info(b5Var, "Is minusone page true");
            }
        } else {
            Bundle bundleI2 = b5Var.i();
            if (bundleI2 != null) {
                bundleI2.putBoolean(SharedDataConstants.WORKSPACE_IS_MINUSONE_PAGE, false);
                LogTagBuildersKt.info(b5Var, "Is minusone page false");
            }
        }
        Bundle bundleI3 = b5Var.i();
        if (bundleI3 != null) {
            bundleI3.putInt(SharedDataConstants.WORKSPACE_CURRENT_PAGE, i6);
            LogTagBuildersKt.info(b5Var, "Save workspace current page : " + i6);
        }
        return nVar;
    }
}
