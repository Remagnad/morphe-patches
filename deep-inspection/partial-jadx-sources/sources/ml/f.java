package ml;

import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17931e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f17932h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f17933i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f17934j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(PreferenceDataSource preferenceDataSource, int i6, int i10, Continuation continuation) {
        super(2, continuation);
        this.f17932h = preferenceDataSource;
        this.f17933i = i6;
        this.f17934j = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f17932h, this.f17933i, this.f17934j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17931e;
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
        PreferenceDataSource preferenceDataSource = this.f17932h;
        Integer numBoxInt = Boxing.boxInt(this.f17933i);
        this.f17931e = 1;
        if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_APPLIST_CELLX, numBoxInt, null, this, 4, null) == coroutine_suspended) {
            return coroutine_suspended;
        }
        PreferenceDataSource preferenceDataSource2 = this.f17932h;
        Integer numBoxInt2 = Boxing.boxInt(this.f17934j);
        this.f17931e = 2;
        if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource2, PreferenceDataSource.Constants.KEY_APPLIST_CELLY, numBoxInt2, null, this, 4, null) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
