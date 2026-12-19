package com.honeyspace.sdk.source.entity;

import android.content.ComponentName;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.UserHandle;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.BadgeType;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.data.SharedDataConstants;
import dn.n;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.f;
import mm.d;
import uh.a;
import x0.h;

/* JADX INFO: loaded from: classes.dex */
public final class PairAppsItem implements IconItem, A11yMovableItem {
    public static final String ACTION_ADD_PAIRAPP_SHORTCUT_LAUNCHER = "com.samsung.android.multiwindow.ADD_PAIR_APP_SHORTCUT_LAUNCHER";
    public static final int ADD_PAIR_APPS_SHORTCUT_HOME = 1;
    public static final int ADD_PAIR_APPS_SHORTCUT_TASKBAR = 0;
    public static final String CHILD_COUNT = "child_count";
    private static final String COMPONENT_DIVIDER = ":";
    public static final Companion Companion = new Companion(null);
    public static final String DELIMITER_USER_ID = ":";
    private static final String DIVIDER = ";";
    public static final String EXTRA_PAIRAPP_ADD_APP_PAIR_TO = "add_app_pair_to";
    private static final String EXTRA_PAIRAPP_CELL_DIVIDER_RATIO = "cell_divider_ratio";
    private static final String EXTRA_PAIRAPP_COMPONENT_NAME_FIRST = "component_first";
    private static final String EXTRA_PAIRAPP_COMPONENT_NAME_SECOND = "component_second";
    private static final String EXTRA_PAIRAPP_COMPONENT_NAME_THIRD = "component_third";
    private static final String EXTRA_PAIRAPP_DIVIDER_RATIO = "divider_ratio";
    private static final String EXTRA_PAIRAPP_ORIENTATION = "pair_orientation";
    private static final String EXTRA_PAIRAPP_USERID_FIRST = "userId_first";
    private static final String EXTRA_PAIRAPP_USERID_SECOND = "userId_second";
    private static final String EXTRA_PAIRAPP_USERID_THIRD = "userId_third";
    public static final int INVALID_ITEM_COUNT = -1;
    private static final String KEY_CELL_RATIO = "cell_ratio";
    private static final String KEY_CELL_STAGE_INTENT = "cell_stage_intent";
    private static final String KEY_CELL_STAGE_USER_HANDLE = "cell_stage_user_handle";
    private static final String KEY_LAUNCH_FROM = "launch_from";
    private static final String KEY_MAIN_STAGE_INTENT = "main_stage_intent";
    private static final String KEY_MAIN_STAGE_USER_HANDLE = "main_stage_user_handle";
    private static final String KEY_SIDE_STAGE_INTENT = "side_stage_intent";
    private static final String KEY_SIDE_STAGE_USER_HANDLE = "side_stage_user_handle";
    private static final String KEY_SPLIT_CREATE_MODE = "split_create_mode";
    private static final String KEY_STAGE_RATIO = "stage_ratio";
    private static final String LAUNCH_FROM_APPS_EDGE = "appsEdge";
    private static final String LAUNCH_FROM_HOME = "home";
    private static final String LAUNCH_FROM_TASKBAR = "taskbar";
    private static final int MULTIWINDOW_MODE_FREEFORM = 1;
    private static final int MULTIWINDOW_MODE_SPLIT_SCREEN = 2;
    public static final int MULTI_ITEM_COUNT = 2;
    public static final String PAIR_APPS_SPLIT = ";";
    public static final int SPLIT_DIRECTION_HORIZONTAL = 0;
    public static final int SPLIT_DIRECTION_VERTICAL = 1;
    public static final int SPLIT_SCREEN_CREATE_MODE_BOTTOM = 5;
    public static final int SPLIT_SCREEN_CREATE_MODE_LEFT = 2;
    public static final int SPLIT_SCREEN_CREATE_MODE_RIGHT = 4;
    public static final int SPLIT_SCREEN_CREATE_MODE_TOP = 3;
    private static final int START_INTENTS = 1;
    public static final int TRIPLE_ITEM_COUNT = 3;
    private static final String UNDEFINED_LABEL = "-";
    private MutableLiveData<Integer> badgeCount;
    private MutableLiveData<BadgeType> badgeType;
    private float cellRatio;
    private int childCount;
    private final List<PairAppChildren> children;
    private MutableLiveData<CharSequence> contrastWord;
    private final String data;
    private MutableLiveData<Boolean> drag;
    private MutableLiveData<Drawable> icon;
    private Bitmap iconBySoftwareConfig;
    private MutableLiveData<IconState> iconState;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6269id;
    private boolean isValid;
    private MutableLiveData<CharSequence> label;
    private float mainRatio;
    private MutableLiveData<MultiSelectMode> multiSelectMode;
    private int orientation;
    private final d pairAppType$delegate;
    private MutableLiveData<Boolean> showMinusButton;
    private MutableLiveData<IconStyle> style;
    private MutableLiveData<h> supplier;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        private final boolean isValidComponent(String str, int i6) {
            return (str == null || i6 == -1) ? false : true;
        }

        public final PairAppsItem createItem(Intent intent, int i6) {
            Integer num;
            k.m(intent, "intent");
            ArrayList arrayListC = a.c(intent.getStringExtra(PairAppsItem.EXTRA_PAIRAPP_COMPONENT_NAME_FIRST), intent.getStringExtra(PairAppsItem.EXTRA_PAIRAPP_COMPONENT_NAME_SECOND), intent.getStringExtra(PairAppsItem.EXTRA_PAIRAPP_COMPONENT_NAME_THIRD));
            ArrayList arrayListC2 = a.c(Integer.valueOf(intent.getIntExtra(PairAppsItem.EXTRA_PAIRAPP_USERID_FIRST, -1)), Integer.valueOf(intent.getIntExtra(PairAppsItem.EXTRA_PAIRAPP_USERID_SECOND, -1)), Integer.valueOf(intent.getIntExtra(PairAppsItem.EXTRA_PAIRAPP_USERID_THIRD, -1)));
            float floatExtra = intent.getFloatExtra(PairAppsItem.EXTRA_PAIRAPP_DIVIDER_RATIO, -1.0f);
            float floatExtra2 = intent.getFloatExtra(PairAppsItem.EXTRA_PAIRAPP_CELL_DIVIDER_RATIO, -1.0f);
            int intExtra = intent.getIntExtra(PairAppsItem.EXTRA_PAIRAPP_ORIENTATION, 3);
            int i10 = (arrayListC.get(2) == null || ((num = (Integer) arrayListC2.get(2)) != null && num.intValue() == -1)) ? 2 : 3;
            String str = (String) arrayListC.get(0);
            Object obj = arrayListC2.get(0);
            k.l(obj, "childUserId[0]");
            if (isValidComponent(str, ((Number) obj).intValue())) {
                String str2 = (String) arrayListC.get(1);
                Object obj2 = arrayListC2.get(1);
                k.l(obj2, "childUserId[1]");
                if (isValidComponent(str2, ((Number) obj2).intValue())) {
                    if (i10 == 3) {
                        String str3 = (String) arrayListC.get(2);
                        Object obj3 = arrayListC2.get(2);
                        k.l(obj3, "childUserId[2]");
                        if (!isValidComponent(str3, ((Number) obj3).intValue())) {
                            return null;
                        }
                    }
                    String str4 = i10 + ";" + intExtra + ";" + floatExtra + ";" + floatExtra2 + ";";
                    for (int i11 = 0; i11 < i10; i11++) {
                        str4 = str4 + arrayListC.get(i11) + ":" + arrayListC2.get(i11) + ";";
                    }
                    return new PairAppsItem(i6, null, null, null, null, null, null, null, null, null, null, null, null, str4, 8190, null);
                }
            }
            return null;
        }
    }

    public static final class PairAppChildren {
        private ComponentKey componentKey;
        private final String label;

        public PairAppChildren(ComponentKey componentKey, String str) {
            k.m(componentKey, "componentKey");
            k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            this.componentKey = componentKey;
            this.label = str;
        }

        public static /* synthetic */ PairAppChildren copy$default(PairAppChildren pairAppChildren, ComponentKey componentKey, String str, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                componentKey = pairAppChildren.componentKey;
            }
            if ((i6 & 2) != 0) {
                str = pairAppChildren.label;
            }
            return pairAppChildren.copy(componentKey, str);
        }

        public final ComponentKey component1() {
            return this.componentKey;
        }

        public final String component2() {
            return this.label;
        }

        public final PairAppChildren copy(ComponentKey componentKey, String str) {
            k.m(componentKey, "componentKey");
            k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            return new PairAppChildren(componentKey, str);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof PairAppChildren)) {
                return false;
            }
            PairAppChildren pairAppChildren = (PairAppChildren) obj;
            return k.d(this.componentKey, pairAppChildren.componentKey) && k.d(this.label, pairAppChildren.label);
        }

        public final ComponentKey getComponentKey() {
            return this.componentKey;
        }

        public final String getLabel() {
            return this.label;
        }

        public int hashCode() {
            return this.label.hashCode() + (this.componentKey.hashCode() * 31);
        }

        public final void setComponentKey(ComponentKey componentKey) {
            k.m(componentKey, "<set-?>");
            this.componentKey = componentKey;
        }

        public String toString() {
            return "PairAppChildren(componentKey=" + this.componentKey + ", label=" + this.label + ")";
        }
    }

    public enum PairInfo {
        COUNT(0),
        ORIENTATION(1),
        MAIN_RATIO(2),
        CELL_RATIO(3),
        COMPONENT1(4),
        COMPONENT2(5),
        COMPONENT3(6);

        private final int type;

        PairInfo(int i6) {
            this.type = i6;
        }

        public final int getType() {
            return this.type;
        }
    }

    public PairAppsItem(int i6, MutableLiveData<Drawable> mutableLiveData, MutableLiveData<CharSequence> mutableLiveData2, MutableLiveData<CharSequence> mutableLiveData3, MutableLiveData<Integer> mutableLiveData4, MutableLiveData<BadgeType> mutableLiveData5, MutableLiveData<IconStyle> mutableLiveData6, MutableLiveData<h> mutableLiveData7, MutableLiveData<IconState> mutableLiveData8, MutableLiveData<Boolean> mutableLiveData9, MutableLiveData<MultiSelectMode> mutableLiveData10, MutableLiveData<Boolean> mutableLiveData11, Bitmap bitmap, String str) {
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
        this.f6269id = i6;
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
        this.data = str;
        this.mainRatio = 0.5f;
        this.cellRatio = 0.5f;
        this.children = new ArrayList();
        this.pairAppType$delegate = k.G(new PairAppsItem$pairAppType$2(this));
        if (str == null) {
            return;
        }
        try {
            List listD0 = n.D0(str, new String[]{";"});
            ArrayList arrayList = new ArrayList();
            Iterator it = listD0.iterator();
            while (true) {
                boolean z2 = true;
                if (!it.hasNext()) {
                    break;
                }
                Object next = it.next();
                if (((String) next).length() <= 0) {
                    z2 = false;
                }
                if (z2) {
                    arrayList.add(next);
                }
            }
            if (arrayList.isEmpty()) {
                return;
            }
            int i10 = Integer.parseInt((String) arrayList.get(PairInfo.COUNT.getType()));
            this.childCount = i10;
            if (i10 <= 3 && i10 >= 2 && i10 + 4 == arrayList.size()) {
                int i11 = Integer.parseInt((String) arrayList.get(PairInfo.ORIENTATION.getType()));
                this.orientation = i11;
                if (i11 == 0) {
                    this.orientation = 3;
                } else if (i11 == 1) {
                    this.orientation = 2;
                }
                this.mainRatio = Float.parseFloat((String) arrayList.get(PairInfo.MAIN_RATIO.getType()));
                this.cellRatio = Float.parseFloat((String) arrayList.get(PairInfo.CELL_RATIO.getType()));
                addComponentKey((String) arrayList.get(PairInfo.COMPONENT1.getType()));
                addComponentKey((String) arrayList.get(PairInfo.COMPONENT2.getType()));
                if (this.childCount == 3) {
                    addComponentKey((String) arrayList.get(PairInfo.COMPONENT3.getType()));
                }
                if (this.children.size() == this.childCount) {
                    this.isValid = true;
                }
            }
        } catch (NumberFormatException unused) {
        }
    }

    private final void addComponentKey(String str) {
        List listD0 = n.D0(str, new String[]{":"});
        if (listD0.isEmpty() || listD0.size() != 2) {
            return;
        }
        this.children.add(new PairAppChildren(new ComponentKey((String) listD0.get(0), Integer.parseInt((String) listD0.get(1))), UNDEFINED_LABEL));
    }

    public static /* synthetic */ Message createStartIntentMessage$default(PairAppsItem pairAppsItem, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        if ((i6 & 2) != 0) {
            z3 = false;
        }
        return pairAppsItem.createStartIntentMessage(z2, z3);
    }

    private final Intent getIntentForLaunch(ComponentName componentName) {
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.addCategory("android.intent.category.LAUNCHER");
        intent.addFlags(268435456);
        intent.addFlags(2097152);
        intent.setComponent(componentName);
        return intent;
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
        return this.data;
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

    public final PairAppsItem copy(int i6, MutableLiveData<Drawable> mutableLiveData, MutableLiveData<CharSequence> mutableLiveData2, MutableLiveData<CharSequence> mutableLiveData3, MutableLiveData<Integer> mutableLiveData4, MutableLiveData<BadgeType> mutableLiveData5, MutableLiveData<IconStyle> mutableLiveData6, MutableLiveData<h> mutableLiveData7, MutableLiveData<IconState> mutableLiveData8, MutableLiveData<Boolean> mutableLiveData9, MutableLiveData<MultiSelectMode> mutableLiveData10, MutableLiveData<Boolean> mutableLiveData11, Bitmap bitmap, String str) {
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
        return new PairAppsItem(i6, mutableLiveData, mutableLiveData2, mutableLiveData3, mutableLiveData4, mutableLiveData5, mutableLiveData6, mutableLiveData7, mutableLiveData8, mutableLiveData9, mutableLiveData10, mutableLiveData11, bitmap, str);
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public IconItem copyDeep() {
        return IconItem.DefaultImpls.copyDeep(this);
    }

    public final Message createStartIntentMessage(boolean z2, boolean z3) {
        String str;
        Message messageObtain = Message.obtain((Handler) null, 1);
        k.l(messageObtain, "obtain(null, START_INTENTS)");
        Bundle bundle = new Bundle();
        bundle.putInt(CHILD_COUNT, this.childCount);
        bundle.putInt(KEY_SPLIT_CREATE_MODE, this.orientation);
        bundle.putFloat(KEY_STAGE_RATIO, this.mainRatio);
        bundle.putParcelable(KEY_MAIN_STAGE_INTENT, getIntentForLaunch(this.children.get(0).getComponentKey().getComponentName()));
        bundle.putParcelable(KEY_SIDE_STAGE_INTENT, getIntentForLaunch(this.children.get(1).getComponentKey().getComponentName()));
        bundle.putParcelable(KEY_MAIN_STAGE_USER_HANDLE, this.children.get(0).getComponentKey().getUser());
        bundle.putParcelable(KEY_SIDE_STAGE_USER_HANDLE, this.children.get(1).getComponentKey().getUser());
        if (this.children.size() == 3) {
            bundle.putParcelable(KEY_CELL_STAGE_INTENT, getIntentForLaunch(this.children.get(2).getComponentKey().getComponentName()));
            bundle.putParcelable(KEY_CELL_STAGE_USER_HANDLE, this.children.get(2).getComponentKey().getUser());
            bundle.putFloat(KEY_CELL_RATIO, this.cellRatio);
        }
        if (z3) {
            str = LAUNCH_FROM_APPS_EDGE;
        } else {
            str = z2 ? "taskbar" : "home";
        }
        bundle.putString(KEY_LAUNCH_FROM, str);
        messageObtain.setData(bundle);
        return messageObtain;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PairAppsItem)) {
            return false;
        }
        PairAppsItem pairAppsItem = (PairAppsItem) obj;
        return getId() == pairAppsItem.getId() && k.d(getIcon(), pairAppsItem.getIcon()) && k.d(getLabel(), pairAppsItem.getLabel()) && k.d(getContrastWord(), pairAppsItem.getContrastWord()) && k.d(getBadgeCount(), pairAppsItem.getBadgeCount()) && k.d(getBadgeType(), pairAppsItem.getBadgeType()) && k.d(getStyle(), pairAppsItem.getStyle()) && k.d(getSupplier(), pairAppsItem.getSupplier()) && k.d(getIconState(), pairAppsItem.getIconState()) && k.d(getDrag(), pairAppsItem.getDrag()) && k.d(getMultiSelectMode(), pairAppsItem.getMultiSelectMode()) && k.d(getShowMinusButton(), pairAppsItem.getShowMinusButton()) && k.d(getIconBySoftwareConfig(), pairAppsItem.getIconBySoftwareConfig()) && k.d(this.data, pairAppsItem.data);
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

    public final float getCellRatio() {
        return this.cellRatio;
    }

    public final List<PairAppChildren> getChildren() {
        return this.children;
    }

    public final String getChildrenPackageAndUserData() {
        String str = "";
        for (PairAppChildren pairAppChildren : this.children) {
            str = ((Object) str) + pairAppChildren.getComponentKey().getComponentName().getPackageName() + ":" + pairAppChildren.getComponentKey().getUserId() + ";";
        }
        return str;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<CharSequence> getContrastWord() {
        return this.contrastWord;
    }

    public final String getData() {
        return this.data;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<Boolean> getDrag() {
        return this.drag;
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
        return this.f6269id;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<CharSequence> getLabel() {
        return this.label;
    }

    public final float getMainRatio() {
        return this.mainRatio;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<MultiSelectMode> getMultiSelectMode() {
        return this.multiSelectMode;
    }

    public final int getOrientation() {
        return this.orientation;
    }

    public final int getPairAppType() {
        return ((Number) this.pairAppType$delegate.getValue()).intValue();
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

    /* JADX WARN: Code duplicated, block: B:10:0x002b A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:11:0x002d A[ORIG_RETURN, RETURN] */
    public final boolean hasPackageAndUser(String str, UserHandle userHandle) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.m(userHandle, "user");
        for (Object obj : this.children) {
            if (((PairAppChildren) obj).getComponentKey().equalsTo(str, userHandle)) {
                if (obj != null) {
                    return true;
                }
                return false;
            }
        }
        obj = null;
        if (obj != null) {
            return true;
        }
        return false;
    }

    public int hashCode() {
        int iHashCode = (((getShowMinusButton().hashCode() + ((getMultiSelectMode().hashCode() + ((getDrag().hashCode() + ((getIconState().hashCode() + ((getSupplier().hashCode() + ((getStyle().hashCode() + ((getBadgeType().hashCode() + ((getBadgeCount().hashCode() + ((getContrastWord().hashCode() + ((getLabel().hashCode() + ((getIcon().hashCode() + (Integer.hashCode(getId()) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31) + (getIconBySoftwareConfig() == null ? 0 : getIconBySoftwareConfig().hashCode())) * 31;
        String str = this.data;
        return iHashCode + (str != null ? str.hashCode() : 0);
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

    public final void setCellRatio(float f10) {
        this.cellRatio = f10;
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

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setLabel(MutableLiveData<CharSequence> mutableLiveData) {
        k.m(mutableLiveData, "<set-?>");
        this.label = mutableLiveData;
    }

    public final void setMainRatio(float f10) {
        this.mainRatio = f10;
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
        if (!this.isValid) {
            return "";
        }
        String str = this.childCount + ";" + this.orientation + ";" + this.mainRatio + ";" + this.cellRatio + ";";
        for (PairAppChildren pairAppChildren : this.children) {
            str = ((Object) str) + pairAppChildren.getComponentKey().getComponentName().flattenToShortString() + ":" + pairAppChildren.getComponentKey().getUserId() + ";";
        }
        return str;
    }

    public /* synthetic */ PairAppsItem(int i6, MutableLiveData mutableLiveData, MutableLiveData mutableLiveData2, MutableLiveData mutableLiveData3, MutableLiveData mutableLiveData4, MutableLiveData mutableLiveData5, MutableLiveData mutableLiveData6, MutableLiveData mutableLiveData7, MutableLiveData mutableLiveData8, MutableLiveData mutableLiveData9, MutableLiveData mutableLiveData10, MutableLiveData mutableLiveData11, Bitmap bitmap, String str, int i10, f fVar) {
        this(i6, (i10 & 2) != 0 ? new MutableLiveData(null) : mutableLiveData, (i10 & 4) != 0 ? new MutableLiveData(null) : mutableLiveData2, (i10 & 8) != 0 ? new MutableLiveData("") : mutableLiveData3, (i10 & 16) != 0 ? new MutableLiveData(0) : mutableLiveData4, (i10 & 32) != 0 ? new MutableLiveData(BadgeType.NUMBER) : mutableLiveData5, (i10 & 64) != 0 ? new MutableLiveData(new IconStyle(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null)) : mutableLiveData6, (i10 & 128) != 0 ? new MutableLiveData(null) : mutableLiveData7, (i10 & 256) != 0 ? new MutableLiveData(IconState.NONE) : mutableLiveData8, (i10 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? new MutableLiveData(Boolean.FALSE) : mutableLiveData9, (i10 & 1024) != 0 ? new MutableLiveData(new MultiSelectMode(false, false)) : mutableLiveData10, (i10 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? new MutableLiveData(Boolean.FALSE) : mutableLiveData11, (i10 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? null : bitmap, str);
    }
}
