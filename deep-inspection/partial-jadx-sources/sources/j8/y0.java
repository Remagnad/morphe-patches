package j8;

import com.honeyspace.sdk.source.CommonSettingsDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class y0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15129e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ z0 f15130h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f15131i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y0(z0 z0Var, String str, Continuation continuation) {
        super(2, continuation);
        this.f15130h = z0Var;
        this.f15131i = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new y0(this.f15130h, this.f15131i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((y0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15129e;
        z0 z0Var = this.f15130h;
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
        CommonSettingsDataSource commonSettingsDataSourceA = z0Var.a();
        this.f15129e = 1;
        if (commonSettingsDataSourceA.save(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE, true, (Continuation<? super mm.n>) this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        CommonSettingsDataSource commonSettingsDataSourceA2 = z0Var.a();
        this.f15129e = 2;
        if (commonSettingsDataSourceA2.save(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE_PACKAGE, this.f15131i, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
