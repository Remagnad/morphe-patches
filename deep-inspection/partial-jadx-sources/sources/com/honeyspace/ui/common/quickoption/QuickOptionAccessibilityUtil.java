package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.content.res.Resources;
import android.text.TextUtils;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionAccessibilityUtil {
    private final AccessibilityManager accessibilityManager;

    public QuickOptionAccessibilityUtil(Context context) {
        Object systemService = context != null ? context.getSystemService("accessibility") : null;
        k.k(systemService, "null cannot be cast to non-null type android.view.accessibility.AccessibilityManager");
        this.accessibilityManager = (AccessibilityManager) systemService;
    }

    private final void sendCustomAccessibilityEvent(View view, int i6, String str) {
        if (view == null || !this.accessibilityManager.isEnabled()) {
            return;
        }
        AccessibilityEvent accessibilityEvent = new AccessibilityEvent(i6);
        view.onInitializeAccessibilityEvent(accessibilityEvent);
        if (!TextUtils.isEmpty(str)) {
            accessibilityEvent.getText().add(str);
        }
        this.accessibilityManager.sendAccessibilityEvent(accessibilityEvent);
    }

    public final void announceQuickOptionOpen(View view, String str, int i6, int i10, int i11) {
        String string;
        k.m(view, "target");
        k.m(str, "title");
        Context context = view.getContext();
        k.l(context, "target.context");
        if (this.accessibilityManager.isEnabled()) {
            Resources resources = context.getResources();
            k.l(resources, "context.resources");
            int i12 = i6 + i10;
            if (i11 == 1) {
                string = resources.getString(R.string.quick_option_and_one_notification, Integer.valueOf(i12), str);
            } else {
                string = i11 > 1 ? resources.getString(R.string.quick_option_and_more_notification, Integer.valueOf(i12), Integer.valueOf(i11), str) : resources.getString(R.string.quick_option_show, Integer.valueOf(i12), str);
            }
            k.l(string, "ttsQuickOption");
            sendCustomAccessibilityEvent(view, AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON, string);
        }
    }

    public final void requestAccessibilityFocus(View view) {
        k.m(view, "target");
        if (this.accessibilityManager.isEnabled()) {
            view.semRequestAccessibilityFocus();
        }
    }
}
