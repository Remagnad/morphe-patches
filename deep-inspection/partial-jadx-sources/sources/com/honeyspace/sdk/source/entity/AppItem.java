package com.honeyspace.sdk.source.entity;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.BadgeType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.data.SharedDataConstants;
import dn.n;
import i4.e;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import u4.o0;
import um.c;
import x0.h;

/* JADX INFO: loaded from: classes.dex */
public final class AppItem implements IconItem, A11yMovableItem {
    private MutableLiveData<Integer> badgeCount;
    private MutableLiveData<BadgeType> badgeType;
    private ComponentKey component;
    private MutableLiveData<CharSequence> contrastWord;
    private MutableLiveData<Boolean> drag;
    private MutableLiveData<Drawable> icon;
    private Bitmap iconBySoftwareConfig;
    private MutableLiveData<IconState> iconState;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6262id;
    private boolean isMultiInstance;
    private MutableLiveData<CharSequence> label;
    private MutableLiveData<MultiSelectMode> multiSelectMode;
    private int runningTaskId;
    private ArrayList<Integer> runningTaskIdList;
    private MutableLiveData<Boolean> showMinusButton;
    private MutableLiveData<IconStyle> style;
    private MutableLiveData<h> supplier;

    /* JADX INFO: renamed from: com.honeyspace.sdk.source.entity.AppItem$removeTaskId$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        final /* synthetic */ int $taskId;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(int i6) {
            super(1);
            this.$taskId = i6;
        }

        @Override // um.c
        public final Boolean invoke(Integer num) {
            gi.k.m(num, "it");
            return Boolean.valueOf(num.intValue() == this.$taskId);
        }
    }

    public AppItem(int i6, MutableLiveData<Drawable> mutableLiveData, MutableLiveData<CharSequence> mutableLiveData2, MutableLiveData<CharSequence> mutableLiveData3, MutableLiveData<Integer> mutableLiveData4, MutableLiveData<BadgeType> mutableLiveData5, MutableLiveData<IconStyle> mutableLiveData6, MutableLiveData<h> mutableLiveData7, MutableLiveData<IconState> mutableLiveData8, MutableLiveData<Boolean> mutableLiveData9, MutableLiveData<MultiSelectMode> mutableLiveData10, MutableLiveData<Boolean> mutableLiveData11, Bitmap bitmap, ComponentKey componentKey, ArrayList<Integer> arrayList, boolean z2, int i10) {
        gi.k.m(mutableLiveData, ParserConstants.ATTR_ICON);
        gi.k.m(mutableLiveData2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        gi.k.m(mutableLiveData3, "contrastWord");
        gi.k.m(mutableLiveData4, "badgeCount");
        gi.k.m(mutableLiveData5, "badgeType");
        gi.k.m(mutableLiveData6, "style");
        gi.k.m(mutableLiveData7, "supplier");
        gi.k.m(mutableLiveData8, "iconState");
        gi.k.m(mutableLiveData9, "drag");
        gi.k.m(mutableLiveData10, "multiSelectMode");
        gi.k.m(mutableLiveData11, "showMinusButton");
        gi.k.m(componentKey, "component");
        gi.k.m(arrayList, "runningTaskIdList");
        this.f6262id = i6;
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
        this.component = componentKey;
        this.runningTaskIdList = arrayList;
        this.isMultiInstance = z2;
        this.runningTaskId = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ AppItem copy$default(AppItem appItem, int i6, MutableLiveData mutableLiveData, MutableLiveData mutableLiveData2, MutableLiveData mutableLiveData3, MutableLiveData mutableLiveData4, MutableLiveData mutableLiveData5, MutableLiveData mutableLiveData6, MutableLiveData mutableLiveData7, MutableLiveData mutableLiveData8, MutableLiveData mutableLiveData9, MutableLiveData mutableLiveData10, MutableLiveData mutableLiveData11, Bitmap bitmap, ComponentKey componentKey, ArrayList arrayList, boolean z2, int i10, int i11, Object obj) {
        return appItem.copy((i11 & 1) != 0 ? appItem.getId() : i6, (i11 & 2) != 0 ? appItem.getIcon() : mutableLiveData, (i11 & 4) != 0 ? appItem.getLabel() : mutableLiveData2, (i11 & 8) != 0 ? appItem.getContrastWord() : mutableLiveData3, (i11 & 16) != 0 ? appItem.getBadgeCount() : mutableLiveData4, (i11 & 32) != 0 ? appItem.getBadgeType() : mutableLiveData5, (i11 & 64) != 0 ? appItem.getStyle() : mutableLiveData6, (i11 & 128) != 0 ? appItem.getSupplier() : mutableLiveData7, (i11 & 256) != 0 ? appItem.getIconState() : mutableLiveData8, (i11 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? appItem.getDrag() : mutableLiveData9, (i11 & 1024) != 0 ? appItem.getMultiSelectMode() : mutableLiveData10, (i11 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? appItem.getShowMinusButton() : mutableLiveData11, (i11 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? appItem.getIconBySoftwareConfig() : bitmap, (i11 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? appItem.component : componentKey, (i11 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? appItem.runningTaskIdList : arrayList, (i11 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? appItem.isMultiInstance : z2, (i11 & AppTransitionParams.TransitionParams.FLAG_WIDGET) != 0 ? appItem.runningTaskId : i10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeTaskId$lambda$1(c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    public final boolean addTaskId(int i6) {
        if (this.runningTaskIdList.contains(Integer.valueOf(i6))) {
            return false;
        }
        this.runningTaskIdList.add(Integer.valueOf(i6));
        return true;
    }

    public final boolean checkMultiInstanceOpen() {
        return this.runningTaskIdList.size() > 1;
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

    public final ComponentKey component14() {
        return this.component;
    }

    public final ArrayList<Integer> component15() {
        return this.runningTaskIdList;
    }

    public final boolean component16() {
        return this.isMultiInstance;
    }

    public final int component17() {
        return this.runningTaskId;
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

    public final AppItem copy(int i6, MutableLiveData<Drawable> mutableLiveData, MutableLiveData<CharSequence> mutableLiveData2, MutableLiveData<CharSequence> mutableLiveData3, MutableLiveData<Integer> mutableLiveData4, MutableLiveData<BadgeType> mutableLiveData5, MutableLiveData<IconStyle> mutableLiveData6, MutableLiveData<h> mutableLiveData7, MutableLiveData<IconState> mutableLiveData8, MutableLiveData<Boolean> mutableLiveData9, MutableLiveData<MultiSelectMode> mutableLiveData10, MutableLiveData<Boolean> mutableLiveData11, Bitmap bitmap, ComponentKey componentKey, ArrayList<Integer> arrayList, boolean z2, int i10) {
        gi.k.m(mutableLiveData, ParserConstants.ATTR_ICON);
        gi.k.m(mutableLiveData2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        gi.k.m(mutableLiveData3, "contrastWord");
        gi.k.m(mutableLiveData4, "badgeCount");
        gi.k.m(mutableLiveData5, "badgeType");
        gi.k.m(mutableLiveData6, "style");
        gi.k.m(mutableLiveData7, "supplier");
        gi.k.m(mutableLiveData8, "iconState");
        gi.k.m(mutableLiveData9, "drag");
        gi.k.m(mutableLiveData10, "multiSelectMode");
        gi.k.m(mutableLiveData11, "showMinusButton");
        gi.k.m(componentKey, "component");
        gi.k.m(arrayList, "runningTaskIdList");
        return new AppItem(i6, mutableLiveData, mutableLiveData2, mutableLiveData3, mutableLiveData4, mutableLiveData5, mutableLiveData6, mutableLiveData7, mutableLiveData8, mutableLiveData9, mutableLiveData10, mutableLiveData11, bitmap, componentKey, arrayList, z2, i10);
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public IconItem copyDeep() {
        return copy$default(this, 0, new MutableLiveData(getIcon().getValue()), new MutableLiveData(getLabel().getValue()), new MutableLiveData(""), null, new MutableLiveData(getBadgeType().getValue()), new MutableLiveData(getStyle().getValue()), new MutableLiveData(getSupplier().getValue()), new MutableLiveData(getIconState().getValue()), new MutableLiveData(getDrag().getValue()), new MutableLiveData(getMultiSelectMode().getValue()), new MutableLiveData(getShowMinusButton().getValue()), null, ComponentKey.copy$default(this.component, null, null, 0L, false, 15, null), new ArrayList(this.runningTaskIdList), false, 0, 102417, null);
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof AppItem)) {
            return super.equals(obj);
        }
        AppItem appItem = (AppItem) obj;
        return appItem.getId() == getId() && gi.k.d(appItem.component, this.component);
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

    public final ComponentKey getComponent() {
        return this.component;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<CharSequence> getContrastWord() {
        return this.contrastWord;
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
        return this.f6262id;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<CharSequence> getLabel() {
        return this.label;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<MultiSelectMode> getMultiSelectMode() {
        return this.multiSelectMode;
    }

    public final int getRunningTaskId() {
        return this.runningTaskId;
    }

    public final ArrayList<Integer> getRunningTaskIdList() {
        return this.runningTaskIdList;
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

    public int hashCode() {
        return super.hashCode();
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0051  */
    public final boolean isGameLauncherApp(HoneyDataSource honeyDataSource, ComponentName componentName) {
        boolean z2;
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        List<ItemData> hiddenAppList = honeyDataSource.getHiddenAppList();
        if ((hiddenAppList instanceof Collection) && hiddenAppList.isEmpty()) {
            return false;
        }
        for (ItemData itemData : hiddenAppList) {
            String component = itemData.getComponent();
            if (component == null) {
                z2 = false;
            } else {
                ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(component);
                if ((componentNameUnflattenFromString != null ? componentNameUnflattenFromString.equals(componentName) : false) && (itemData.getHidden() == HiddenType.GAME || itemData.getHidden() == HiddenType.USER_AND_GAME)) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
            if (z2) {
                return true;
            }
        }
        return false;
    }

    public final boolean isMultiInstance() {
        return this.isMultiInstance;
    }

    public final boolean isRunning() {
        return this.runningTaskId != -1;
    }

    public final boolean removeTaskId(int i6) {
        return this.runningTaskIdList.removeIf(new o0(18, new AnonymousClass1(i6)));
    }

    public final boolean replaceComponent(HoneySystemSource honeySystemSource) {
        gi.k.m(honeySystemSource, "honeySystemSource");
        List<ComponentKey> activityList = honeySystemSource.getPackageSource().getActivityList();
        ArrayList<ComponentKey> arrayList = new ArrayList();
        for (Object obj : activityList) {
            if (gi.k.d(((ComponentKey) obj).getComponentName().getPackageName(), this.component.getPackageName())) {
                arrayList.add(obj);
            }
        }
        boolean z2 = arrayList.size() == 1;
        for (ComponentKey componentKey : arrayList) {
            if (z2) {
                this.component = new ComponentKey(componentKey.getComponentName(), this.component.getUser(), this.component.getFirstInstallTime(), this.component.isSuspended());
                return true;
            }
        }
        return false;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setBadgeCount(MutableLiveData<Integer> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.badgeCount = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setBadgeType(MutableLiveData<BadgeType> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.badgeType = mutableLiveData;
    }

    public final void setComponent(ComponentKey componentKey) {
        gi.k.m(componentKey, "<set-?>");
        this.component = componentKey;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setContrastWord(MutableLiveData<CharSequence> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.contrastWord = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setDrag(MutableLiveData<Boolean> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.drag = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setIcon(MutableLiveData<Drawable> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.icon = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setIconBySoftwareConfig(Bitmap bitmap) {
        this.iconBySoftwareConfig = bitmap;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setIconState(MutableLiveData<IconState> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.iconState = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setLabel(MutableLiveData<CharSequence> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.label = mutableLiveData;
    }

    public final void setMultiInstance(boolean z2) {
        this.isMultiInstance = z2;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setMultiSelectMode(MutableLiveData<MultiSelectMode> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.multiSelectMode = mutableLiveData;
    }

    public final void setRunningTaskId(int i6) {
        this.runningTaskId = i6;
    }

    public final void setRunningTaskIdList(ArrayList<Integer> arrayList) {
        gi.k.m(arrayList, "<set-?>");
        this.runningTaskIdList = arrayList;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setShowMinusButton(MutableLiveData<Boolean> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.showMinusButton = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setStyle(MutableLiveData<IconStyle> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.style = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setSupplier(MutableLiveData<h> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.supplier = mutableLiveData;
    }

    public String toString() {
        String string;
        int id2 = getId();
        CharSequence value = getLabel().getValue();
        String strY0 = (value == null || (string = value.toString()) == null) ? null : n.y0(string, ParserConstants.NEW_LINE, " ");
        ComponentKey componentKey = this.component;
        Integer value2 = getBadgeCount().getValue();
        Boolean value3 = getDrag().getValue();
        IconState value4 = getIconState().getValue();
        StringBuilder sbL = e.l("id:", id2, " label:", strY0, " componnet:");
        sbL.append(componentKey);
        sbL.append(" badgeCount:");
        sbL.append(value2);
        sbL.append("  drag:");
        sbL.append(value3);
        sbL.append(" iconState:");
        sbL.append(value4);
        return sbL.toString();
    }

    public final void updateIconAndLabel(Context context, IconAndLabel iconAndLabel) {
        gi.k.m(context, "context");
        gi.k.m(iconAndLabel, "iconAndLabel");
        if (iconAndLabel.getIcon() != null) {
            getIcon().setValue(new BitmapDrawable(context.getResources(), iconAndLabel.getIcon()));
        }
        getLabel().setValue(iconAndLabel.getLabel());
    }

    public final void updatePromiseItem(HoneyDataSource honeyDataSource) {
        gi.k.m(honeyDataSource, "honeyDataSource");
        ItemData honeyData = honeyDataSource.getHoneyData(getId());
        if (honeyData != null && IconState.Companion.isPromisedState(getIconState().getValue())) {
            MutableLiveData<IconState> iconState = getIconState();
            IconState iconState2 = IconState.NONE;
            iconState.postValue(iconState2);
            honeyData.setRestored(iconState2.getState());
            if (!gi.k.d(honeyData.getComponent(), this.component.getComponentName().flattenToShortString())) {
                honeyData.setComponent(this.component.getComponentName().flattenToShortString());
            }
            honeyDataSource.updateItem(honeyData);
        }
    }

    public /* synthetic */ AppItem(int i6, MutableLiveData mutableLiveData, MutableLiveData mutableLiveData2, MutableLiveData mutableLiveData3, MutableLiveData mutableLiveData4, MutableLiveData mutableLiveData5, MutableLiveData mutableLiveData6, MutableLiveData mutableLiveData7, MutableLiveData mutableLiveData8, MutableLiveData mutableLiveData9, MutableLiveData mutableLiveData10, MutableLiveData mutableLiveData11, Bitmap bitmap, ComponentKey componentKey, ArrayList arrayList, boolean z2, int i10, int i11, f fVar) {
        this(i6, mutableLiveData, mutableLiveData2, (i11 & 8) != 0 ? new MutableLiveData("") : mutableLiveData3, mutableLiveData4, (i11 & 32) != 0 ? new MutableLiveData(BadgeType.NUMBER) : mutableLiveData5, (i11 & 64) != 0 ? new MutableLiveData(new IconStyle(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null)) : mutableLiveData6, (i11 & 128) != 0 ? new MutableLiveData(null) : mutableLiveData7, (i11 & 256) != 0 ? new MutableLiveData(IconState.NONE) : mutableLiveData8, (i11 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? new MutableLiveData(Boolean.FALSE) : mutableLiveData9, (i11 & 1024) != 0 ? new MutableLiveData(new MultiSelectMode(false, false)) : mutableLiveData10, (i11 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? new MutableLiveData(Boolean.FALSE) : mutableLiveData11, (i11 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? null : bitmap, componentKey, (i11 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? new ArrayList() : arrayList, (32768 & i11) != 0 ? false : z2, (i11 & AppTransitionParams.TransitionParams.FLAG_WIDGET) != 0 ? -1 : i10);
    }
}
