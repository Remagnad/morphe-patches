package com.honeyspace.gesture.region;

import android.content.Context;
import android.graphics.Point;
import android.graphics.RectF;
import com.honeyspace.common.utils.NavigationSizeSource;
import com.honeyspace.gesture.entity.DeviceState;
import com.honeyspace.gesture.overlaywindow.OverlayWindow;
import com.honeyspace.gesture.repository.navigation.NavigationRepository;
import com.honeyspace.gesture.usecase.TaskChangerUseCase;
import com.honeyspace.gesture.utils.DeadZoneHole;
import com.honeyspace.sdk.NaviMode;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class GoogleTouchRegion extends AssistantTouchRegion implements TouchRegion {
    public static final float AMOUNT_INSENSITIVE_SCALE_HINT_OFF = 0.3f;
    public static final float AMOUNT_INSENSITIVE_SCALE_HINT_ON = 0.5f;
    public static final Companion Companion = new Companion(null);
    private final RectF _disableQuickSwitchRegion;
    private final RectF _insensitiveRegion;
    private final Context context;
    private final NaviMode naviMode;
    private final NavigationRepository navigationRepository;
    private final NavigationSizeSource navigationSizeSource;
    private final OverlayWindow overlayWindow;
    private RegionPosition regionPosition;
    private final String tag;
    private final TaskChangerUseCase taskChangerUseCase;
    private RectF touchRegionRectF;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GoogleTouchRegion(@ApplicationContext Context context, NavigationSizeSource navigationSizeSource, NavigationRepository navigationRepository, OverlayWindow overlayWindow, TaskChangerUseCase taskChangerUseCase) {
        super(context);
        k.m(context, "context");
        k.m(navigationSizeSource, "navigationSizeSource");
        k.m(navigationRepository, "navigationRepository");
        k.m(taskChangerUseCase, "taskChangerUseCase");
        this.context = context;
        this.navigationSizeSource = navigationSizeSource;
        this.navigationRepository = navigationRepository;
        this.overlayWindow = overlayWindow;
        this.taskChangerUseCase = taskChangerUseCase;
        this.tag = "GoogleTouchRegion";
        this.naviMode = NaviMode.NO_BUTTON;
        this.touchRegionRectF = new RectF();
        this._insensitiveRegion = new RectF();
        this.regionPosition = new RegionPosition.BOTTOM();
        this._disableQuickSwitchRegion = new RectF();
    }

    private final void addOverlayWindow() {
        OverlayWindow overlayWindow;
        if (this.taskChangerUseCase.gestureOverlayWindowExpanded() && (overlayWindow = this.overlayWindow) != null) {
            overlayWindow.addOverlayWindow((int) getTouchRegionRectF().width(), (int) getTouchRegionRectF().height(), 80);
        }
    }

    private final float getAmountInsensitiveScale() {
        return (this.navigationSizeSource.gestureHintEnabled() && !this.navigationRepository.getTransparentHint().getValue().booleanValue()) ? 0.5f : 0.3f;
    }

    private final float getInsensitiveHeight() {
        return this.navigationSizeSource.getNavibarGestureBaseHeight().getValue().floatValue() * getAmountInsensitiveScale();
    }

    private final int getSoftNaviBarHeight() {
        int iIntValue = this.navigationSizeSource.getNavibarHeight().getValue().intValue();
        if (iIntValue > 0) {
            return iIntValue;
        }
        return 48;
    }

    public final Context getContext() {
        return this.context;
    }

    @Override // com.honeyspace.gesture.region.TouchRegion
    public RectF getDisableQuickSwitchRegion() {
        return new RectF(this._disableQuickSwitchRegion);
    }

    @Override // com.honeyspace.gesture.region.TouchRegion
    public RectF getInsensitiveRegion() {
        return new RectF(this._insensitiveRegion);
    }

    @Override // com.honeyspace.gesture.region.TouchRegion
    public NaviMode getNaviMode() {
        return this.naviMode;
    }

    @Override // com.honeyspace.gesture.region.TouchRegion
    public RegionPosition getRegionPosition() {
        return this.regionPosition;
    }

    @Override // com.honeyspace.gesture.region.TouchRegion
    public RegionManager.RegionType getRegionType(float f10, float f11) {
        return getRegionTypeIncludingAssistant(f10, f11);
    }

    @Override // com.honeyspace.gesture.region.AssistantTouchRegion, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.gesture.region.TouchRegion
    public RectF getTouchRegionRectF() {
        return this.touchRegionRectF;
    }

    @Override // com.honeyspace.gesture.region.TouchRegion
    public void setRegionPosition(RegionPosition regionPosition) {
        k.m(regionPosition, "<set-?>");
        this.regionPosition = regionPosition;
    }

    @Override // com.honeyspace.gesture.region.TouchRegion
    public void setTouchRegionRectF(RectF rectF) {
        k.m(rectF, "<set-?>");
        this.touchRegionRectF = rectF;
    }

    @Override // com.honeyspace.gesture.region.TouchRegion
    public void updateRegion(DeviceState deviceState) {
        k.m(deviceState, "deviceState");
        Point displaySize = deviceState.getDisplaySize();
        int navigationBarHeight = deviceState.getNavigationBarHeight();
        RectF touchRegionRectF = getTouchRegionRectF();
        int i6 = displaySize.y;
        touchRegionRectF.set(0.0f, i6 - navigationBarHeight, displaySize.x, i6);
        this._insensitiveRegion.set(0.0f, 0.0f, displaySize.x, displaySize.y - getInsensitiveHeight());
        this._disableQuickSwitchRegion.set(0.0f, 0.0f, displaySize.x, displaySize.y - getSoftNaviBarHeight());
        updateAssistantRegion(getTouchRegionRectF(), deviceState);
        addOverlayWindow();
        DeadZoneHole.Companion.setDeadZoneHole(this.context, deviceState);
    }
}
