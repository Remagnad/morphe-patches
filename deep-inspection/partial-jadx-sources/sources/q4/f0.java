package q4;

import com.android.homescreen.settings.MinusOnePageSettingActivity;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20533e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOnePageSettingActivity f20534h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f20535i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(MinusOnePageSettingActivity minusOnePageSettingActivity, int i6, Continuation continuation) {
        super(2, continuation);
        this.f20534h = minusOnePageSettingActivity;
        this.f20535i = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f0(this.f20534h, this.f20535i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20533e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MinusOnePageSettingActivity minusOnePageSettingActivity = this.f20534h;
            CommonSettingsDataSource commonSettingsDataSourceI = minusOnePageSettingActivity.i();
            Object obj2 = minusOnePageSettingActivity.f4805s.get(this.f20535i);
            gi.k.l(obj2, "appDataList[i]");
            String packageName = ((c0) obj2).f20511a.getPackageName();
            gi.k.l(packageName, "componentName.packageName");
            this.f20533e = 1;
            if (commonSettingsDataSourceI.save(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE_PACKAGE, packageName, this) == coroutine_suspended) {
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
