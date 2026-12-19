package com.honeyspace.ui.common.quickoption;

import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.content.pm.ShortcutInfo;
import android.graphics.drawable.BitmapDrawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.quickoption.DeepShortcut;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.EditLockPopup;
import gi.k;
import javax.inject.Inject;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.d;

/* JADX INFO: loaded from: classes2.dex */
public final class DeepShortcutView extends FrameLayout implements LogTag {

    @Inject
    public CommonSettingsDataSource commonDataSource;

    @Inject
    public DeepShortcut deepShortcut;
    private final d launcherApps$delegate;

    @Inject
    public SALogging saLogging;

    @Inject
    public ShortcutDataSource shortcutDataSource;
    private final String tag;

    public /* synthetic */ DeepShortcutView(Context context, AttributeSet attributeSet, int i6, f fVar) {
        this(context, (i6 & 2) != 0 ? null : attributeSet);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applyShortcutInfo$lambda$0(DeepShortcutView deepShortcutView, HoneySharedData honeySharedData, HoneyPot honeyPot, boolean z2, ShortcutInfo shortcutInfo, View view) {
        k.m(deepShortcutView, "this$0");
        k.m(honeySharedData, "$honeySharedData");
        k.m(honeyPot, "$honeyPot");
        k.m(shortcutInfo, "$shortcutInfo");
        if (deepShortcutView.needToGoToHomeScreen(honeySharedData, honeyPot, z2)) {
            honeyPot.getHoneyScreenManager().gotoScreen(HomeScreen.Normal.INSTANCE);
        }
        deepShortcutView.getDeepShortcut().startClick();
        deepShortcutView.startShortcut(shortcutInfo);
        SALogging saLogging = deepShortcutView.getSaLogging();
        Context context = deepShortcutView.getContext();
        k.l(context, "context");
        SALogging.insertEventLog$default(saLogging, context, QuickOptionLoggerHelper.INSTANCE.getScreenIdForQuickOptions(honeyPot), SALogging.Constants.Event.CLICK_APP_OPTION_APP, 0L, null, null, 56, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean applyShortcutInfo$lambda$1(DeepShortcutView deepShortcutView, HoneyPot honeyPot, ShortcutInfo shortcutInfo, View view) {
        k.m(deepShortcutView, "this$0");
        k.m(honeyPot, "$honeyPot");
        k.m(shortcutInfo, "$shortcutInfo");
        if (!deepShortcutView.getCommonDataSource().get(CommonSettingsDataSource.Constants.KEY_LOCK_SCREEN_LAYOUT)) {
            SALogging saLogging = deepShortcutView.getSaLogging();
            Context context = deepShortcutView.getContext();
            k.l(context, "context");
            SALogging.insertEventLog$default(saLogging, context, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ADD_PINNED_SHORTCUT_FROM_APP_OPTIONS, 0L, null, null, 56, null);
            deepShortcutView.getDeepShortcut().startDrag(deepShortcutView, shortcutInfo);
            return true;
        }
        EditLockPopup editLockPopup = EditLockPopup.INSTANCE;
        Context context2 = deepShortcutView.getContext();
        k.l(context2, "context");
        View rootView = honeyPot.getView().getRootView();
        k.l(rootView, "honeyPot.getView().rootView");
        EditLockPopup.createAndShow$default(editLockPopup, context2, rootView, false, null, 12, null);
        deepShortcutView.getDeepShortcut().startClick();
        return true;
    }

    private final LauncherApps getLauncherApps() {
        return (LauncherApps) this.launcherApps$delegate.getValue();
    }

    private final Intent getShortcutIntent(ShortcutInfo shortcutInfo) {
        return ShortcutKey.Companion.getIntent(shortcutInfo);
    }

    private final boolean needToGoToHomeScreen(HoneySharedData honeySharedData, HoneyPot honeyPot, boolean z2) {
        MutableStateFlow state = HoneySharedDataKt.getState(honeySharedData, "IsNewDex");
        return (state != null && ((Boolean) state.getValue()).booleanValue()) && (honeyPot.getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.APPS || z2);
    }

    private final void startShortcut(ShortcutInfo shortcutInfo) {
        try {
            getLauncherApps().startShortcut(shortcutInfo.getPackage(), shortcutInfo.getId(), getShortcutIntent(shortcutInfo).getSourceBounds(), null, shortcutInfo.getUserHandle());
        } catch (ActivityNotFoundException e3) {
            LogTagBuildersKt.errorInfo(this, "Failed to query for shortcuts - ActivityNotFoundException : " + e3.getMessage());
        } catch (SecurityException e10) {
            LogTagBuildersKt.errorInfo(this, "Failed to query for shortcuts - SecurityException : " + e10.getMessage());
        }
    }

    public final void applyShortcutInfo(ShortcutInfo shortcutInfo, boolean z2, HoneyPot honeyPot, HoneySharedData honeySharedData) {
        k.m(shortcutInfo, "shortcutInfo");
        k.m(honeyPot, "honeyPot");
        k.m(honeySharedData, "honeySharedData");
        ((TextView) findViewById(R.id.label)).setText(shortcutInfo.getShortLabel());
        findViewById(R.id.icon).setBackground(new BitmapDrawable(getContext().getResources(), getShortcutDataSource().getShortcutIcon(shortcutInfo)));
        setOnClickListener(new a(this, honeySharedData, honeyPot, z2, shortcutInfo, 0));
        if (z2) {
            return;
        }
        setOnLongClickListener(new b(this, honeyPot, shortcutInfo, 0));
    }

    public final CommonSettingsDataSource getCommonDataSource() {
        CommonSettingsDataSource commonSettingsDataSource = this.commonDataSource;
        if (commonSettingsDataSource != null) {
            return commonSettingsDataSource;
        }
        k.Z("commonDataSource");
        throw null;
    }

    public final DeepShortcut getDeepShortcut() {
        DeepShortcut deepShortcut = this.deepShortcut;
        if (deepShortcut != null) {
            return deepShortcut;
        }
        k.Z("deepShortcut");
        throw null;
    }

    public final SALogging getSaLogging() {
        SALogging sALogging = this.saLogging;
        if (sALogging != null) {
            return sALogging;
        }
        k.Z("saLogging");
        throw null;
    }

    public final ShortcutDataSource getShortcutDataSource() {
        ShortcutDataSource shortcutDataSource = this.shortcutDataSource;
        if (shortcutDataSource != null) {
            return shortcutDataSource;
        }
        k.Z("shortcutDataSource");
        throw null;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void setCommonDataSource(CommonSettingsDataSource commonSettingsDataSource) {
        k.m(commonSettingsDataSource, "<set-?>");
        this.commonDataSource = commonSettingsDataSource;
    }

    public final void setDeepShortcut(DeepShortcut deepShortcut) {
        k.m(deepShortcut, "<set-?>");
        this.deepShortcut = deepShortcut;
    }

    public final void setSaLogging(SALogging sALogging) {
        k.m(sALogging, "<set-?>");
        this.saLogging = sALogging;
    }

    public final void setShortcutDataSource(ShortcutDataSource shortcutDataSource) {
        k.m(shortcutDataSource, "<set-?>");
        this.shortcutDataSource = shortcutDataSource;
    }

    public final void updateView(int i6, float f10) {
        ViewGroup.LayoutParams layoutParams = findViewById(R.id.icon).getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        marginLayoutParams.width = i6;
        marginLayoutParams.height = i6;
        ((TextView) findViewById(R.id.label)).setTextSize(0, f10);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DeepShortcutView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.tag = "DeepShortcutView";
        this.launcherApps$delegate = k.G(new DeepShortcutView$launcherApps$2(context));
    }
}
