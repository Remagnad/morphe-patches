package com.honeyspace.ui.common.iconview;

import android.content.Context;
import android.content.pm.PackageInstaller;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Process;
import android.os.UserHandle;
import android.support.v4.media.e;
import android.view.View;
import androidx.fragment.app.y;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PackageKey;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.InstallSessionHelper;
import com.honeyspace.ui.common.R;
import gi.k;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import mm.f;

/* JADX INFO: loaded from: classes2.dex */
public final class PairAppsIconSupplier implements IconSupplier, LogTag {
    public static final Companion Companion = new Companion(null);
    private static final float OFFSET_RATIO = 0.01f;
    private static final float QUALITY_ICON_RATIO = 1.25f;
    private static final String UNDEFINED_LABEL = "-";
    private final Context context;
    private final List<Drawable> decoratedIcons;
    private Drawable icon;
    private IconSource iconSource;
    private List<? extends f> iconsWithComponents;
    private final int layoutType;
    private final Map<LiveIconSupplier.LiveIconKey, String> liveIconInfo;
    private final mm.d openThemeDataSource$delegate;
    private PairAppsItem pairAppsItem;
    private int requireIconSize;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final Bitmap copyWithConfig(Bitmap bitmap, Bitmap.Config config) {
            if (bitmap.getConfig().ordinal() == config.ordinal()) {
                return bitmap;
            }
            Bitmap bitmapCopy = bitmap.copy(config, config != Bitmap.Config.HARDWARE);
            k.l(bitmapCopy, "{\n                copy(t…g.HARDWARE)\n            }");
            return bitmapCopy;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final IconAndLabel getDefaultIcon(IconSource iconSource) {
            return new IconAndLabel(iconSource.getDefaultIcon(), PairAppsIconSupplier.UNDEFINED_LABEL);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final List<f> getIconsWithComponents(Context context, PairAppsItem pairAppsItem, IconSource iconSource) {
            return (List) BuildersKt__BuildersKt.runBlocking$default(null, new PairAppsIconSupplier$Companion$getIconsWithComponents$1(pairAppsItem, iconSource, context, null), 1, null);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final PackageInstaller.SessionInfo getSessionInfo(InstallSessionHelper installSessionHelper, String str) {
            if (str == null) {
                return null;
            }
            HashMap<PackageKey, PackageInstaller.SessionInfo> activeSessions = installSessionHelper.getActiveSessions();
            UserHandle userHandleMyUserHandle = Process.myUserHandle();
            k.l(userHandleMyUserHandle, "myUserHandle()");
            return activeSessions.get(new PackageKey(str, userHandleMyUserHandle));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void updateChildrenInfo(PairAppsItem pairAppsItem, PairAppsItem.PairAppChildren pairAppChildren, String str) {
            int iIndexOf = pairAppsItem.getChildren().indexOf(pairAppChildren);
            if (iIndexOf < -1 || iIndexOf > pairAppsItem.getChildren().size()) {
                return;
            }
            pairAppsItem.getChildren().set(iIndexOf, new PairAppsItem.PairAppChildren(pairAppChildren.getComponentKey(), str));
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class LayoutType {
        public static final LayoutType HORIZONTAL = new HORIZONTAL("HORIZONTAL", 0);
        public static final LayoutType VERTICAL = new VERTICAL("VERTICAL", 1);
        public static final LayoutType TRIPLE_LEFT = new TRIPLE_LEFT("TRIPLE_LEFT", 2);
        public static final LayoutType TRIPLE_TOP = new TRIPLE_TOP("TRIPLE_TOP", 3);
        public static final LayoutType TRIPLE_RIGHT = new TRIPLE_RIGHT("TRIPLE_RIGHT", 4);
        public static final LayoutType TRIPLE_BOTTOM = new TRIPLE_BOTTOM("TRIPLE_BOTTOM", 5);
        private static final /* synthetic */ LayoutType[] $VALUES = $values();

        public static final class HORIZONTAL extends LayoutType {
            public HORIZONTAL(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public void drawIcons(Canvas canvas, PositionInfo positionInfo, List<? extends Drawable> list) {
                k.m(canvas, "canvas");
                k.m(positionInfo, SALoggingUtils.SA_POSITION);
                k.m(list, "icons");
                drawChild(canvas, list.get(0), positionInfo.getStartMargin(), (positionInfo.getParentIconSize() - positionInfo.getChildIconSize()) / 2.0f, (int) positionInfo.getChildIconSize());
                drawChild(canvas, list.get(1), positionInfo.getCenterArea() + positionInfo.getChildIconSize() + positionInfo.getStartMargin(), (positionInfo.getParentIconSize() - positionInfo.getChildIconSize()) / 2.0f, (int) positionInfo.getChildIconSize());
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public int getBackgroundId(boolean z2) {
                return z2 ? R.drawable.app_pair_dockside_right_adaptive : R.drawable.app_pair2_theme_dockside_right;
            }
        }

        public static final class TRIPLE_BOTTOM extends LayoutType {
            public TRIPLE_BOTTOM(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public void drawIcons(Canvas canvas, PositionInfo positionInfo, List<? extends Drawable> list) {
                k.m(canvas, "canvas");
                k.m(positionInfo, SALoggingUtils.SA_POSITION);
                k.m(list, "icons");
                float f10 = 2;
                drawChild(canvas, list.get(0), positionInfo.getCenterMargin() + positionInfo.getChildIconSize() + positionInfo.getCenterArea(), (positionInfo.getStartMargin() * f10) + positionInfo.getChildIconSize(), (int) positionInfo.getChildIconSize());
                drawChild(canvas, list.get(1), (positionInfo.getParentIconSize() - positionInfo.getChildIconSize()) / 2.0f, positionInfo.getStartMargin(), (int) positionInfo.getChildIconSize());
                drawChild(canvas, list.get(2), positionInfo.getCenterArea(), (positionInfo.getStartMargin() * f10) + positionInfo.getChildIconSize(), (int) positionInfo.getChildIconSize());
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public int getBackgroundId(boolean z2) {
                return z2 ? R.drawable.app_triple_dockside_bottom_adaptive : R.drawable.app_pair3_theme_dockside_bottom;
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public int getChildIconCount() {
                return 3;
            }
        }

        public static final class TRIPLE_LEFT extends LayoutType {
            public TRIPLE_LEFT(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public void drawIcons(Canvas canvas, PositionInfo positionInfo, List<? extends Drawable> list) {
                k.m(canvas, "canvas");
                k.m(positionInfo, SALoggingUtils.SA_POSITION);
                k.m(list, "icons");
                drawChild(canvas, list.get(0), positionInfo.getCenterArea(), positionInfo.getCenterMargin() + positionInfo.getChildIconSize() + positionInfo.getCenterArea(), (int) positionInfo.getChildIconSize());
                drawChild(canvas, list.get(1), positionInfo.getStartMargin() + positionInfo.getChildIconSize() + positionInfo.getCenterArea(), (positionInfo.getParentIconSize() - positionInfo.getChildIconSize()) / 2.0f, (int) positionInfo.getChildIconSize());
                drawChild(canvas, list.get(2), positionInfo.getCenterArea(), positionInfo.getCenterArea(), (int) positionInfo.getChildIconSize());
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public int getBackgroundId(boolean z2) {
                return z2 ? R.drawable.app_triple_dockside_left_adaptive : R.drawable.app_pair3_theme_dockside_left;
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public int getChildIconCount() {
                return 3;
            }
        }

        public static final class TRIPLE_RIGHT extends LayoutType {
            public TRIPLE_RIGHT(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public void drawIcons(Canvas canvas, PositionInfo positionInfo, List<? extends Drawable> list) {
                k.m(canvas, "canvas");
                k.m(positionInfo, SALoggingUtils.SA_POSITION);
                k.m(list, "icons");
                float f10 = 2;
                drawChild(canvas, list.get(0), (positionInfo.getStartMargin() * f10) + positionInfo.getChildIconSize(), positionInfo.getCenterArea(), (int) positionInfo.getChildIconSize());
                drawChild(canvas, list.get(1), positionInfo.getStartMargin(), (positionInfo.getParentIconSize() - positionInfo.getChildIconSize()) / 2.0f, (int) positionInfo.getChildIconSize());
                drawChild(canvas, list.get(2), (positionInfo.getStartMargin() * f10) + positionInfo.getChildIconSize(), positionInfo.getCenterMargin() + positionInfo.getChildIconSize() + positionInfo.getCenterArea(), (int) positionInfo.getChildIconSize());
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public int getBackgroundId(boolean z2) {
                return z2 ? R.drawable.app_triple_dockside_right_adaptive : R.drawable.app_pair3_theme_dockside_right;
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public int getChildIconCount() {
                return 3;
            }
        }

        public static final class TRIPLE_TOP extends LayoutType {
            public TRIPLE_TOP(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public void drawIcons(Canvas canvas, PositionInfo positionInfo, List<? extends Drawable> list) {
                k.m(canvas, "canvas");
                k.m(positionInfo, SALoggingUtils.SA_POSITION);
                k.m(list, "icons");
                drawChild(canvas, list.get(0), positionInfo.getCenterArea(), positionInfo.getCenterArea(), (int) positionInfo.getChildIconSize());
                drawChild(canvas, list.get(1), (positionInfo.getParentIconSize() - positionInfo.getChildIconSize()) / 2.0f, positionInfo.getStartMargin() + positionInfo.getChildIconSize() + positionInfo.getCenterArea(), (int) positionInfo.getChildIconSize());
                drawChild(canvas, list.get(2), positionInfo.getCenterMargin() + positionInfo.getChildIconSize() + positionInfo.getCenterArea(), positionInfo.getCenterArea(), (int) positionInfo.getChildIconSize());
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public int getBackgroundId(boolean z2) {
                return z2 ? R.drawable.app_triple_dockside_top_adaptive : R.drawable.app_pair3_theme_dockside_top;
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public int getChildIconCount() {
                return 3;
            }
        }

        public static final class VERTICAL extends LayoutType {
            public VERTICAL(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public void drawIcons(Canvas canvas, PositionInfo positionInfo, List<? extends Drawable> list) {
                k.m(canvas, "canvas");
                k.m(positionInfo, SALoggingUtils.SA_POSITION);
                k.m(list, "icons");
                drawChild(canvas, list.get(0), (positionInfo.getParentIconSize() - positionInfo.getChildIconSize()) / 2.0f, positionInfo.getStartMargin(), (int) positionInfo.getChildIconSize());
                drawChild(canvas, list.get(1), (positionInfo.getParentIconSize() - positionInfo.getChildIconSize()) / 2.0f, positionInfo.getCenterArea() + positionInfo.getChildIconSize() + positionInfo.getStartMargin(), (int) positionInfo.getChildIconSize());
            }

            @Override // com.honeyspace.ui.common.iconview.PairAppsIconSupplier.LayoutType
            public int getBackgroundId(boolean z2) {
                return z2 ? R.drawable.app_pair_dockside_top_adaptive : R.drawable.app_pair2_theme_dockside_top;
            }
        }

        private static final /* synthetic */ LayoutType[] $values() {
            return new LayoutType[]{HORIZONTAL, VERTICAL, TRIPLE_LEFT, TRIPLE_TOP, TRIPLE_RIGHT, TRIPLE_BOTTOM};
        }

        public /* synthetic */ LayoutType(String str, int i6, kotlin.jvm.internal.f fVar) {
            this(str, i6);
        }

        public static LayoutType valueOf(String str) {
            return (LayoutType) Enum.valueOf(LayoutType.class, str);
        }

        public static LayoutType[] values() {
            return (LayoutType[]) $VALUES.clone();
        }

        public final void drawChild(Canvas canvas, Drawable drawable, float f10, float f11, int i6) {
            k.m(canvas, "canvas");
            if (drawable == null) {
                return;
            }
            if (drawable instanceof BitmapDrawable) {
                BitmapDrawable bitmapDrawable = (BitmapDrawable) drawable;
                bitmapDrawable.setFilterBitmap(true);
                bitmapDrawable.setAntiAlias(true);
            }
            canvas.save();
            canvas.translate(f10, f11);
            drawable.setBounds(0, 0, i6, i6);
            drawable.draw(canvas);
            canvas.restore();
        }

        public abstract void drawIcons(Canvas canvas, PositionInfo positionInfo, List<? extends Drawable> list);

        public abstract int getBackgroundId(boolean z2);

        public int getChildIconCount() {
            return 2;
        }

        private LayoutType(String str, int i6) {
            super(str, i6);
        }
    }

    public static final class PositionInfo {
        private final float centerArea;
        private final float centerMargin;
        private final float childIconSize;
        private final int parentIconSize;
        private final float startMargin;

        public PositionInfo(int i6, float f10, float f11, float f12, float f13) {
            this.parentIconSize = i6;
            this.childIconSize = f10;
            this.centerArea = f11;
            this.centerMargin = f12;
            this.startMargin = f13;
        }

        public static /* synthetic */ PositionInfo copy$default(PositionInfo positionInfo, int i6, float f10, float f11, float f12, float f13, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = positionInfo.parentIconSize;
            }
            if ((i10 & 2) != 0) {
                f10 = positionInfo.childIconSize;
            }
            float f14 = f10;
            if ((i10 & 4) != 0) {
                f11 = positionInfo.centerArea;
            }
            float f15 = f11;
            if ((i10 & 8) != 0) {
                f12 = positionInfo.centerMargin;
            }
            float f16 = f12;
            if ((i10 & 16) != 0) {
                f13 = positionInfo.startMargin;
            }
            return positionInfo.copy(i6, f14, f15, f16, f13);
        }

        public final int component1() {
            return this.parentIconSize;
        }

        public final float component2() {
            return this.childIconSize;
        }

        public final float component3() {
            return this.centerArea;
        }

        public final float component4() {
            return this.centerMargin;
        }

        public final float component5() {
            return this.startMargin;
        }

        public final PositionInfo copy(int i6, float f10, float f11, float f12, float f13) {
            return new PositionInfo(i6, f10, f11, f12, f13);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof PositionInfo)) {
                return false;
            }
            PositionInfo positionInfo = (PositionInfo) obj;
            return this.parentIconSize == positionInfo.parentIconSize && Float.compare(this.childIconSize, positionInfo.childIconSize) == 0 && Float.compare(this.centerArea, positionInfo.centerArea) == 0 && Float.compare(this.centerMargin, positionInfo.centerMargin) == 0 && Float.compare(this.startMargin, positionInfo.startMargin) == 0;
        }

        public final float getCenterArea() {
            return this.centerArea;
        }

        public final float getCenterMargin() {
            return this.centerMargin;
        }

        public final float getChildIconSize() {
            return this.childIconSize;
        }

        public final int getParentIconSize() {
            return this.parentIconSize;
        }

        public final float getStartMargin() {
            return this.startMargin;
        }

        public int hashCode() {
            return Float.hashCode(this.startMargin) + e.g(this.centerMargin, e.g(this.centerArea, e.g(this.childIconSize, Integer.hashCode(this.parentIconSize) * 31, 31), 31), 31);
        }

        public String toString() {
            int i6 = this.parentIconSize;
            float f10 = this.childIconSize;
            float f11 = this.centerArea;
            float f12 = this.centerMargin;
            float f13 = this.startMargin;
            StringBuilder sb2 = new StringBuilder("PositionInfo(parentIconSize=");
            sb2.append(i6);
            sb2.append(", childIconSize=");
            sb2.append(f10);
            sb2.append(", centerArea=");
            e.z(sb2, f11, ", centerMargin=", f12, ", startMargin=");
            sb2.append(f13);
            sb2.append(")");
            return sb2.toString();
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[LayoutType.values().length];
            try {
                iArr[LayoutType.HORIZONTAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[LayoutType.VERTICAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[LayoutType.TRIPLE_LEFT.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[LayoutType.TRIPLE_TOP.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[LayoutType.TRIPLE_RIGHT.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[LayoutType.TRIPLE_BOTTOM.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public PairAppsIconSupplier(Context context, int i6, List<? extends f> list, int i10) {
        k.m(context, "context");
        k.m(list, "iconsWithComponents");
        this.context = context;
        this.layoutType = i6;
        this.iconsWithComponents = list;
        this.requireIconSize = i10;
        this.tag = "PairAppsIconSupplier";
        this.decoratedIcons = new ArrayList();
        this.liveIconInfo = new LinkedHashMap();
        this.openThemeDataSource$delegate = k.G(new PairAppsIconSupplier$openThemeDataSource$2(this));
        this.icon = createIcon();
    }

    private final Drawable createIcon() {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(getIconSize(), getIconSize(), Bitmap.Config.ARGB_8888);
        this.decoratedIcons.clear();
        for (f fVar : this.iconsWithComponents) {
            List<Drawable> list = this.decoratedIcons;
            AppShortcutBadge appShortcutBadgeCreate = AppShortcutBadgeCreator.INSTANCE.create(this.context, (ComponentKey) fVar.f17966e);
            Object obj = fVar.f17967h;
            list.add((appShortcutBadgeCreate == null || getIconSize() <= 0) ? (Drawable) obj : appShortcutBadgeCreate.get((Drawable) obj, getIconSize()));
        }
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawBackground(canvas);
        LayoutType layoutType = getLayoutType();
        if (layoutType.getChildIconCount() != this.decoratedIcons.size()) {
            LogTagBuildersKt.info(this, "Invalid request. not match with layout type child count: " + layoutType + ", " + this.decoratedIcons.size());
        } else {
            layoutType.drawIcons(canvas, getPositionInfo(), this.decoratedIcons);
        }
        return new BitmapDrawable(this.context.getResources(), bitmapCreateBitmap);
    }

    private final void drawBackground(Canvas canvas) {
        Drawable drawable = this.context.getResources().getDrawable(getLayoutType().getBackgroundId(getOpenThemeDataSource().isDefaultIconTheme()), null);
        if (getOpenThemeDataSource().isDefaultIconTheme()) {
            drawable = this.context.getPackageManager().semGetDrawableForIconTray(drawable, 1);
        }
        if (drawable instanceof AdaptiveIconDrawable) {
            int iconSize = (int) (getIconSize() * 0.01f);
            drawable.setBounds(iconSize, iconSize, getIconSize() - iconSize, getIconSize() - iconSize);
        } else {
            drawable.setBounds(0, 0, getIconSize(), getIconSize());
        }
        if (drawable instanceof BitmapDrawable) {
            BitmapDrawable bitmapDrawable = (BitmapDrawable) drawable;
            bitmapDrawable.setFilterBitmap(true);
            bitmapDrawable.setAntiAlias(true);
        }
        drawable.draw(canvas);
    }

    private final float getFractionBasedIcon(int i6) {
        return this.context.getResources().getFraction(i6, getIconSize(), 1);
    }

    private final int getIconSize() {
        return (int) (this.requireIconSize * QUALITY_ICON_RATIO);
    }

    private final LayoutType getLayoutType() {
        for (LayoutType layoutType : LayoutType.values()) {
            if (this.layoutType == layoutType.ordinal()) {
                return layoutType;
            }
        }
        return LayoutType.VERTICAL;
    }

    private final OpenThemeDataSource getOpenThemeDataSource() {
        return (OpenThemeDataSource) this.openThemeDataSource$delegate.getValue();
    }

    private final PositionInfo getPositionInfo() {
        switch (WhenMappings.$EnumSwitchMapping$0[getLayoutType().ordinal()]) {
            case 1:
            case 2:
                return new PositionInfo(getIconSize(), getFractionBasedIcon(R.fraction.pair_app_icon_size), getFractionBasedIcon(R.fraction.pair_app_icon_center_gap), 0.0f, getFractionBasedIcon(R.fraction.pair_app_icon_margin_start));
            case 3:
            case 4:
            case 5:
            case 6:
                return new PositionInfo(getIconSize(), getFractionBasedIcon(R.fraction.triple_app_icon_size), getFractionBasedIcon(R.fraction.triple_app_icon_gap), getFractionBasedIcon(R.fraction.triple_app_icon_center_margin), getFractionBasedIcon(R.fraction.triple_app_icon_margin_start));
            default:
                throw new y();
        }
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void clear() {
        IconSupplier.DefaultImpls.clear(this);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIcon(IconItem iconItem) {
        IconSupplier.DefaultImpls.updateIcon(this, iconItem);
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIconSize(int i6) {
        this.requireIconSize = i6;
        updateIcon();
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier, x0.h
    public Drawable get() {
        PairAppsItem pairAppsItem = this.pairAppsItem;
        if (pairAppsItem != null && (!this.liveIconInfo.isEmpty()) && this.iconSource != null) {
            LocalDateTime localDateTimeNow = LocalDateTime.now();
            boolean z2 = false;
            for (Map.Entry<LiveIconSupplier.LiveIconKey, String> entry : this.liveIconInfo.entrySet()) {
                if (!k.d(entry.getKey().getType().formatter().format(localDateTimeNow), entry.getValue())) {
                    z2 = true;
                }
            }
            if (z2) {
                Companion companion = Companion;
                Context context = this.context;
                IconSource iconSource = this.iconSource;
                if (iconSource == null) {
                    k.Z("iconSource");
                    throw null;
                }
                this.iconsWithComponents = companion.getIconsWithComponents(context, pairAppsItem, iconSource);
                this.icon = createIcon();
                for (Map.Entry<LiveIconSupplier.LiveIconKey, String> entry2 : this.liveIconInfo.entrySet()) {
                    Map<LiveIconSupplier.LiveIconKey, String> map = this.liveIconInfo;
                    LiveIconSupplier.LiveIconKey key = entry2.getKey();
                    String str = entry2.getKey().getType().formatter().format(localDateTimeNow);
                    k.l(str, "item.key.type.formatter().format(now)");
                    map.put(key, str);
                }
                LogTagBuildersKt.info(this, "icon updated due to Live icon changed");
            }
        }
        return this.icon;
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIcon() {
        PairAppsItem pairAppsItem = this.pairAppsItem;
        if (pairAppsItem != null) {
            Companion companion = Companion;
            Context context = this.context;
            IconSource iconSource = this.iconSource;
            if (iconSource == null) {
                k.Z("iconSource");
                throw null;
            }
            this.iconsWithComponents = companion.getIconsWithComponents(context, pairAppsItem, iconSource);
        }
        this.icon = createIcon();
    }

    public /* synthetic */ PairAppsIconSupplier(Context context, PairAppsItem pairAppsItem, IconSource iconSource, int i6, View view, int i10, kotlin.jvm.internal.f fVar) {
        this(context, pairAppsItem, iconSource, i6, (i10 & 16) != 0 ? null : view);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public PairAppsIconSupplier(Context context, PairAppsItem pairAppsItem, IconSource iconSource, int i6, View view) {
        this(context, pairAppsItem.getPairAppType(), Companion.getIconsWithComponents(context, pairAppsItem, iconSource), i6);
        k.m(context, "context");
        k.m(pairAppsItem, ParserConstants.TAG_ITEM);
        k.m(iconSource, "iconSource");
        this.pairAppsItem = pairAppsItem;
        this.iconSource = iconSource;
        if (view == null) {
            return;
        }
        for (PairAppsItem.PairAppChildren pairAppChildren : pairAppsItem.getChildren()) {
            LiveIconSupplier.Companion companion = LiveIconSupplier.Companion;
            if (((Boolean) companion.isAttachable().invoke(pairAppChildren.getComponentKey())).booleanValue()) {
                companion.attach(new AppItem(-1, new MutableLiveData(null), new MutableLiveData(null), null, new MutableLiveData(0), null, new MutableLiveData(new IconStyle(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null)), null, null, null, null, null, null, pairAppChildren.getComponentKey(), null, false, 0, 122792, null), view);
                LiveIconSupplier.LiveIconKey liveIconKeyCreateKey = companion.createKey(pairAppChildren.getComponentKey());
                if (liveIconKeyCreateKey != null) {
                    this.liveIconInfo.put(liveIconKeyCreateKey, "");
                }
            }
        }
    }
}
