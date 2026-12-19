package com.google.android.material.datepicker;

import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class g extends y0.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f5169e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f5170h;

    public /* synthetic */ g(int i6, Object obj) {
        this.f5169e = i6;
        this.f5170h = obj;
    }

    @Override // y0.c
    public final void onInitializeAccessibilityNodeInfo(View view, z0.g gVar) {
        int i6 = this.f5169e;
        AccessibilityNodeInfo accessibilityNodeInfo = gVar.f26202a;
        switch (i6) {
            case 0:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                accessibilityNodeInfo.setCollectionInfo(null);
                break;
            case 1:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                MaterialCalendar materialCalendar = (MaterialCalendar) this.f5170h;
                accessibilityNodeInfo.setHintText(materialCalendar.f5129p.getVisibility() == 0 ? materialCalendar.getString(R.string.mtrl_picker_toggle_to_year_selection) : materialCalendar.getString(R.string.mtrl_picker_toggle_to_day_selection));
                break;
            default:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                accessibilityNodeInfo.setCollectionInfo(null);
                break;
        }
    }
}
