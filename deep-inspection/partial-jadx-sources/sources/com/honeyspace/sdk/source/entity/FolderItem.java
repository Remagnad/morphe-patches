package com.honeyspace.sdk.source.entity;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.BadgeType;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.taskbar.TaskbarConstants;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import mm.n;
import um.a;
import um.c;
import um.e;
import x0.h;

/* JADX INFO: loaded from: classes.dex */
public final class FolderItem implements IconItem, A11yMovableItem {
    public static final Companion Companion = new Companion(null);
    public static final int FLAG_USE_CUSTOM_COLOR = 8;
    public static final int FLAG_WORK_FOLDER = 2;
    private MutableLiveData<Integer> badgeCount;
    private MutableLiveData<BadgeType> badgeType;
    private final Map<IconItem, Integer> children;
    private final MutableLiveData<Integer> color;
    private MutableLiveData<CharSequence> contrastWord;
    private MutableLiveData<Boolean> drag;
    private FolderEvent folderEvent;
    private MutableLiveData<Drawable> icon;
    private Bitmap iconBySoftwareConfig;
    private MutableLiveData<IconState> iconState;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6266id;
    private MutableLiveData<Boolean> isLocked;
    private MutableLiveData<CharSequence> label;
    private MutableLiveData<MultiSelectMode> multiSelectMode;
    private int options;
    private final int profileId;
    private MutableLiveData<Boolean> showMinusButton;
    private MutableLiveData<IconStyle> style;
    private MutableLiveData<h> supplier;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static final class FolderEvent {
        private final MutableSharedFlow<AddItemToLastRank> addItemToLastRank;
        private c labelChanged;
        private final MutableSharedFlow<Boolean> lockOrUnLock;
        private final MutableSharedFlow<n> notifyItemChanged;
        private e removeFolder;
        private final MutableSharedFlow<RemoveItem> removeItem;
        private a removeLockedFolder;
        private final MutableSharedFlow<FolderItem> updateColor;
        private final MutableSharedFlow<CharSequence> updateLabel;

        /* JADX INFO: renamed from: com.honeyspace.sdk.source.entity.FolderItem$FolderEvent$1, reason: invalid class name */
        public static final class AnonymousClass1 extends k implements e {
            public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

            public AnonymousClass1() {
                super(2);
            }

            public final void invoke(int i6, IconItem iconItem) {
            }

            @Override // um.e
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                invoke(((Number) obj).intValue(), (IconItem) obj2);
                return n.f17980a;
            }
        }

        /* JADX INFO: renamed from: com.honeyspace.sdk.source.entity.FolderItem$FolderEvent$2, reason: invalid class name */
        public static final class AnonymousClass2 extends k implements a {
            public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

            public AnonymousClass2() {
                super(0);
            }

            /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
            public final void m101invoke() {
            }

            @Override // um.a
            /* JADX INFO: renamed from: invoke */
            public /* bridge */ /* synthetic */ Object mo181invoke() {
                m101invoke();
                return n.f17980a;
            }
        }

        /* JADX INFO: renamed from: com.honeyspace.sdk.source.entity.FolderItem$FolderEvent$3, reason: invalid class name */
        public static final class AnonymousClass3 extends k implements c {
            public static final AnonymousClass3 INSTANCE = new AnonymousClass3();

            public AnonymousClass3() {
                super(1);
            }

            public final void invoke(int i6) {
            }

            @Override // um.c
            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke(((Number) obj).intValue());
                return n.f17980a;
            }
        }

        public FolderEvent() {
            this(null, null, null, null, null, null, null, null, null, 511, null);
        }

        public final e component1() {
            return this.removeFolder;
        }

        public final a component2() {
            return this.removeLockedFolder;
        }

        public final c component3() {
            return this.labelChanged;
        }

        public final MutableSharedFlow<AddItemToLastRank> component4() {
            return this.addItemToLastRank;
        }

        public final MutableSharedFlow<FolderItem> component5() {
            return this.updateColor;
        }

        public final MutableSharedFlow<CharSequence> component6() {
            return this.updateLabel;
        }

        public final MutableSharedFlow<RemoveItem> component7() {
            return this.removeItem;
        }

        public final MutableSharedFlow<Boolean> component8() {
            return this.lockOrUnLock;
        }

        public final MutableSharedFlow<n> component9() {
            return this.notifyItemChanged;
        }

        public final FolderEvent copy(e eVar, a aVar, c cVar, MutableSharedFlow<AddItemToLastRank> mutableSharedFlow, MutableSharedFlow<FolderItem> mutableSharedFlow2, MutableSharedFlow<CharSequence> mutableSharedFlow3, MutableSharedFlow<RemoveItem> mutableSharedFlow4, MutableSharedFlow<Boolean> mutableSharedFlow5, MutableSharedFlow<n> mutableSharedFlow6) {
            gi.k.m(eVar, "removeFolder");
            gi.k.m(aVar, "removeLockedFolder");
            gi.k.m(cVar, "labelChanged");
            gi.k.m(mutableSharedFlow, "addItemToLastRank");
            gi.k.m(mutableSharedFlow2, "updateColor");
            gi.k.m(mutableSharedFlow3, "updateLabel");
            gi.k.m(mutableSharedFlow4, "removeItem");
            gi.k.m(mutableSharedFlow5, "lockOrUnLock");
            gi.k.m(mutableSharedFlow6, "notifyItemChanged");
            return new FolderEvent(eVar, aVar, cVar, mutableSharedFlow, mutableSharedFlow2, mutableSharedFlow3, mutableSharedFlow4, mutableSharedFlow5, mutableSharedFlow6);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof FolderEvent)) {
                return false;
            }
            FolderEvent folderEvent = (FolderEvent) obj;
            return gi.k.d(this.removeFolder, folderEvent.removeFolder) && gi.k.d(this.removeLockedFolder, folderEvent.removeLockedFolder) && gi.k.d(this.labelChanged, folderEvent.labelChanged) && gi.k.d(this.addItemToLastRank, folderEvent.addItemToLastRank) && gi.k.d(this.updateColor, folderEvent.updateColor) && gi.k.d(this.updateLabel, folderEvent.updateLabel) && gi.k.d(this.removeItem, folderEvent.removeItem) && gi.k.d(this.lockOrUnLock, folderEvent.lockOrUnLock) && gi.k.d(this.notifyItemChanged, folderEvent.notifyItemChanged);
        }

        public final MutableSharedFlow<AddItemToLastRank> getAddItemToLastRank() {
            return this.addItemToLastRank;
        }

        public final c getLabelChanged() {
            return this.labelChanged;
        }

        public final MutableSharedFlow<Boolean> getLockOrUnLock() {
            return this.lockOrUnLock;
        }

        public final MutableSharedFlow<n> getNotifyItemChanged() {
            return this.notifyItemChanged;
        }

        public final e getRemoveFolder() {
            return this.removeFolder;
        }

        public final MutableSharedFlow<RemoveItem> getRemoveItem() {
            return this.removeItem;
        }

        public final a getRemoveLockedFolder() {
            return this.removeLockedFolder;
        }

        public final MutableSharedFlow<FolderItem> getUpdateColor() {
            return this.updateColor;
        }

        public final MutableSharedFlow<CharSequence> getUpdateLabel() {
            return this.updateLabel;
        }

        public int hashCode() {
            return this.notifyItemChanged.hashCode() + ((this.lockOrUnLock.hashCode() + ((this.removeItem.hashCode() + ((this.updateLabel.hashCode() + ((this.updateColor.hashCode() + ((this.addItemToLastRank.hashCode() + ((this.labelChanged.hashCode() + ((this.removeLockedFolder.hashCode() + (this.removeFolder.hashCode() * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31);
        }

        public final void setLabelChanged(c cVar) {
            gi.k.m(cVar, "<set-?>");
            this.labelChanged = cVar;
        }

        public final void setRemoveFolder(e eVar) {
            gi.k.m(eVar, "<set-?>");
            this.removeFolder = eVar;
        }

        public final void setRemoveLockedFolder(a aVar) {
            gi.k.m(aVar, "<set-?>");
            this.removeLockedFolder = aVar;
        }

        public String toString() {
            return "FolderEvent(removeFolder=" + this.removeFolder + ", removeLockedFolder=" + this.removeLockedFolder + ", labelChanged=" + this.labelChanged + ", addItemToLastRank=" + this.addItemToLastRank + ", updateColor=" + this.updateColor + ", updateLabel=" + this.updateLabel + ", removeItem=" + this.removeItem + ", lockOrUnLock=" + this.lockOrUnLock + ", notifyItemChanged=" + this.notifyItemChanged + ")";
        }

        public FolderEvent(e eVar, a aVar, c cVar, MutableSharedFlow<AddItemToLastRank> mutableSharedFlow, MutableSharedFlow<FolderItem> mutableSharedFlow2, MutableSharedFlow<CharSequence> mutableSharedFlow3, MutableSharedFlow<RemoveItem> mutableSharedFlow4, MutableSharedFlow<Boolean> mutableSharedFlow5, MutableSharedFlow<n> mutableSharedFlow6) {
            gi.k.m(eVar, "removeFolder");
            gi.k.m(aVar, "removeLockedFolder");
            gi.k.m(cVar, "labelChanged");
            gi.k.m(mutableSharedFlow, "addItemToLastRank");
            gi.k.m(mutableSharedFlow2, "updateColor");
            gi.k.m(mutableSharedFlow3, "updateLabel");
            gi.k.m(mutableSharedFlow4, "removeItem");
            gi.k.m(mutableSharedFlow5, "lockOrUnLock");
            gi.k.m(mutableSharedFlow6, "notifyItemChanged");
            this.removeFolder = eVar;
            this.removeLockedFolder = aVar;
            this.labelChanged = cVar;
            this.addItemToLastRank = mutableSharedFlow;
            this.updateColor = mutableSharedFlow2;
            this.updateLabel = mutableSharedFlow3;
            this.removeItem = mutableSharedFlow4;
            this.lockOrUnLock = mutableSharedFlow5;
            this.notifyItemChanged = mutableSharedFlow6;
        }

        public /* synthetic */ FolderEvent(e eVar, a aVar, c cVar, MutableSharedFlow mutableSharedFlow, MutableSharedFlow mutableSharedFlow2, MutableSharedFlow mutableSharedFlow3, MutableSharedFlow mutableSharedFlow4, MutableSharedFlow mutableSharedFlow5, MutableSharedFlow mutableSharedFlow6, int i6, f fVar) {
            this((i6 & 1) != 0 ? AnonymousClass1.INSTANCE : eVar, (i6 & 2) != 0 ? AnonymousClass2.INSTANCE : aVar, (i6 & 4) != 0 ? AnonymousClass3.INSTANCE : cVar, (i6 & 8) != 0 ? SharedFlowKt.MutableSharedFlow$default(0, 64, null, 5, null) : mutableSharedFlow, (i6 & 16) != 0 ? SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null) : mutableSharedFlow2, (i6 & 32) != 0 ? SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null) : mutableSharedFlow3, (i6 & 64) != 0 ? SharedFlowKt.MutableSharedFlow$default(0, 64, null, 5, null) : mutableSharedFlow4, (i6 & 128) != 0 ? SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null) : mutableSharedFlow5, (i6 & 256) != 0 ? SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null) : mutableSharedFlow6);
        }
    }

    public FolderItem(int i6, MutableLiveData<Integer> mutableLiveData, int i10, MutableLiveData<Drawable> mutableLiveData2, MutableLiveData<CharSequence> mutableLiveData3, MutableLiveData<CharSequence> mutableLiveData4, MutableLiveData<Integer> mutableLiveData5, MutableLiveData<BadgeType> mutableLiveData6, MutableLiveData<IconStyle> mutableLiveData7, MutableLiveData<h> mutableLiveData8, MutableLiveData<IconState> mutableLiveData9, MutableLiveData<Boolean> mutableLiveData10, MutableLiveData<MultiSelectMode> mutableLiveData11, MutableLiveData<Boolean> mutableLiveData12, Bitmap bitmap, int i11, Map<IconItem, Integer> map, MutableLiveData<Boolean> mutableLiveData13, FolderEvent folderEvent) {
        gi.k.m(mutableLiveData, ParserConstants.ATTR_COLOR);
        gi.k.m(mutableLiveData2, ParserConstants.ATTR_ICON);
        gi.k.m(mutableLiveData3, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        gi.k.m(mutableLiveData4, "contrastWord");
        gi.k.m(mutableLiveData5, "badgeCount");
        gi.k.m(mutableLiveData6, "badgeType");
        gi.k.m(mutableLiveData7, "style");
        gi.k.m(mutableLiveData8, "supplier");
        gi.k.m(mutableLiveData9, "iconState");
        gi.k.m(mutableLiveData10, "drag");
        gi.k.m(mutableLiveData11, "multiSelectMode");
        gi.k.m(mutableLiveData12, "showMinusButton");
        gi.k.m(map, "children");
        gi.k.m(mutableLiveData13, TaskbarConstants.PLAYER_IS_LOCKED);
        gi.k.m(folderEvent, "folderEvent");
        this.f6266id = i6;
        this.color = mutableLiveData;
        this.options = i10;
        this.icon = mutableLiveData2;
        this.label = mutableLiveData3;
        this.contrastWord = mutableLiveData4;
        this.badgeCount = mutableLiveData5;
        this.badgeType = mutableLiveData6;
        this.style = mutableLiveData7;
        this.supplier = mutableLiveData8;
        this.iconState = mutableLiveData9;
        this.drag = mutableLiveData10;
        this.multiSelectMode = mutableLiveData11;
        this.showMinusButton = mutableLiveData12;
        this.iconBySoftwareConfig = bitmap;
        this.profileId = i11;
        this.children = map;
        this.isLocked = mutableLiveData13;
        this.folderEvent = folderEvent;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ FolderItem copy$default(FolderItem folderItem, int i6, MutableLiveData mutableLiveData, int i10, MutableLiveData mutableLiveData2, MutableLiveData mutableLiveData3, MutableLiveData mutableLiveData4, MutableLiveData mutableLiveData5, MutableLiveData mutableLiveData6, MutableLiveData mutableLiveData7, MutableLiveData mutableLiveData8, MutableLiveData mutableLiveData9, MutableLiveData mutableLiveData10, MutableLiveData mutableLiveData11, MutableLiveData mutableLiveData12, Bitmap bitmap, int i11, Map map, MutableLiveData mutableLiveData13, FolderEvent folderEvent, int i12, Object obj) {
        return folderItem.copy((i12 & 1) != 0 ? folderItem.getId() : i6, (i12 & 2) != 0 ? folderItem.color : mutableLiveData, (i12 & 4) != 0 ? folderItem.options : i10, (i12 & 8) != 0 ? folderItem.getIcon() : mutableLiveData2, (i12 & 16) != 0 ? folderItem.getLabel() : mutableLiveData3, (i12 & 32) != 0 ? folderItem.getContrastWord() : mutableLiveData4, (i12 & 64) != 0 ? folderItem.getBadgeCount() : mutableLiveData5, (i12 & 128) != 0 ? folderItem.getBadgeType() : mutableLiveData6, (i12 & 256) != 0 ? folderItem.getStyle() : mutableLiveData7, (i12 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? folderItem.getSupplier() : mutableLiveData8, (i12 & 1024) != 0 ? folderItem.getIconState() : mutableLiveData9, (i12 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? folderItem.getDrag() : mutableLiveData10, (i12 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? folderItem.getMultiSelectMode() : mutableLiveData11, (i12 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? folderItem.getShowMinusButton() : mutableLiveData12, (i12 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? folderItem.getIconBySoftwareConfig() : bitmap, (i12 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? folderItem.profileId : i11, (i12 & AppTransitionParams.TransitionParams.FLAG_WIDGET) != 0 ? folderItem.children : map, (i12 & AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND) != 0 ? folderItem.isLocked : mutableLiveData13, (i12 & 262144) != 0 ? folderItem.folderEvent : folderEvent);
    }

    public final int component1() {
        return getId();
    }

    public final MutableLiveData<h> component10() {
        return getSupplier();
    }

    public final MutableLiveData<IconState> component11() {
        return getIconState();
    }

    public final MutableLiveData<Boolean> component12() {
        return getDrag();
    }

    public final MutableLiveData<MultiSelectMode> component13() {
        return getMultiSelectMode();
    }

    public final MutableLiveData<Boolean> component14() {
        return getShowMinusButton();
    }

    public final Bitmap component15() {
        return getIconBySoftwareConfig();
    }

    public final int component16() {
        return this.profileId;
    }

    public final Map<IconItem, Integer> component17() {
        return this.children;
    }

    public final MutableLiveData<Boolean> component18() {
        return this.isLocked;
    }

    public final FolderEvent component19() {
        return this.folderEvent;
    }

    public final MutableLiveData<Integer> component2() {
        return this.color;
    }

    public final int component3() {
        return this.options;
    }

    public final MutableLiveData<Drawable> component4() {
        return getIcon();
    }

    public final MutableLiveData<CharSequence> component5() {
        return getLabel();
    }

    public final MutableLiveData<CharSequence> component6() {
        return getContrastWord();
    }

    public final MutableLiveData<Integer> component7() {
        return getBadgeCount();
    }

    public final MutableLiveData<BadgeType> component8() {
        return getBadgeType();
    }

    public final MutableLiveData<IconStyle> component9() {
        return getStyle();
    }

    public final FolderItem copy(int i6, MutableLiveData<Integer> mutableLiveData, int i10, MutableLiveData<Drawable> mutableLiveData2, MutableLiveData<CharSequence> mutableLiveData3, MutableLiveData<CharSequence> mutableLiveData4, MutableLiveData<Integer> mutableLiveData5, MutableLiveData<BadgeType> mutableLiveData6, MutableLiveData<IconStyle> mutableLiveData7, MutableLiveData<h> mutableLiveData8, MutableLiveData<IconState> mutableLiveData9, MutableLiveData<Boolean> mutableLiveData10, MutableLiveData<MultiSelectMode> mutableLiveData11, MutableLiveData<Boolean> mutableLiveData12, Bitmap bitmap, int i11, Map<IconItem, Integer> map, MutableLiveData<Boolean> mutableLiveData13, FolderEvent folderEvent) {
        gi.k.m(mutableLiveData, ParserConstants.ATTR_COLOR);
        gi.k.m(mutableLiveData2, ParserConstants.ATTR_ICON);
        gi.k.m(mutableLiveData3, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        gi.k.m(mutableLiveData4, "contrastWord");
        gi.k.m(mutableLiveData5, "badgeCount");
        gi.k.m(mutableLiveData6, "badgeType");
        gi.k.m(mutableLiveData7, "style");
        gi.k.m(mutableLiveData8, "supplier");
        gi.k.m(mutableLiveData9, "iconState");
        gi.k.m(mutableLiveData10, "drag");
        gi.k.m(mutableLiveData11, "multiSelectMode");
        gi.k.m(mutableLiveData12, "showMinusButton");
        gi.k.m(map, "children");
        gi.k.m(mutableLiveData13, TaskbarConstants.PLAYER_IS_LOCKED);
        gi.k.m(folderEvent, "folderEvent");
        return new FolderItem(i6, mutableLiveData, i10, mutableLiveData2, mutableLiveData3, mutableLiveData4, mutableLiveData5, mutableLiveData6, mutableLiveData7, mutableLiveData8, mutableLiveData9, mutableLiveData10, mutableLiveData11, mutableLiveData12, bitmap, i11, map, mutableLiveData13, folderEvent);
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public IconItem copyDeep() {
        return IconItem.DefaultImpls.copyDeep(this);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof FolderItem)) {
            return false;
        }
        FolderItem folderItem = (FolderItem) obj;
        return getId() == folderItem.getId() && gi.k.d(this.color, folderItem.color) && this.options == folderItem.options && gi.k.d(getIcon(), folderItem.getIcon()) && gi.k.d(getLabel(), folderItem.getLabel()) && gi.k.d(getContrastWord(), folderItem.getContrastWord()) && gi.k.d(getBadgeCount(), folderItem.getBadgeCount()) && gi.k.d(getBadgeType(), folderItem.getBadgeType()) && gi.k.d(getStyle(), folderItem.getStyle()) && gi.k.d(getSupplier(), folderItem.getSupplier()) && gi.k.d(getIconState(), folderItem.getIconState()) && gi.k.d(getDrag(), folderItem.getDrag()) && gi.k.d(getMultiSelectMode(), folderItem.getMultiSelectMode()) && gi.k.d(getShowMinusButton(), folderItem.getShowMinusButton()) && gi.k.d(getIconBySoftwareConfig(), folderItem.getIconBySoftwareConfig()) && this.profileId == folderItem.profileId && gi.k.d(this.children, folderItem.children) && gi.k.d(this.isLocked, folderItem.isLocked) && gi.k.d(this.folderEvent, folderItem.folderEvent);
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

    public final Map<IconItem, Integer> getChildren() {
        return this.children;
    }

    public final MutableLiveData<Integer> getColor() {
        return this.color;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<CharSequence> getContrastWord() {
        return this.contrastWord;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<Boolean> getDrag() {
        return this.drag;
    }

    public final FolderEvent getFolderEvent() {
        return this.folderEvent;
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
        return this.f6266id;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<CharSequence> getLabel() {
        return this.label;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public MutableLiveData<MultiSelectMode> getMultiSelectMode() {
        return this.multiSelectMode;
    }

    public final int getOptions() {
        return this.options;
    }

    public final int getProfileId() {
        return this.profileId;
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

    public final boolean getUseCustomColor() {
        return (this.options & 8) != 0;
    }

    public int hashCode() {
        return this.folderEvent.hashCode() + ((this.isLocked.hashCode() + ((this.children.hashCode() + i4.e.e(this.profileId, (((getShowMinusButton().hashCode() + ((getMultiSelectMode().hashCode() + ((getDrag().hashCode() + ((getIconState().hashCode() + ((getSupplier().hashCode() + ((getStyle().hashCode() + ((getBadgeType().hashCode() + ((getBadgeCount().hashCode() + ((getContrastWord().hashCode() + ((getLabel().hashCode() + ((getIcon().hashCode() + i4.e.e(this.options, (this.color.hashCode() + (Integer.hashCode(getId()) * 31)) * 31, 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31) + (getIconBySoftwareConfig() == null ? 0 : getIconBySoftwareConfig().hashCode())) * 31, 31)) * 31)) * 31);
    }

    public final MutableLiveData<Boolean> isLocked() {
        return this.isLocked;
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

    public final void setFolderEvent(FolderEvent folderEvent) {
        gi.k.m(folderEvent, "<set-?>");
        this.folderEvent = folderEvent;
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

    public final void setLocked(MutableLiveData<Boolean> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.isLocked = mutableLiveData;
    }

    @Override // com.honeyspace.sdk.source.entity.IconItem
    public void setMultiSelectMode(MutableLiveData<MultiSelectMode> mutableLiveData) {
        gi.k.m(mutableLiveData, "<set-?>");
        this.multiSelectMode = mutableLiveData;
    }

    public final void setOptions(int i6) {
        this.options = i6;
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
        int id2 = getId();
        CharSequence value = getLabel().getValue();
        return "id:" + id2 + " label:" + ((Object) value) + " badgeCount:" + getBadgeCount().getValue() + "  drag:" + getDrag().getValue() + " iconState:" + getIconState().getValue() + " color:" + this.color.getValue() + " locked:" + this.isLocked.getValue();
    }

    public static final class RemoveItem {

        /* JADX INFO: renamed from: id, reason: collision with root package name */
        private final int f6267id;
        private final boolean removeDb;

        public RemoveItem(int i6, boolean z2) {
            this.f6267id = i6;
            this.removeDb = z2;
        }

        public static /* synthetic */ RemoveItem copy$default(RemoveItem removeItem, int i6, boolean z2, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = removeItem.f6267id;
            }
            if ((i10 & 2) != 0) {
                z2 = removeItem.removeDb;
            }
            return removeItem.copy(i6, z2);
        }

        public final int component1() {
            return this.f6267id;
        }

        public final boolean component2() {
            return this.removeDb;
        }

        public final RemoveItem copy(int i6, boolean z2) {
            return new RemoveItem(i6, z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof RemoveItem)) {
                return false;
            }
            RemoveItem removeItem = (RemoveItem) obj;
            return this.f6267id == removeItem.f6267id && this.removeDb == removeItem.removeDb;
        }

        public final int getId() {
            return this.f6267id;
        }

        public final boolean getRemoveDb() {
            return this.removeDb;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v3, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2, types: [int] */
        /* JADX WARN: Type inference failed for: r1v3 */
        /* JADX WARN: Type inference failed for: r1v4 */
        public int hashCode() {
            int iHashCode = Integer.hashCode(this.f6267id) * 31;
            boolean z2 = this.removeDb;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return iHashCode + r10;
        }

        public String toString() {
            return "RemoveItem(id=" + this.f6267id + ", removeDb=" + this.removeDb + ")";
        }

        public /* synthetic */ RemoveItem(int i6, boolean z2, int i10, f fVar) {
            this(i6, (i10 & 2) != 0 ? false : z2);
        }
    }

    public static final class AddItemToLastRank {
        private final boolean byDrop;
        private final boolean fromPicker;
        private final BaseItem iconItem;
        private final boolean insertDb;
        private final boolean updateIcon;

        public AddItemToLastRank(BaseItem baseItem, boolean z2, boolean z3, boolean z9, boolean z10) {
            gi.k.m(baseItem, "iconItem");
            this.iconItem = baseItem;
            this.updateIcon = z2;
            this.insertDb = z3;
            this.byDrop = z9;
            this.fromPicker = z10;
        }

        public static /* synthetic */ AddItemToLastRank copy$default(AddItemToLastRank addItemToLastRank, BaseItem baseItem, boolean z2, boolean z3, boolean z9, boolean z10, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                baseItem = addItemToLastRank.iconItem;
            }
            if ((i6 & 2) != 0) {
                z2 = addItemToLastRank.updateIcon;
            }
            boolean z11 = z2;
            if ((i6 & 4) != 0) {
                z3 = addItemToLastRank.insertDb;
            }
            boolean z12 = z3;
            if ((i6 & 8) != 0) {
                z9 = addItemToLastRank.byDrop;
            }
            boolean z13 = z9;
            if ((i6 & 16) != 0) {
                z10 = addItemToLastRank.fromPicker;
            }
            return addItemToLastRank.copy(baseItem, z11, z12, z13, z10);
        }

        public final BaseItem component1() {
            return this.iconItem;
        }

        public final boolean component2() {
            return this.updateIcon;
        }

        public final boolean component3() {
            return this.insertDb;
        }

        public final boolean component4() {
            return this.byDrop;
        }

        public final boolean component5() {
            return this.fromPicker;
        }

        public final AddItemToLastRank copy(BaseItem baseItem, boolean z2, boolean z3, boolean z9, boolean z10) {
            gi.k.m(baseItem, "iconItem");
            return new AddItemToLastRank(baseItem, z2, z3, z9, z10);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof AddItemToLastRank)) {
                return false;
            }
            AddItemToLastRank addItemToLastRank = (AddItemToLastRank) obj;
            return gi.k.d(this.iconItem, addItemToLastRank.iconItem) && this.updateIcon == addItemToLastRank.updateIcon && this.insertDb == addItemToLastRank.insertDb && this.byDrop == addItemToLastRank.byDrop && this.fromPicker == addItemToLastRank.fromPicker;
        }

        public final boolean getByDrop() {
            return this.byDrop;
        }

        public final boolean getFromPicker() {
            return this.fromPicker;
        }

        public final BaseItem getIconItem() {
            return this.iconItem;
        }

        public final boolean getInsertDb() {
            return this.insertDb;
        }

        public final boolean getUpdateIcon() {
            return this.updateIcon;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v3, types: [int] */
        /* JADX WARN: Type inference failed for: r0v5, types: [int] */
        /* JADX WARN: Type inference failed for: r0v7, types: [int] */
        /* JADX WARN: Type inference failed for: r0v9, types: [int] */
        /* JADX WARN: Type inference failed for: r1v1, types: [int] */
        /* JADX WARN: Type inference failed for: r1v10 */
        /* JADX WARN: Type inference failed for: r1v11 */
        /* JADX WARN: Type inference failed for: r1v3, types: [int] */
        /* JADX WARN: Type inference failed for: r1v5, types: [int] */
        /* JADX WARN: Type inference failed for: r1v6 */
        /* JADX WARN: Type inference failed for: r1v7 */
        /* JADX WARN: Type inference failed for: r1v8 */
        /* JADX WARN: Type inference failed for: r1v9 */
        /* JADX WARN: Type inference failed for: r2v0 */
        /* JADX WARN: Type inference failed for: r2v1, types: [int] */
        /* JADX WARN: Type inference failed for: r2v2 */
        public int hashCode() {
            int iHashCode = this.iconItem.hashCode() * 31;
            boolean z2 = this.updateIcon;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            int i6 = (iHashCode + r10) * 31;
            boolean z3 = this.insertDb;
            ?? r11 = z3;
            if (z3) {
                r11 = 1;
            }
            int i10 = (i6 + r11) * 31;
            boolean z9 = this.byDrop;
            ?? r12 = z9;
            if (z9) {
                r12 = 1;
            }
            int i11 = (i10 + r12) * 31;
            boolean z10 = this.fromPicker;
            return i11 + (z10 ? 1 : z10);
        }

        public String toString() {
            BaseItem baseItem = this.iconItem;
            boolean z2 = this.updateIcon;
            boolean z3 = this.insertDb;
            boolean z9 = this.byDrop;
            boolean z10 = this.fromPicker;
            StringBuilder sb2 = new StringBuilder("AddItemToLastRank(iconItem=");
            sb2.append(baseItem);
            sb2.append(", updateIcon=");
            sb2.append(z2);
            sb2.append(", insertDb=");
            i4.e.v(sb2, z3, ", byDrop=", z9, ", fromPicker=");
            return com.honeyspace.ui.common.parser.a.n(sb2, z10, ")");
        }

        public /* synthetic */ AddItemToLastRank(BaseItem baseItem, boolean z2, boolean z3, boolean z9, boolean z10, int i6, f fVar) {
            this(baseItem, z2, (i6 & 4) != 0 ? false : z3, (i6 & 8) != 0 ? false : z9, (i6 & 16) != 0 ? false : z10);
        }
    }

    public /* synthetic */ FolderItem(int i6, MutableLiveData mutableLiveData, int i10, MutableLiveData mutableLiveData2, MutableLiveData mutableLiveData3, MutableLiveData mutableLiveData4, MutableLiveData mutableLiveData5, MutableLiveData mutableLiveData6, MutableLiveData mutableLiveData7, MutableLiveData mutableLiveData8, MutableLiveData mutableLiveData9, MutableLiveData mutableLiveData10, MutableLiveData mutableLiveData11, MutableLiveData mutableLiveData12, Bitmap bitmap, int i11, Map map, MutableLiveData mutableLiveData13, FolderEvent folderEvent, int i12, f fVar) {
        this(i6, mutableLiveData, (i12 & 4) != 0 ? 0 : i10, mutableLiveData2, mutableLiveData3, (i12 & 32) != 0 ? new MutableLiveData("") : mutableLiveData4, mutableLiveData5, (i12 & 128) != 0 ? new MutableLiveData(BadgeType.NUMBER) : mutableLiveData6, mutableLiveData7, (i12 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? new MutableLiveData(null) : mutableLiveData8, (i12 & 1024) != 0 ? new MutableLiveData(IconState.NONE) : mutableLiveData9, (i12 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? new MutableLiveData(Boolean.FALSE) : mutableLiveData10, (i12 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? new MutableLiveData(new MultiSelectMode(false, false)) : mutableLiveData11, (i12 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? new MutableLiveData(Boolean.FALSE) : mutableLiveData12, (i12 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? null : bitmap, i11, (65536 & i12) != 0 ? new LinkedHashMap() : map, (131072 & i12) != 0 ? new MutableLiveData(Boolean.FALSE) : mutableLiveData13, (i12 & 262144) != 0 ? new FolderEvent(null, null, null, null, null, null, null, null, null, 511, null) : folderEvent);
    }
}
