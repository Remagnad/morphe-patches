package ml;

import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17945e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f17946h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f17947i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f17948j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(PreferenceDataSource preferenceDataSource, int i6, int i10, Continuation continuation) {
        super(2, continuation);
        this.f17946h = preferenceDataSource;
        this.f17947i = i6;
        this.f17948j = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f17946h, this.f17947i, this.f17948j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17945e;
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
        PreferenceDataSource preferenceDataSource = this.f17946h;
        Integer numBoxInt = Boxing.boxInt(this.f17947i);
        this.f17945e = 1;
        if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX, numBoxInt, null, this, 4, null) == coroutine_suspended) {
            return coroutine_suspended;
        }
        PreferenceDataSource preferenceDataSource2 = this.f17946h;
        Integer numBoxInt2 = Boxing.boxInt(this.f17948j);
        this.f17945e = 2;
        if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource2, PreferenceDataSource.Constants.KEY_WORKSPACE_CELLY, numBoxInt2, null, this, 4, null) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
