package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import com.honeyspace.common.constants.ParserConstants;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class PluginOpenTheme implements PluginTheme {
    private Context mContext;

    public PluginOpenTheme(Context context) {
        k.m(context, "mContext");
        this.mContext = context;
    }

    public final Context getMContext() {
        return this.mContext;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginTheme
    public void setButtonStyle(Context context, Button button) {
        int color;
        k.m(context, "pluginContext");
        k.m(button, "view");
        Context context2 = this.mContext;
        k.n(context2, "hbdContext");
        int color2 = 0;
        try {
            color = context2.getColor(context2.getResources().getIdentifier("rp_content_contained_button_text_color_open_theme", ParserConstants.ATTR_COLOR, "com.samsung.android.honeyboard"));
        } catch (PackageManager.NameNotFoundException unused) {
            color = 0;
        }
        button.setTextColor(color);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(context.getResources().getDimensionPixelSize(R.dimen.plugin_honeyboard_melon_noti_btn_radius));
        Context context3 = this.mContext;
        k.n(context3, "hbdContext");
        try {
            color2 = context3.getColor(context3.getResources().getIdentifier("rp_content_contained_button_bg_color_open_theme", ParserConstants.ATTR_COLOR, "com.samsung.android.honeyboard"));
        } catch (PackageManager.NameNotFoundException unused2) {
        }
        gradientDrawable.setColor(color2);
        button.setBackground(gradientDrawable);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginTheme
    public void setDividerColor(View view) {
        int color;
        k.m(view, "view");
        Context context = this.mContext;
        k.n(context, "hbdContext");
        try {
            color = context.getColor(context.getResources().getIdentifier("rp_category_divider_color_default_open_theme", ParserConstants.ATTR_COLOR, "com.samsung.android.honeyboard"));
        } catch (PackageManager.NameNotFoundException unused) {
            color = 0;
        }
        view.setBackgroundColor(color);
    }

    public final void setMContext(Context context) {
        k.m(context, "<set-?>");
        this.mContext = context;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginTheme
    public void setMainTextColor(TextView textView) {
        int color;
        k.m(textView, "view");
        Context context = this.mContext;
        k.n(context, "hbdContext");
        try {
            color = context.getColor(context.getResources().getIdentifier("rp_content_message_title_color_open_theme", ParserConstants.ATTR_COLOR, "com.samsung.android.honeyboard"));
        } catch (PackageManager.NameNotFoundException unused) {
            color = 0;
        }
        textView.setTextColor(color);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginTheme
    public void setNoResultsTextColor(TextView textView) {
        int color;
        k.m(textView, "view");
        Context context = this.mContext;
        k.n(context, "hbdContext");
        try {
            color = context.getColor(context.getResources().getIdentifier("rp_content_message_title_color_open_theme", ParserConstants.ATTR_COLOR, "com.samsung.android.honeyboard"));
        } catch (PackageManager.NameNotFoundException unused) {
            color = 0;
        }
        textView.setTextColor(color);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginTheme
    public void setSubTextColor(TextView textView) {
        int color;
        k.m(textView, "view");
        Context context = this.mContext;
        k.n(context, "hbdContext");
        try {
            color = context.getColor(context.getResources().getIdentifier("rp_content_message_subtitle_color_open_theme", ParserConstants.ATTR_COLOR, "com.samsung.android.honeyboard"));
        } catch (PackageManager.NameNotFoundException unused) {
            color = 0;
        }
        textView.setTextColor(color);
    }
}
