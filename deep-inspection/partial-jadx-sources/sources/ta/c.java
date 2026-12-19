package ta;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends MultiSelectPanel {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f22943n = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f22944e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySharedData f22945h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyScreenManager f22946i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CombinedDexInfo f22947j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final PreferenceDataSource f22948k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f22949l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MutableLiveData f22950m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public c(Context context, CoroutineScope coroutineScope, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager, DisableCandidateAppCache disableCandidateAppCache, CombinedDexInfo combinedDexInfo, PreferenceDataSource preferenceDataSource) {
        super(context, disableCandidateAppCache);
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        gi.k.m(disableCandidateAppCache, "disableCandidateAppCache");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        this.f22944e = coroutineScope;
        this.f22945h = honeySharedData;
        this.f22946i = honeyScreenManager;
        this.f22947j = combinedDexInfo;
        this.f22948k = preferenceDataSource;
        this.f22949l = 8;
        this.f22950m = new MutableLiveData(Boolean.FALSE);
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final void createFolder() {
        if (this.f22947j.isDockedTaskbar().getValue().booleanValue() && getOpenFolderId() != -1 && isDexDockedFolder()) {
            this.f22946i.gotoScreen(HomeScreen.Normal.INSTANCE);
            BuildersKt__Builders_commonKt.launch$default(this.f22944e, null, null, new a(this, null), 3, null);
        } else {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f22946i, AppScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
            BuildersKt__Builders_commonKt.launch$default(this.f22944e, null, null, new b(this, null), 3, null);
        }
    }

    public final HoneyState d() {
        if (getOpenFolderId() == -1 || !(ModelFeature.Companion.isTabletModel() || this.f22948k.getHomeUp().getPopupFolder().getValue().getEnabled())) {
            return getOpenFolderId() != -1 ? AppScreen.OpenFolder.INSTANCE : AppScreen.Normal.INSTANCE;
        }
        return AppScreen.OpenPopupFolder.INSTANCE;
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final LiveData getRemoveButtonEnabled() {
        return this.f22950m;
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final Integer getRemoveShow() {
        return Integer.valueOf(this.f22949l);
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final String getScreenIdForLogging() {
        return gi.k.d(d(), AppScreen.OpenFolder.INSTANCE) ? SALogging.Constants.Screen.APPS_FOLDER_SELECT_MODE : SALogging.Constants.Screen.APPS_SELECT_MODE;
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final boolean isDarkFont() {
        return false;
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final boolean isHomeStyle() {
        return false;
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final void uninstall() {
        new Handler(Looper.getMainLooper()).post(new com.honeyspace.ui.common.widget.a(3, this));
        runPendingUninstall();
    }
}
