package com.honeyspace.sdk.source.entity;

import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.PersistableBundle;
import android.os.Process;
import android.os.UserHandle;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.BadgeType;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import i4.e;
import java.net.URISyntaxException;
import java.util.Iterator;
import kotlin.jvm.internal.f;
import x0.h;

/* JADX INFO: loaded from: classes.dex */
public final class ShortcutItem implements IconItem, A11yMovableItem {
    public static final Companion Companion = new Companion(null);
    private static final String EXTRA_SHORTCUT_CLASS_NAME = "ActivityName";
    private static final String EXTRA_SHORTCUT_ID = "shortcut_id";
    private static final String EXTRA_SHORTCUT_PACKAGE_NAME = "PackageName";
    private static final String EXTRA_SHORTCUT_REQUEST = "add_shortcut_for_not_launchable";
    private static final String EXTRA_SHORTCUT_REQUEST_FROM_SECURE_FOLDER = "SecureFolder";
    private static final String EXTRA_SHORTCUT_USER_ID = "UserId";
    private final String _intent;
    private MutableLiveData<Integer> badgeCount;
    private MutableLiveData<BadgeType> badgeType;
    private final PersistableBundle bundle;
    private MutableLiveData<CharSequence> contrastWord;
    private MutableLiveData<Boolean> drag;
    private ComponentName extraShortcutComponentName;
    private String extraShortcutRequest;
    private UserHandle extraShortcutUser;
    private MutableLiveData<Drawable> icon;
    private Bitmap iconBySoftwareConfig;
    private MutableLiveData<IconState> iconState;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6271id;
    public Intent intent;
    private boolean isValid;
    private MutableLiveData<CharSequence> label;
    private MutableLiveData<MultiSelectMode> multiSelectMode;
    private MutableLiveData<Boolean> showMinusButton;
    private MutableLiveData<IconStyle> style;
    private MutableLiveData<h> supplier;
    private final UserHandle user;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public ShortcutItem(int i6, MutableLiveData<Drawable> mutableLiveData, MutableLiveData<CharSequence> mutableLiveData2, MutableLiveData<CharSequence> mutableLiveData3, MutableLiveData<Integer> mutableLiveData4, MutableLiveData<BadgeType> mutableLiveData5, MutableLiveData<IconStyle> mutableLiveData6, MutableLiveData<h> mutableLiveData7, MutableLiveData<IconState> mutableLiveData8, MutableLiveData<Boolean> mutableLiveData9, MutableLiveData<MultiSelectMode> mutableLiveData10, MutableLiveData<Boolean> mutableLiveData11, Bitmap bitmap, String str, UserHandle userHandle, PersistableBundle persistableBundle) {
        k.m(mutableLiveData, ParserConstants.ATTR_ICON);
        k.m(mutableLiveData2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(mutableLiveData3, "contrastWord");
        k.m(mutableLiveData4, "badgeCount");
        k.m(mutableLiveData5, "badgeType");
        k.m(mutableLiveData6, "style");
        k.m(mutableLiveData7, "supplier");
        k.m(mutableLiveData8, "iconState");
        k.m(mutableLiveData9, "drag");
        k.m(mutableLiveData10, "multiSelectMode");
        k.m(mutableLiveData11, "showMinusButton");
        k.m(str, "_intent");
        k.m(userHandle, "user");
        this.f6271id = i6;
        this.icon = mutableLiveData;
        this.label = mutableLiveData2;
        this.contrastWord = mutableLiveData3;
        this.badgeCount = mutableLiveData4;
        this.badgeType = mutableLiveData5;
        this.style = mutableLiveData6;
        this.supplier = mutableLiveData7;
        this.iconState = mutableLiveData8;
        this.drag = mutableLiveData9;
        this.multiSelectMode = mutableLiveData10;
        this.showMinusButton = mutableLiveData11;
        this.iconBySoftwareConfig = bitmap;
        this._intent = str;
        this.user = userHandle;
        this.bundle = persistableBundle;
        UserHandle userHandleMyUserHandle = Process.myUserHandle();
        k.l(userHandleMyUserHandle, "myUserHandle()");
        this.extraShortcutUser = userHandleMyUserHandle;
        try {
            Intent uri = Intent.parseUri(str, 0);
            k.l(uri, "parseUri(_intent, 0)");
            setIntent(uri);
            this.isValid = true;
        } catch (URISyntaxException unused) {
        }
        PersistableBundle persistableBundle2 = this.bundle;
        if (persistableBundle2 != null) {
            this.extraShortcutRequest = persistableBundle2.getString(EXTRA_SHORTCUT_REQUEST, "");
            this.extraShortcutComponentName = new ComponentName(persistableBundle2.getString("PackageName", ""), persistableBundle2.getString(EXTRA_SHORTCUT_CLASS_NAME, ""));
            UserHandleWrapper userHandleWrapper = UserHandleWrapper.INSTANCE;
            this.extraShortcutUser = userHandleWrapper.getUserHandle(persistableBundle2.getInt(EXTRA_SHORTCUT_USER_ID, userHandleWrapper.getMyUserId()));
        }
    }

    public final int component1() {
        return getId();
    }

    public final MutableLiveData<Boolean> component10() {
        return getDrag();
    }

    public final MutableLiveData<MultiSelectMode> component11() {
        return getMultiSelectMode();
    }

    public final MutableLiveData<Boolean> component12() {
        return getShowMinusButton();
    }

    public final Bitmap component13() {
        return getIconBySoftwareConfig();
    }

    public final String component14() {
        return this._intent;
    }

    public final UserHandle component15() {
        return this.user;
    }

    public final PersistableBundle component16() {
        return this.bundle;
    }

    public final MutableLiveData<Drawable> component2() {
        return getIcon();
    }

    public final MutableLiveData<CharSequence> component3() {
        return getLabel();
    }

    public final MutableLiveData<CharSequence> component4() {
        return getContrastWord();
    }

    public final MutableLiveData<Integer> component5() {
        return getBadgeCount();
    }

    public final MutableLiveData<BadgeType> component6() {
        return getBadgeType();
    }

    public final MutableLiveData<IconStyle> component7() {
        return getStyle();
    }

    public final MutableLiveData<h> component8() {
        return getSupplier();
    }

    public final MutableLiveData<IconState> component9() {
        return getIconState();
    }

    public final ShortcutItem copy(int i6, MutableLiveData<Drawable> mutableLiveData, MutableLiveData<CharSequence> mutableLiveData2, MutableLiveData<CharSequence> mutableLiveData3, MutableLiveData<Integer> mutableLiveData4, MutableLiveData<BadgeType> mutableLiveData5, MutableLiveData<IconStyle> mutableLiveData6, MutableLiveData<h> mutableLiveData7, MutableLiveData<IconState> mutableLiveData8, MutableLiveData<Boolean> mutableLiveData9, MutableLiveData<MultiSelectMode> mutableLiveData10, MutableLiveData<Boolean> mutableLiveData11, Bitmap bitmap, String str, UserHandle userHandle, PersistableBundle persistableBundle) {
        k.m(mutableLiveData, ParserConstants.ATTR_ICON);
        k.m(mutableLiveData2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(mutableLiveData3, "contrastWord");
        k.m(mutableLiveData4, "badgeCount");
        k.m(mutableLiveData5, "badgeType");
        k.m(mutableLiveData6, "style");
        k.m(mutableLiveData7, "supplier");
        k.m(mutableLiveData8, "iconState");
        k.m(mutableLiveData9, "drag");
        k.m(mutableLiveData10, "multiSelectMode");
        k.m(mutableLiveData11, "showMinusButton");
        k.m(str, "_intent");
        k.m(userHandle, "user");
        return new ShortcutItem(i6, mutableLiveData, mutableLiveData2, mutableLiveData3, mutableLiveData4, mutableLiveData5, mutableLiveData6, mutableLiveData7, mutableLiveData8, mutableLiveData9, mutableLiveData10, mutableLiveData11, bitmap, str, userHandle, persistableBundle);
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public IconItem copyDeep() {
        return IconItem.DefaultImpls.copyDeep(this);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ShortcutItem)) {
            return false;
        }
        ShortcutItem shortcutItem = (ShortcutItem) obj;
        return getId() == shortcutItem.getId() && k.d(getIcon(), shortcutItem.getIcon()) && k.d(getLabel(), shortcutItem.getLabel()) && k.d(getContrastWord(), shortcutItem.getContrastWord()) && k.d(getBadgeCount(), shortcutItem.getBadgeCount()) && k.d(getBadgeType(), shortcutItem.getBadgeType()) && k.d(getStyle(), shortcutItem.getStyle()) && k.d(getSupplier(), shortcutItem.getSupplier()) && k.d(getIconState(), shortcutItem.getIconState()) && k.d(getDrag(), shortcutItem.getDrag()) && k.d(getMultiSelectMode(), shortcutItem.getMultiSelectMode()) && k.d(getShowMinusButton(), shortcutItem.getShowMinusButton()) && k.d(getIconBySoftwareConfig(), shortcutItem.getIconBySoftwareConfig()) && k.d(this._intent, shortcutItem._intent) && k.d(this.user, shortcutItem.user) && k.d(this.bundle, shortcutItem.bundle);
    }

    public final boolean equalsTo(String str, UserHandle userHandle) {
        String packageName;
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.m(userHandle, "userHandle");
        ComponentName component = getIntent().getComponent();
        if (component == null || (packageName = component.getPackageName()) == null) {
            packageName = getIntent().getPackage();
        }
        return k.d(packageName, str) && k.d(this.user, userHandle);
    }

    @Override // com.honeyspace.sdk.source.entity.A11yMovableItem
    public String getA11yLabel() {
        return String.valueOf(getLabel().getValue());
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<Integer> getBadgeCount() {
        return this.badgeCount;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<BadgeType> getBadgeType() {
        return this.badgeType;
    }

    public final PersistableBundle getBundle() {
        return this.bundle;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<CharSequence> getContrastWord() {
        return this.contrastWord;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<Boolean> getDrag() {
        return this.drag;
    }

    public final ComponentName getExtraComponentName() {
        String str = this.extraShortcutRequest;
        return (str == null || !k.d(str, EXTRA_SHORTCUT_REQUEST_FROM_SECURE_FOLDER)) ? getIntent().getComponent() : this.extraShortcutComponentName;
    }

    public final UserHandle getExtraUser() {
        String str = this.extraShortcutRequest;
        return (str == null || !k.d(str, EXTRA_SHORTCUT_REQUEST_FROM_SECURE_FOLDER)) ? this.user : this.extraShortcutUser;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<Drawable> getIcon() {
        return this.icon;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public Bitmap getIconBySoftwareConfig() {
        return this.iconBySoftwareConfig;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<IconState> getIconState() {
        return this.iconState;
    }

    @Override // com.honeyspace.sdk.source.entity.BaseItem
    public int getId() {
        return this.f6271id;
    }

    public final Intent getIntent() {
        Intent intent = this.intent;
        if (intent != null) {
            return intent;
        }
        k.Z("intent");
        throw null;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<CharSequence> getLabel() {
        return this.label;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<MultiSelectMode> getMultiSelectMode() {
        return this.multiSelectMode;
    }

    public final String getShortcutId() {
        String stringExtra;
        return (this.intent == null || (stringExtra = getIntent().getStringExtra("shortcut_id")) == null) ? "" : stringExtra;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<Boolean> getShowMinusButton() {
        return this.showMinusButton;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<IconStyle> getStyle() {
        return this.style;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<h> getSupplier() {
        return this.supplier;
    }

    public final UserHandle getUser() {
        return this.user;
    }

    public final String get_intent() {
        return this._intent;
    }

    public int hashCode() {
        int iHashCode = (this.user.hashCode() + e.f(this._intent, (((getShowMinusButton().hashCode() + ((getMultiSelectMode().hashCode() + ((getDrag().hashCode() + ((getIconState().hashCode() + ((getSupplier().hashCode() + ((getStyle().hashCode() + ((getBadgeType().hashCode() + ((getBadgeCount().hashCode() + ((getContrastWord().hashCode() + ((getLabel().hashCode() + ((getIcon().hashCode() + (Integer.hashCode(getId()) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31) + (getIconBySoftwareConfig() == null ? 0 : getIconBySoftwareConfig().hashCode())) * 31, 31)) * 31;
        PersistableBundle persistableBundle = this.bundle;
        return iHashCode + (persistableBundle != null ? persistableBundle.hashCode() : 0);
    }

    public final boolean isAllowedNotiBadge() {
        return k.d(this.extraShortcutRequest, EXTRA_SHORTCUT_REQUEST_FROM_SECURE_FOLDER);
    }

    public final boolean isDeepShortcut() {
        return getIntent().hasCategory(ShortcutKey.INTENT_CATEGORY);
    }

    public final boolean isValid() {
        return this.isValid;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setBadgeCount(MutableLiveData<Integer> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.badgeCount = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setBadgeType(MutableLiveData<BadgeType> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.badgeType = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setContrastWord(MutableLiveData<CharSequence> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.contrastWord = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setDrag(MutableLiveData<Boolean> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.drag = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setIcon(MutableLiveData<Drawable> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.icon = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setIconBySoftwareConfig(Bitmap bitmap) {
        this.iconBySoftwareConfig = bitmap;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setIconState(MutableLiveData<IconState> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.iconState = mutableLiveData;
    }

    public final void setIntent(Intent intent) {
        k.m(intent, "<set-?>");
        this.intent = intent;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setLabel(MutableLiveData<CharSequence> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.label = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setMultiSelectMode(MutableLiveData<MultiSelectMode> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.multiSelectMode = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setShowMinusButton(MutableLiveData<Boolean> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.showMinusButton = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setStyle(MutableLiveData<IconStyle> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.style = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setSupplier(MutableLiveData<h> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.supplier = mutableLiveData;
    }

    public String toString() {
        String uri = getIntent().toUri(0);
        k.l(uri, "intent.toUri(0)");
        return uri;
    }

    public final void updateIconState(ShortcutDataSource shortcutDataSource, HoneySystemSource honeySystemSource, AppTimerDataSource appTimerDataSource) {
        ShortcutKey shortcutKey;
        ShortcutInfo shortcutInfo;
        IconState iconState;
        String packageName;
        Object next;
        k.m(shortcutDataSource, "shortcutDataSource");
        k.m(honeySystemSource, "systemSource");
        k.m(appTimerDataSource, "appTimerDataSource");
        if (getIconState().getValue() == IconState.SMARTSWITCH_RESTORED || (shortcutKey = ShortcutKey.Companion.getShortcutKey(getIntent(), this.user)) == null || (shortcutInfo = shortcutDataSource.getShortcutInfo(shortcutKey)) == null) {
            return;
        }
        MutableLiveData<IconState> iconState2 = getIconState();
        if (shortcutInfo.isEnabled()) {
            ComponentName component = getIntent().getComponent();
            if (component == null || (packageName = component.getPackageName()) == null) {
                packageName = getIntent().getPackage();
            }
            if (packageName == null) {
                packageName = "";
            }
            Iterator<T> it = honeySystemSource.getPackageSource().getActivityList().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!((ComponentKey) next).equalsTo(packageName, this.user));
            ComponentKey componentKey = (ComponentKey) next;
            if (componentKey == null || (iconState = appTimerDataSource.getIconState(componentKey)) == null) {
                iconState = IconState.NONE;
            }
        } else {
            iconState = IconState.DISABLED;
        }
        iconState2.setValue(iconState);
    }

    public /* synthetic */ ShortcutItem(int i6, MutableLiveData mutableLiveData, MutableLiveData mutableLiveData2, MutableLiveData mutableLiveData3, MutableLiveData mutableLiveData4, MutableLiveData mutableLiveData5, MutableLiveData mutableLiveData6, MutableLiveData mutableLiveData7, MutableLiveData mutableLiveData8, MutableLiveData mutableLiveData9, MutableLiveData mutableLiveData10, MutableLiveData mutableLiveData11, Bitmap bitmap, String str, UserHandle userHandle, PersistableBundle persistableBundle, int i10, f fVar) {
        this(i6, mutableLiveData, mutableLiveData2, (i10 & 8) != 0 ? new MutableLiveData("") : mutableLiveData3, (i10 & 16) != 0 ? new MutableLiveData(0) : mutableLiveData4, (i10 & 32) != 0 ? new MutableLiveData(BadgeType.NUMBER) : mutableLiveData5, (i10 & 64) != 0 ? new MutableLiveData(new IconStyle(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null)) : mutableLiveData6, (i10 & 128) != 0 ? new MutableLiveData(null) : mutableLiveData7, (i10 & 256) != 0 ? new MutableLiveData(IconState.NONE) : mutableLiveData8, (i10 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? new MutableLiveData(Boolean.FALSE) : mutableLiveData9, (i10 & 1024) != 0 ? new MutableLiveData(new MultiSelectMode(false, false)) : mutableLiveData10, (i10 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? new MutableLiveData(Boolean.FALSE) : mutableLiveData11, (i10 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? null : bitmap, str, userHandle, (i10 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? null : persistableBundle);
    }
}
