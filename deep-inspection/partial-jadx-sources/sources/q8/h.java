package q8;

import android.content.SharedPreferences;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h implements SharedPreferences.OnSharedPreferenceChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f20823a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ProducerScope f20824b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f20825c;

    public /* synthetic */ h(Object obj, ProducerScope producerScope, int i6) {
        this.f20823a = i6;
        this.f20825c = obj;
        this.f20824b = producerScope;
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public final void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        int i6 = this.f20823a;
        ProducerScope producerScope = this.f20824b;
        Object obj = this.f20825c;
        switch (i6) {
            case 0:
                k kVar = (k) obj;
                if (gi.k.d(str, HoneySpaceConstants.CURRENT_SPACE_NAME_PREFERENCE_KEY)) {
                    producerScope.mo204trySendJP2dKIU(kVar.a());
                }
                break;
            case 1:
                SharedPreferences sharedPreferences2 = (SharedPreferences) obj;
                if (gi.k.d(str, PreferenceDataSource.Constants.KEY_SUGGESTED_APPS)) {
                    producerScope.mo204trySendJP2dKIU(Boolean.valueOf(sharedPreferences2.getBoolean(str, true)));
                }
                break;
            default:
                TaskbarViewModel taskbarViewModel = (TaskbarViewModel) obj;
                if (gi.k.d(str, "taskbar_stash")) {
                    boolean z2 = taskbarViewModel.e().getBoolean(str, false);
                    producerScope.mo204trySendJP2dKIU(Boolean.valueOf(z2));
                    taskbarViewModel.f7250h0 = z2;
                }
                break;
        }
    }

    public /* synthetic */ h(ProducerScope producerScope, k kVar) {
        this.f20823a = 0;
        this.f20824b = producerScope;
        this.f20825c = kVar;
    }
}
