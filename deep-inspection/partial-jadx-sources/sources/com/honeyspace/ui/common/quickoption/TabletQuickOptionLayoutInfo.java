package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.content.res.Resources;
import com.honeyspace.ui.common.R;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class TabletQuickOptionLayoutInfo extends QuickOptionLayoutInfo {
    public static final Companion Companion = new Companion(null);

    public static final class Companion {

        public static final class TabletArrowInfo extends QuickOptionLayoutInfo.Companion.ArrowInfo {
            @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo.Companion.ArrowInfo
            public void updateInfo(Context context, int i6, int i10) {
                Resources resourcesE = com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources");
                QuickOptionLayoutInfo.Companion companion = QuickOptionLayoutInfo.Companion;
                setWidth((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.popup_arrow_width_dp_tablet));
                setHeight((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.popup_arrow_height_dp_tablet));
            }
        }

        public static final class TabletDeepShortCutInfo extends QuickOptionLayoutInfo.Companion.DeepShortcutInfo {
            @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo.Companion.DeepShortcutInfo
            public void updateInfo(Context context, int i6, int i10) {
                Resources resourcesE = com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources");
                QuickOptionLayoutInfo.Companion companion = QuickOptionLayoutInfo.Companion;
                setHeight((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.quick_option_deep_shortcut_height_dp_tablet));
                setTopPadding((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.deep_shortcut_padding_top_tablet));
                setBottompadding((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.deep_shortcut_padding_bottom_tablet));
                setHorizontalPadding((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.deep_shortcut_padding_horizontal_tablet));
                setTextSize(companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.quick_option_deep_shortcut_text_size_dp_tablet));
            }
        }

        public static final class TabletGlobalOptionInfo extends QuickOptionLayoutInfo.Companion.GlobalOptionInfo {
            @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo.Companion.GlobalOptionInfo
            public void updateInfo(Context context, int i6, int i10) {
                Resources resourcesE = com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources");
                QuickOptionLayoutInfo.Companion companion = QuickOptionLayoutInfo.Companion;
                setHeight((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.quick_option_global_option_height_dp_tablet));
                setTextSize(resourcesE.getDimensionPixelSize(R.dimen.quick_option_global_text_size_dp_tablet));
                setIconSize((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.quick_option_global_option_icon_size_dp_tablet));
            }
        }

        public static final class TabletNotificationInfo extends QuickOptionLayoutInfo.Companion.NotificationInfo {
            @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo.Companion.NotificationInfo
            public void updateInfo(Context context, int i6, int i10) {
                Resources resourcesE = com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources");
                setViewHeight(resourcesE.getDimensionPixelSize(R.dimen.quick_option_notification_main_height_dp_tablet));
                setTopPadding(resourcesE.getDimensionPixelSize(R.dimen.notification_padding_top));
                setBottomPadding(resourcesE.getDimensionPixelSize(R.dimen.notification_padding_bottom));
                setLeftPadding(resourcesE.getDimensionPixelSize(R.dimen.notification_padding_start));
                setRightPadding(resourcesE.getDimensionPixelSize(R.dimen.notification_padding_end));
                setIconSize(resourcesE.getDimensionPixelSize(R.dimen.notification_icon_size));
                setTextLeftPadding(resourcesE.getDimensionPixelSize(R.dimen.notification_spacing_between_icon_and_text));
                setTitleHeight(resourcesE.getDimensionPixelSize(R.dimen.notification_title_height));
                setContentHeight(resourcesE.getDimensionPixelSize(R.dimen.notification_content_height));
                setTitleTextSize(resourcesE.getDimensionPixelSize(R.dimen.notification_title_text_size));
                setContentTextSize(resourcesE.getDimensionPixelSize(R.dimen.notification_content_text_size));
                setDividerHeight(resourcesE.getDimensionPixelSize(R.dimen.quick_option_divider_height));
            }
        }

        public static final class TabletTitleInfo extends QuickOptionLayoutInfo.Companion.TitleInfo {
            @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo.Companion.TitleInfo
            public void updateLayoutInfo(Context context, int i6, int i10) {
                Resources resourcesE = com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources");
                setContainerHeight(resourcesE.getDimensionPixelSize(R.dimen.quick_option_title_container_height_dp_tablet));
                setTextSize(resourcesE.getDimensionPixelSize(R.dimen.quick_option_title_text_size_dp_tablet));
                super.updateLayoutInfo(context, i6, i10);
            }
        }

        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public TabletQuickOptionLayoutInfo() {
        setTitleInfo$uicommon_release(new Companion.TabletTitleInfo());
        setGlobalOptionInfo$uicommon_release(new Companion.TabletGlobalOptionInfo());
        setDeepShortCutInfo$uicommon_release(new Companion.TabletDeepShortCutInfo());
        setNotificationInfo$uicommon_release(new Companion.TabletNotificationInfo());
        setArrowInfo$uicommon_release(new Companion.TabletArrowInfo());
    }

    @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo
    public void updateLayoutInfo(Context context, int i6, int i10) {
        setCriteria(com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources").getDimensionPixelSize(R.dimen.quick_option_popup_fraction_criteria_dp_tablet));
        super.updateLayoutInfo(context, i6, i10);
    }
}
