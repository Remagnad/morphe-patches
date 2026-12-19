package eb;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class f1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9364e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f9365h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ h1 f9366i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f1(h1 h1Var, Continuation continuation) {
        super(2, continuation);
        this.f9366i = h1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f1 f1Var = new f1(this.f9366i, continuation);
        f1Var.f9365h = obj;
        return f1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f1) create((HomeUpDataSource.FolderIconGrid) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        mm.n nVar;
        FolderItem folderItem;
        MutableLiveData<x0.h> supplier;
        x0.h value;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9364e;
        mm.n nVar2 = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            HomeUpDataSource.FolderIconGrid folderIconGrid = (HomeUpDataSource.FolderIconGrid) this.f9365h;
            FolderIconSupplier.Companion.setIconGrid(folderIconGrid.getGridX());
            h1 h1Var = this.f9366i;
            bb.g gVar = h1Var.f9503n;
            if (gVar == null || (folderItem = gVar.f3689h) == null || (supplier = folderItem.getSupplier()) == null || (value = supplier.getValue()) == null) {
                nVar = null;
            } else {
                if (((FolderIconSupplier) value).getDrawGridX() == folderIconGrid.getGridX()) {
                    return nVar2;
                }
                nVar = nVar2;
            }
            if (nVar == null) {
                return nVar2;
            }
            LogTagBuildersKt.info(h1Var, "setIconGridChange " + folderIconGrid.getGridX() + " " + h1Var.n().d0());
            Job job = h1Var.n().f13092t0;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            h1Var.n().f13092t0 = null;
            this.f9364e = 1;
            if (h1Var.B(true, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar2;
    }
}
