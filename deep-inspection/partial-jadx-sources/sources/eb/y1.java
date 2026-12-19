package eb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class y1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9644e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f9645h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ OpenFolderFRView f9646i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y1(OpenFolderFRView openFolderFRView, Continuation continuation) {
        super(2, continuation);
        this.f9646i = openFolderFRView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        y1 y1Var = new y1(this.f9646i, continuation);
        y1Var.f9645h = obj;
        return y1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((y1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        int i6;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f9644e;
        OpenFolderFRView openFolderFRView = this.f9646i;
        if (i10 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f9645h;
            LogTagBuildersKt.info(openFolderFRView, "getScrollJob()");
            this.f9645h = coroutineScope2;
            this.f9644e = 1;
            if (DelayKt.delay(500L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f9645h;
            uh.a.l0(obj);
        }
        boolean zIsActive = CoroutineScopeKt.isActive(coroutineScope);
        mm.n nVar = mm.n.f17980a;
        if (zIsActive && (i6 = openFolderFRView.f6802j) != -1) {
            if (i6 == 0) {
                openFolderFRView.scrollLeft();
                openFolderFRView.f6801i = -1;
            } else if (i6 == 1) {
                openFolderFRView.scrollRight();
                openFolderFRView.f6801i = -1;
            }
            openFolderFRView.f6802j = -1;
            Job job = openFolderFRView.f6804l;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            openFolderFRView.f6804l = null;
            openFolderFRView.f6804l = openFolderFRView.getScrollPauseJob();
        }
        return nVar;
    }
}
