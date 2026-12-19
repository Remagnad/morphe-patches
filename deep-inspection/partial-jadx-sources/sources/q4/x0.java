package q4;

import com.android.homescreen.settings.SettingsFragment;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class x0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20608e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SettingsFragment f20609h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f20610i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f20611j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(SettingsFragment settingsFragment, String str, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f20609h = settingsFragment;
        this.f20610i = str;
        this.f20611j = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x0(this.f20609h, this.f20610i, this.f20611j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((x0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20608e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CommonSettingsDataSource commonSettingsDataSourceR = this.f20609h.r();
            String str = this.f20610i;
            gi.k.l(str, "key");
            this.f20608e = 1;
            if (commonSettingsDataSourceR.save(str, this.f20611j, this) == coroutine_suspended) {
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
