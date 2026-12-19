package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class PluginCommonTheme implements PluginTheme {
    @Override // com.honeyspace.search.plugin.honeyboard.PluginTheme
    public void setButtonStyle(Context context, Button button) {
        k.m(context, "pluginContext");
        k.m(button, "view");
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginTheme
    public void setDividerColor(View view) {
        k.m(view, "view");
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginTheme
    public void setMainTextColor(TextView textView) {
        k.m(textView, "view");
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginTheme
    public void setNoResultsTextColor(TextView textView) {
        k.m(textView, "view");
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginTheme
    public void setSubTextColor(TextView textView) {
        k.m(textView, "view");
    }
}
