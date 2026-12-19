package ac;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.sec.android.app.launcher.R;
import java.util.Arrays;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends MultiSelectPanel {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final /* synthetic */ int f368r = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f369e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f370h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySharedData f371i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyScreenManager f372j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final WhiteBgColorUpdater f373k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CombinedDexInfo f374l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final PreferenceDataSource f375m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f376n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final MutableLiveData f377o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableLiveData f378p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public HoneyState f379q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public i(Context context, CoroutineScope coroutineScope, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo, WhiteBgColorUpdater whiteBgColorUpdater, CombinedDexInfo combinedDexInfo, PreferenceDataSource preferenceDataSource) {
        super(context, disableCandidateAppCache);
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        gi.k.m(disableCandidateAppCache, "disableCandidateAppCache");
        gi.k.m(honeySpaceInfo, "honeySpaceInfo");
        gi.k.m(whiteBgColorUpdater, "whiteBgColorUpdater");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        this.f369e = context;
        this.f370h = coroutineScope;
        this.f371i = honeySharedData;
        this.f372j = honeyScreenManager;
        this.f373k = whiteBgColorUpdater;
        this.f374l = combinedDexInfo;
        this.f375m = preferenceDataSource;
        this.f376n = honeySpaceInfo.isHomeOnlySpace() ? 8 : 0;
        MutableLiveData mutableLiveData = new MutableLiveData(Boolean.FALSE);
        this.f377o = mutableLiveData;
        this.f378p = mutableLiveData;
        this.f379q = HomeScreen.Normal.INSTANCE;
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final void createFolder() {
        if (!this.f374l.isDockedTaskbar().getValue().booleanValue() || getOpenFolderId() == -1) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f372j, HomeScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        } else {
            this.f372j.gotoScreen(HomeScreen.Normal.INSTANCE);
        }
        BuildersKt__Builders_commonKt.launch$default(this.f370h, null, null, new g(this, null), 3, null);
    }

    public final HoneyState d() {
        if (getOpenFolderId() == -1 || !(ModelFeature.Companion.isTabletModel() || this.f375m.getHomeUp().getPopupFolder().getValue().getEnabled())) {
            return getOpenFolderId() != -1 ? HomeScreen.OpenFolder.INSTANCE : HomeScreen.Normal.INSTANCE;
        }
        return HomeScreen.OpenPopupFolder.INSTANCE;
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final LiveData getRemoveButtonEnabled() {
        return this.f378p;
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final Integer getRemoveShow() {
        return Integer.valueOf(this.f376n);
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final String getScreenIdForLogging() {
        return gi.k.d(d(), HomeScreen.OpenFolder.INSTANCE) ? SALogging.Constants.Screen.HOME_FOLDER_SELECT_MODE : SALogging.Constants.Screen.HOME_SELECT_MODE;
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final boolean isDarkFont() {
        return isHomeStyle() && this.f373k.getDarkStatusBar().getValue().intValue() == 1;
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final boolean isHomeStyle() {
        return gi.k.d(this.f379q, HomeScreen.Normal.INSTANCE) || gi.k.d(this.f379q, HomeScreen.Select.INSTANCE) || gi.k.d(this.f379q, HomeScreen.OpenPopupFolder.INSTANCE) || gi.k.d(this.f379q, HomeScreen.PopupFolderSelect.INSTANCE);
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final void onRemoveButtonClick() {
        String str;
        SALogging.insertEventLog$default(getSaLogging(), this.f369e, getScreenIdForLogging(), SALogging.Constants.Event.MULTISELECT_REMOVE, getSelectedItems().size(), null, null, 48, null);
        if (getSelectedItems().isEmpty()) {
            return;
        }
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f372j, d(), 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        BuildersKt__Builders_commonKt.launch$default(this.f370h, null, null, new h(this, null), 3, null);
        if (getSelectedItems().size() == 1) {
            return;
        }
        int size = getSelectedItems().size();
        Context context = this.f369e;
        if (size == 2) {
            String string = context.getString(R.string.multi_select_remove_shortcut_notice_two_items);
            gi.k.l(string, "context.getString(R.stri…hortcut_notice_two_items)");
            BaseItem baseItem = getSelectedItems().get(0);
            gi.k.k(baseItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
            BaseItem baseItem2 = getSelectedItems().get(1);
            gi.k.k(baseItem2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
            str = String.format(string, Arrays.copyOf(new Object[]{((IconItem) baseItem).getLabel().getValue(), ((IconItem) baseItem2).getLabel().getValue()}, 2));
            gi.k.l(str, "format(format, *args)");
        } else {
            String string2 = context.getString(R.string.multi_select_remove_shortcut_notice);
            gi.k.l(string2, "context.getString(R.stri…t_remove_shortcut_notice)");
            BaseItem baseItem3 = getSelectedItems().get(0);
            gi.k.k(baseItem3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
            str = String.format(string2, Arrays.copyOf(new Object[]{((IconItem) baseItem3).getLabel().getValue(), Integer.valueOf(getSelectedItems().size() - 1)}, 2));
            gi.k.l(str, "format(format, *args)");
        }
        showToast(str);
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final void uninstall() {
        new Handler(Looper.getMainLooper()).post(new com.honeyspace.ui.common.widget.a(6, this));
        runPendingUninstall();
    }

    @Override // com.honeyspace.ui.common.MultiSelectPanel
    public final void updateRemoveButtonStatus() {
        if (getRemoveShow().intValue() == 8) {
            return;
        }
        this.f377o.setValue(Boolean.valueOf(!getSelectedItems().isEmpty()));
    }
}
