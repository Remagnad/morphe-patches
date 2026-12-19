package q4;

import androidx.preference.Preference;
import com.android.homescreen.settings.SettingsFragment;
import java.util.Iterator;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class b1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public SettingsFragment f20504e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f20505h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f20506i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ SettingsFragment f20507j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b1(SettingsFragment settingsFragment, Continuation continuation) {
        super(2, continuation);
        this.f20507j = settingsFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b1(this.f20507j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        SettingsFragment settingsFragment;
        Iterator it;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20506i;
        if (i6 == 0) {
            uh.a.l0(obj);
            settingsFragment = this.f20507j;
            it = settingsFragment.M.entrySet().iterator();
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = this.f20505h;
            settingsFragment = this.f20504e;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            Preference preference = (Preference) ((Map.Entry) it.next()).getValue();
            if (preference != null) {
                this.f20504e = settingsFragment;
                this.f20505h = it;
                this.f20506i = 1;
                if (SettingsFragment.q(settingsFragment, preference) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        }
        return mm.n.f17980a;
    }
}
