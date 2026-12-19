package q4;

import androidx.lifecycle.LifecycleOwnerKt;
import androidx.preference.Preference;
import com.android.homescreen.settings.SettingsFragment;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.ModelFeature;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class a1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20499e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SettingsFragment f20500h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a1(SettingsFragment settingsFragment, Continuation continuation) {
        super(2, continuation);
        this.f20500h = settingsFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a1(this.f20500h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        LinkedHashMap linkedHashMap;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20499e;
        int i10 = 1;
        if (i6 == 0) {
            uh.a.l0(obj);
            int i11 = SettingsFragment.T;
            SettingsFragment settingsFragment = this.f20500h;
            settingsFragment.getClass();
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(settingsFragment), null, null, new z0(settingsFragment, null), 3, null);
            String[] strArr = settingsFragment.N;
            int length = strArr.length;
            int i12 = 0;
            while (true) {
                linkedHashMap = settingsFragment.M;
                if (i12 >= length) {
                    break;
                }
                String str = strArr[i12];
                if (!gi.k.d(str, PreferenceDataSource.Constants.KEY_FOLDER_GRID) || !ModelFeature.Companion.isTabletModel()) {
                    linkedHashMap.put(str, settingsFragment.b(str));
                }
                i12++;
            }
            Preference preference = (Preference) linkedHashMap.get(CommonSettingsDataSource.Constants.KEY_SUPPORT_LANDSCAPE_MODE);
            if (preference == null) {
                return mm.n.f17980a;
            }
            StateFlow stateFlow = settingsFragment.s().get(CommonSettingsDataSource.Constants.INSTANCE.getKEY_GLOBAL_SETTING_PORTRAIT_MODE());
            e eVar = new e(i10, preference);
            this.f20499e = 1;
            if (stateFlow.collect(eVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new androidx.fragment.app.y();
    }
}
