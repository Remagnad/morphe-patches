package q4;

import com.android.homescreen.settings.SettingsFragment;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class t0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20588e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SettingsFragment f20589h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f20590i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f20591j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t0(SettingsFragment settingsFragment, String str, Object obj, Continuation continuation) {
        super(2, continuation);
        this.f20589h = settingsFragment;
        this.f20590i = str;
        this.f20591j = obj;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t0(this.f20589h, this.f20590i, this.f20591j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        String str;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20588e;
        if (i6 == 0) {
            uh.a.l0(obj);
            SettingsFragment settingsFragment = this.f20589h;
            PreferenceDataSource preferenceDataSource = settingsFragment.I;
            if (preferenceDataSource == null) {
                gi.k.Z("dataSource");
                throw null;
            }
            String str2 = this.f20590i;
            gi.k.l(str2, "key");
            boolean zV = settingsFragment.v();
            Object obj2 = this.f20591j;
            if (zV) {
                gi.k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                List listD0 = dn.n.D0((String) obj2, new String[]{"X"});
                str = Integer.parseInt((String) listD0.get(1)) + "X" + Integer.parseInt((String) listD0.get(0));
            } else {
                gi.k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                str = (String) obj2;
            }
            CoverSyncHelper coverSyncHelper = settingsFragment.J;
            if (coverSyncHelper == null) {
                gi.k.Z("coverSyncHelper");
                throw null;
            }
            DisplayType currentDisplay$default = CoverSyncHelper.getCurrentDisplay$default(coverSyncHelper, false, 1, null);
            this.f20588e = 1;
            if (preferenceDataSource.save(str2, str, currentDisplay$default, this) == coroutine_suspended) {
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
