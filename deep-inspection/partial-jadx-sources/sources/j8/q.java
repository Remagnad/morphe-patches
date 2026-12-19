package j8;

import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15067e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f15068h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.x f15069i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ t f15070j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.x f15071k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(PreferenceDataSource preferenceDataSource, kotlin.jvm.internal.x xVar, t tVar, kotlin.jvm.internal.x xVar2, Continuation continuation) {
        super(2, continuation);
        this.f15068h = preferenceDataSource;
        this.f15069i = xVar;
        this.f15070j = tVar;
        this.f15071k = xVar2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f15068h, this.f15069i, this.f15070j, this.f15071k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15067e;
        t tVar = this.f15070j;
        PreferenceDataSource preferenceDataSource = this.f15068h;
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
        Integer numBoxInt = Boxing.boxInt(this.f15069i.f16617e);
        DisplayType displayType = tVar.f15089h;
        this.f15067e = 1;
        if (preferenceDataSource.save(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX, numBoxInt, displayType, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        Integer numBoxInt2 = Boxing.boxInt(this.f15071k.f16617e);
        DisplayType displayType2 = tVar.f15089h;
        this.f15067e = 2;
        if (preferenceDataSource.save(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLY, numBoxInt2, displayType2, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
