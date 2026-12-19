package q4;

import com.android.homescreen.settings.SettingsFragment;
import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class v0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20598e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SettingsFragment f20599h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f20600i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f20601j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v0(SettingsFragment settingsFragment, String str, Object obj, Continuation continuation) {
        super(2, continuation);
        this.f20599h = settingsFragment;
        this.f20600i = str;
        this.f20601j = obj;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new v0(this.f20599h, this.f20600i, this.f20601j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((v0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20598e;
        if (i6 == 0) {
            uh.a.l0(obj);
            PreferenceDataSource preferenceDataSource = this.f20599h.I;
            if (preferenceDataSource == null) {
                gi.k.Z("dataSource");
                throw null;
            }
            String str = this.f20600i;
            gi.k.l(str, "key");
            Object obj2 = this.f20601j;
            gi.k.k(obj2, "null cannot be cast to non-null type kotlin.Boolean");
            this.f20598e = 1;
            if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, str, (Boolean) obj2, null, this, 4, null) == coroutine_suspended) {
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
