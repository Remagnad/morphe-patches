package of;

import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneSwitch;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19266e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOneSwitch f19267h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f19268i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(MinusOneSwitch minusOneSwitch, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f19267h = minusOneSwitch;
        this.f19268i = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t(this.f19267h, this.f19268i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19266e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CommonSettingsDataSource commonDataSource = this.f19267h.getCommonDataSource();
            this.f19266e = 1;
            if (commonDataSource.save(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE, this.f19268i, this) == coroutine_suspended) {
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
