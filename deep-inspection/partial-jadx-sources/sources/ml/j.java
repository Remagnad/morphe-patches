package ml;

import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17941e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f17942h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f17943i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f17944j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(PreferenceDataSource preferenceDataSource, int i6, int i10, Continuation continuation) {
        super(2, continuation);
        this.f17942h = preferenceDataSource;
        this.f17943i = i6;
        this.f17944j = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f17942h, this.f17943i, this.f17944j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17941e;
        PreferenceDataSource preferenceDataSource = this.f17942h;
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
        Integer numBoxInt = Boxing.boxInt(this.f17943i);
        DisplayType displayType = DisplayType.COVER;
        this.f17941e = 1;
        if (preferenceDataSource.save(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX, numBoxInt, displayType, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        Integer numBoxInt2 = Boxing.boxInt(this.f17944j);
        DisplayType displayType2 = DisplayType.COVER;
        this.f17941e = 2;
        if (preferenceDataSource.save(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLY, numBoxInt2, displayType2, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
