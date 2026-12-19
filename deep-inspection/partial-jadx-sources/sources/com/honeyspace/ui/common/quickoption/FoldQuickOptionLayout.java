package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.content.res.Resources;
import com.honeyspace.ui.common.R;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class FoldQuickOptionLayout extends QuickOptionLayoutInfo {
    public static final Companion Companion = new Companion(null);

    public static final class Companion {

        public static final class FoldArrowInfo extends QuickOptionLayoutInfo.Companion.ArrowInfo {
            @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo.Companion.ArrowInfo
            public void updateInfo(Context context, int i6, int i10) {
                Resources resourcesE = com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources");
                QuickOptionLayoutInfo.Companion companion = QuickOptionLayoutInfo.Companion;
                setWidth((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.popup_arrow_width_dp));
                setHeight((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.popup_arrow_height_dp));
            }
        }

        public static final class FoldDeepShortCutInfo extends QuickOptionLayoutInfo.Companion.DeepShortcutInfo {
            @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo.Companion.DeepShortcutInfo
            public void updateInfo(Context context, int i6, int i10) {
                Resources resourcesE = com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources");
                QuickOptionLayoutInfo.Companion companion = QuickOptionLayoutInfo.Companion;
                setHeight((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.deep_shortcut_height));
                setTopPadding((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.deep_shortcut_padding_top_tablet));
                setBottompadding((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.deep_shortcut_padding_bottom_tablet));
                setHorizontalPadding((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.deep_shortcut_padding_horizontal_tablet));
                setTextSize(companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.deep_shortcut_text_size));
            }
        }

        public static final class FoldGlobalOptionInfo extends QuickOptionLayoutInfo.Companion.GlobalOptionInfo {
            @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo.Companion.GlobalOptionInfo
            public void updateInfo(Context context, int i6, int i10) {
                Resources resourcesE = com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources");
                QuickOptionLayoutInfo.Companion companion = QuickOptionLayoutInfo.Companion;
                setHeight((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.quick_option_global_option_height_dp));
                setTextSize(companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.quick_option_global_text_size_dp));
                setIconSize((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.quick_option_global_option_icon_size_dp));
            }
        }

        public static final class FoldNotificationInfo extends QuickOptionLayoutInfo.Companion.NotificationInfo {
            @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo.Companion.NotificationInfo
            public void updateInfo(Context context, int i6, int i10) {
                Resources resourcesE = com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources");
                QuickOptionLayoutInfo.Companion companion = QuickOptionLayoutInfo.Companion;
                setViewHeight((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.quick_option_notification_main_height_dp_tablet));
                setTopPadding((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.notification_padding_top));
                setBottomPadding((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.notification_padding_bottom));
                setLeftPadding((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.notification_padding_start));
                setRightPadding((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.notification_padding_end));
                setIconSize((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.notification_icon_size));
                setTextLeftPadding((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.notification_spacing_between_icon_and_text));
                setTitleHeight((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.notification_title_height));
                setContentHeight((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.notification_content_height));
                setTitleTextSize((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.notification_title_text_size));
                setContentTextSize((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.notification_content_text_size));
                setDividerHeight((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.quick_option_divider_height));
            }
        }

        public static final class FoldTitleInfo extends QuickOptionLayoutInfo.Companion.TitleInfo {
            @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo.Companion.TitleInfo
            public void updateLayoutInfo(Context context, int i6, int i10) {
                Resources resourcesE = com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources");
                QuickOptionLayoutInfo.Companion companion = QuickOptionLayoutInfo.Companion;
                setContainerHeight((int) companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.quick_option_title_container_height_dp));
                setTextSize(companion.getPxSizeInProportionToSw(resourcesE, i6, i10, R.dimen.quick_option_title_text_size_dp));
                super.updateLayoutInfo(context, i6, i10);
            }
        }

        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public FoldQuickOptionLayout() {
        setTitleInfo$uicommon_release(new Companion.FoldTitleInfo());
        setGlobalOptionInfo$uicommon_release(new Companion.FoldGlobalOptionInfo());
        setDeepShortCutInfo$uicommon_release(new Companion.FoldDeepShortCutInfo());
        setNotificationInfo$uicommon_release(new Companion.FoldNotificationInfo());
        setArrowInfo$uicommon_release(new Companion.FoldArrowInfo());
    }

    @Override // com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo
    public void updateLayoutInfo(Context context, int i6, int i10) {
        setCriteria(com.honeyspace.ui.common.parser.a.e(context, "context", "context.resources").getDimensionPixelSize(R.dimen.quick_option_popup_fraction_criteria_dp_winner));
        super.updateLayoutInfo(context, i6, i10);
    }
}
