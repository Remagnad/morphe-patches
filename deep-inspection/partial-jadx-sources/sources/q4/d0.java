package q4;

import com.android.homescreen.settings.MinusOnePageSettingActivity;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20515e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOnePageSettingActivity f20516h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f20517i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(MinusOnePageSettingActivity minusOnePageSettingActivity, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f20516h = minusOnePageSettingActivity;
        this.f20517i = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d0(this.f20516h, this.f20517i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20515e;
        boolean z2 = this.f20517i;
        MinusOnePageSettingActivity minusOnePageSettingActivity = this.f20516h;
        if (i6 == 0) {
            uh.a.l0(obj);
            CommonSettingsDataSource commonSettingsDataSourceI = minusOnePageSettingActivity.i();
            this.f20515e = 1;
            if (commonSettingsDataSourceI.save(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE, z2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        minusOnePageSettingActivity.f4803q = z2;
        return mm.n.f17980a;
    }
}
