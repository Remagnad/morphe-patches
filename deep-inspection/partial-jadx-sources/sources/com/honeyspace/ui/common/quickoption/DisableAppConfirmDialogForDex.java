package com.honeyspace.ui.common.quickoption;

import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.view.View;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import com.honeyspace.common.utils.ConfigChecker;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class DisableAppConfirmDialogForDex extends LinearLayout implements View.OnClickListener {
    private ConfigChecker configChecker;
    private final Context context;
    private final PopupAnchorInfo itemInfo;
    private String label;
    private final DisableAppConfirmDialogForDex$panelWindowConfigCallback$1 panelWindowConfigCallback;
    private final View popupView;
    private final WindowManager windowManager;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Type inference failed for: r2v1, types: [com.honeyspace.ui.common.quickoption.DisableAppConfirmDialogForDex$panelWindowConfigCallback$1] */
    public DisableAppConfirmDialogForDex(Context context, PopupAnchorInfo popupAnchorInfo, View view, WindowManager windowManager) {
        super(context);
        k.m(context, "context");
        k.m(popupAnchorInfo, "itemInfo");
        k.m(windowManager, "windowManager");
        this.context = context;
        this.itemInfo = popupAnchorInfo;
        this.popupView = view;
        this.windowManager = windowManager;
        this.panelWindowConfigCallback = new ComponentCallbacks() { // from class: com.honeyspace.ui.common.quickoption.DisableAppConfirmDialogForDex$panelWindowConfigCallback$1
            @Override // android.content.ComponentCallbacks
            public void onConfigurationChanged(Configuration configuration) {
                k.m(configuration, "newConfig");
                ConfigChecker configChecker = this.this$0.configChecker;
                if (configChecker == null) {
                    k.Z("configChecker");
                    throw null;
                }
                if (!configChecker.isNewDexModeChanged(configuration)) {
                    ConfigChecker configChecker2 = this.this$0.configChecker;
                    if (configChecker2 == null) {
                        k.Z("configChecker");
                        throw null;
                    }
                    if (!configChecker2.isDarkModeChanged(configuration)) {
                        return;
                    }
                }
                this.this$0.closePopup();
            }

            @Override // android.content.ComponentCallbacks
            public void onLowMemory() {
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void closePopup() {
        View view = this.popupView;
        if ((view != null ? view.getWindowToken() : null) != null) {
            this.windowManager.removeView(this.popupView);
            this.context.unregisterComponentCallbacks(this.panelWindowConfigCallback);
        }
    }

    private final void disableApp() {
        BaseItem itemInfo = this.itemInfo.getItemInfo();
        k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        String packageName = ((AppItem) itemInfo).getComponent().getPackageName();
        try {
            PackageManager packageManager = this.context.getPackageManager();
            if (packageManager != null) {
                packageManager.setApplicationEnabledSetting(packageName, 3, 0);
            }
        } catch (IllegalArgumentException unused) {
            Toast.makeText(this.context, "Disabling has been failed", 1).show();
        } catch (SecurityException unused2) {
            Toast.makeText(this.context, "Disabling has been failed", 1).show();
        }
    }

    private final void setBodyText(View view) {
        View viewFindViewById = view.findViewById(R.id.disable_confirm_dialog_body_text);
        TextView textView = viewFindViewById instanceof TextView ? (TextView) viewFindViewById : null;
        if (textView == null) {
            return;
        }
        Context context = this.context;
        int i6 = R.string.disable_message;
        Object[] objArr = new Object[2];
        String str = this.label;
        if (str == null) {
            k.Z(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            throw null;
        }
        objArr[0] = str;
        if (str == null) {
            k.Z(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            throw null;
        }
        objArr[1] = str;
        textView.setText(context.getString(i6, objArr));
    }

    private final void setButtonView(View view) {
        View viewFindViewById = view.findViewById(R.id.disable_confirm_dialog_negative_button);
        TextView textView = viewFindViewById instanceof TextView ? (TextView) viewFindViewById : null;
        if (textView != null) {
            textView.setOnClickListener(this);
        }
        View viewFindViewById2 = view.findViewById(R.id.disable_confirm_dialog_positive_button);
        TextView textView2 = viewFindViewById2 instanceof TextView ? (TextView) viewFindViewById2 : null;
        if (textView2 != null) {
            textView2.setTextColor(textView2.getContext().getColor(R.color.dialog_functional_confirm_text_color));
            textView2.setOnClickListener(this);
        }
    }

    private final void setUpTitleView(View view) {
        BaseItem itemInfo = this.itemInfo.getItemInfo();
        AppItem appItem = itemInfo instanceof AppItem ? (AppItem) itemInfo : null;
        this.label = String.valueOf(appItem != null ? appItem.getA11yLabel() : null);
        View viewFindViewById = view.findViewById(R.id.disable_confirm_dialog_title);
        TextView textView = viewFindViewById instanceof TextView ? (TextView) viewFindViewById : null;
        if (textView == null) {
            return;
        }
        String str = this.label;
        if (str != null) {
            textView.setText(str);
        } else {
            k.Z(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            throw null;
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Integer numValueOf = view != null ? Integer.valueOf(view.getId()) : null;
        int i6 = R.id.disable_confirm_dialog_negative_button;
        if (numValueOf != null && numValueOf.intValue() == i6) {
            closePopup();
            return;
        }
        int i10 = R.id.disable_confirm_dialog_positive_button;
        if (numValueOf != null && numValueOf.intValue() == i10) {
            closePopup();
            disableApp();
        }
    }

    public final void setUpViews(View view) {
        k.m(view, "view");
        setUpTitleView(view);
        setBodyText(view);
        setButtonView(view);
        Configuration configuration = getResources().getConfiguration();
        k.l(configuration, "resources.configuration");
        this.configChecker = new ConfigChecker(configuration);
        this.context.registerComponentCallbacks(this.panelWindowConfigCallback);
    }
}
