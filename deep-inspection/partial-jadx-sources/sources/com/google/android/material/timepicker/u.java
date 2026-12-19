package com.google.android.material.timepicker;

import android.view.View;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class u implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f5435e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f5436h;

    public /* synthetic */ u(int i6, Object obj) {
        this.f5435e = i6;
        this.f5436h = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        z zVar;
        int i6 = this.f5435e;
        Object obj = this.f5436h;
        switch (i6) {
            case 0:
                if (view != null && (zVar = ((TimePickerView) obj).f5386m) != null) {
                    zVar.c(((Integer) view.getTag(R.id.selection_type)).intValue());
                    break;
                }
                break;
            default:
                ((s) obj).c(((Integer) view.getTag(R.id.selection_type)).intValue());
                break;
        }
    }
}
