package j8;

import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15072e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f15073h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.x f15074i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ t f15075j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.x f15076k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(PreferenceDataSource preferenceDataSource, kotlin.jvm.internal.x xVar, t tVar, kotlin.jvm.internal.x xVar2, Continuation continuation) {
        super(2, continuation);
        this.f15073h = preferenceDataSource;
        this.f15074i = xVar;
        this.f15075j = tVar;
        this.f15076k = xVar2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r(this.f15073h, this.f15074i, this.f15075j, this.f15076k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15072e;
        t tVar = this.f15075j;
        PreferenceDataSource preferenceDataSource = this.f15073h;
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
        Integer numBoxInt = Boxing.boxInt(this.f15074i.f16617e);
        DisplayType displayType = tVar.f15089h;
        this.f15072e = 1;
        if (preferenceDataSource.save(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX, numBoxInt, displayType, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        Integer numBoxInt2 = Boxing.boxInt(this.f15076k.f16617e);
        DisplayType displayType2 = tVar.f15089h;
        this.f15072e = 2;
        if (preferenceDataSource.save(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLY, numBoxInt2, displayType2, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
