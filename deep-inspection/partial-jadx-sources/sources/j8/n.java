package j8;

import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15043e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ t f15044h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ h0 f15045i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.x f15046j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(t tVar, h0 h0Var, kotlin.jvm.internal.x xVar, Continuation continuation) {
        super(2, continuation);
        this.f15044h = tVar;
        this.f15045i = h0Var;
        this.f15046j = xVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f15044h, this.f15045i, this.f15046j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15043e;
        if (i6 == 0) {
            uh.a.l0(obj);
            t tVar = this.f15044h;
            PreferenceDataSource preferenceDataSource = (PreferenceDataSource) tVar.f15094m.get(this.f15045i.ordinal());
            String str = tVar.f15089h == DisplayType.MAIN ? PreferenceDataSource.Constants.KEY_DEFAULT_HOME_PAGE : PreferenceDataSource.Constants.KEY_DEFAULT_COVER_HOME_PAGE;
            Integer numBoxInt = Boxing.boxInt(this.f15046j.f16617e);
            this.f15043e = 1;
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
