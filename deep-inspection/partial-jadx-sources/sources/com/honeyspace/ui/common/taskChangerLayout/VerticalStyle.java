package com.honeyspace.ui.common.taskChangerLayout;

import android.content.res.Resources;
import com.honeyspace.ui.common.R;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class VerticalStyle implements LayoutStyle {
    private final LayoutInfo bottomTaskCount;
    private final LayoutInfo circularListGap;
    private final LayoutInfo curveEffect;
    private final LayoutInfo gridExtraLowGap;
    private final LayoutInfo iconStartMargin;
    private final LayoutInfo miniModeScale;
    private final LayoutInfo miniModeTopMarginRatio;
    private final LayoutInfo pageSideMargin;
    private final LayoutInfo sceneStart;
    private final LayoutInfo searchButtonGap;
    private final LayoutInfo sideIconRatio;
    private final LayoutInfo suggestedAppsGap;
    private final LayoutInfo topTaskCount;
    private final LayoutInfo uxPageSpacing;
    private final LayoutInfo sceneScaleX = new LayoutInfo(R.integer.task_scene_scale_x_vertical_phone, R.integer.task_scene_scale_x_vertical_tablet, R.integer.task_scene_scale_x_vertical_fold_main, R.integer.task_scene_scale_x_vertical_fold_cover);
    private final LayoutInfo sceneScaleY = new LayoutInfo(R.integer.task_scene_scale_y_vertical_phone, R.integer.task_scene_scale_y_vertical_tablet, R.integer.task_scene_scale_y_vertical_fold_main, R.integer.task_scene_scale_y_vertical_fold_cover);
    private final LayoutInfo sceneTop = new LayoutInfo(R.integer.task_scene_top_vertical_phone, R.integer.task_scene_top_vertical_tablet, R.integer.task_scene_top_vertical_fold_main, R.integer.task_scene_top_vertical_fold_cover);
    private final LayoutInfo iconRatio = new LayoutInfo(R.integer.task_icon_ratio_vertical_phone, R.integer.task_icon_ratio_vertical_tablet, R.integer.task_icon_ratio_vertical_fold_main, R.integer.task_icon_ratio_vertical_fold_cover);

    @Inject
    public VerticalStyle() {
        LayoutInfo.Companion companion = LayoutInfo.Companion;
        this.iconStartMargin = companion.getDEFAULT_ZERO();
        this.suggestedAppsGap = companion.getDEFAULT_ZERO();
        this.uxPageSpacing = new LayoutInfo(R.integer.page_spacing_vertical_phone, R.integer.page_spacing_vertical_tablet, R.integer.page_spacing_vertical_fold_main, R.integer.page_spacing_vertical_fold_cover);
        this.curveEffect = companion.getDEFAULT_ZERO();
        this.pageSideMargin = companion.getDEFAULT_ZERO();
        this.sideIconRatio = companion.getDEFAULT_ONE();
        this.miniModeScale = companion.getDEFAULT_ONE();
        this.miniModeTopMarginRatio = companion.getDEFAULT_ZERO();
        this.gridExtraLowGap = companion.getDEFAULT_ZERO();
        this.searchButtonGap = companion.getDEFAULT_ZERO();
        this.sceneStart = new LayoutInfo(R.integer.scene_start_vertical_phone, R.integer.scene_start_vertical_tablet, R.integer.scene_start_vertical_fold_main, R.integer.scene_start_vertical_fold_cover);
        this.circularListGap = new LayoutInfo(R.integer.circular_list_gap_vertical_phone, R.integer.circular_list_gap_vertical_tablet, R.integer.circular_list_gap_vertical_fold_main, R.integer.circular_list_gap_vertical_fold_cover);
        this.topTaskCount = new LayoutInfo(R.integer.top_task_count_vertical_phone, R.integer.top_task_count_vertical_tablet, R.integer.top_task_count_vertical_fold_main, R.integer.top_task_count_vertical_fold_cover);
        this.bottomTaskCount = new LayoutInfo(R.integer.bottom_task_count_vertical_phone, R.integer.bottom_task_count_vertical_tablet, R.integer.bottom_task_count_vertical_fold_main, R.integer.bottom_task_count_vertical_fold_cover);
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getBottomTaskCount() {
        return this.bottomTaskCount;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getCircularListGap() {
        return this.circularListGap;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getCurveEffect() {
        return this.curveEffect;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getGridExtraLowGap() {
        return this.gridExtraLowGap;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public int getIconGravity(boolean z2) {
        return 8388611;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getIconRatio() {
        return this.iconRatio;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getIconStartMargin() {
        return this.iconStartMargin;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getMiniModeScale() {
        return this.miniModeScale;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getMiniModeTopMarginRatio() {
        return this.miniModeTopMarginRatio;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getPageSideMargin() {
        return this.pageSideMargin;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public int getPageSpacing(float f10, float f11, int i6, float f12) {
        return (int) (f10 * i6);
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public float getSceneRadius(Resources resources) {
        k.m(resources, "res");
        return resources.getDimension(R.dimen.vertical_list_task_scene_corner_radius);
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getSceneScaleX() {
        return this.sceneScaleX;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getSceneScaleY() {
        return this.sceneScaleY;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getSceneStart() {
        return this.sceneStart;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getSceneTop() {
        return this.sceneTop;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public int getSceneTopMargin(int i6, boolean z2) {
        return 0;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getSearchButtonGap() {
        return this.searchButtonGap;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getSideIconRatio() {
        return this.sideIconRatio;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getSuggestedAppsGap() {
        return this.suggestedAppsGap;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getTopTaskCount() {
        return this.topTaskCount;
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.LayoutStyle
    public LayoutInfo getUxPageSpacing() {
        return this.uxPageSpacing;
    }

    public String toString() {
        return "VerticalStyle";
    }
}
