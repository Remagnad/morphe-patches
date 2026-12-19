package pf;

import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20058e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerViewModel f20059h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f20060i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel, int i6, Continuation continuation) {
        super(2, continuation);
        this.f20059h = workspaceFastRecyclerViewModel;
        this.f20060i = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f20059h, this.f20060i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20058e;
        if (i6 == 0) {
            uh.a.l0(obj);
            WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = this.f20059h;
            PreferenceDataSource preferenceDataSource = workspaceFastRecyclerViewModel.f7540i;
            String str = workspaceFastRecyclerViewModel.getUpdateCoverSetting() ? PreferenceDataSource.Constants.KEY_DEFAULT_COVER_HOME_PAGE : PreferenceDataSource.Constants.KEY_DEFAULT_HOME_PAGE;
            Integer numBoxInt = Boxing.boxInt(this.f20060i);
            this.f20058e = 1;
            if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, str, numBoxInt, null, this, 4, null) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
