package p8;

import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19757e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f19758h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f19759i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f19760j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(PreferenceDataSource preferenceDataSource, int i6, int i10, Continuation continuation) {
        super(2, continuation);
        this.f19758h = preferenceDataSource;
        this.f19759i = i6;
        this.f19760j = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b0(this.f19758h, this.f19759i, this.f19760j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19757e;
        if (i6 == 0) {
            uh.a.l0(obj);
            PreferenceDataSource preferenceDataSource = this.f19758h;
            String str = this.f19759i + "X" + this.f19760j;
            this.f19757e = 1;
            if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_FOLDER_GRID, str, null, this, 4, null) == coroutine_suspended) {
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
