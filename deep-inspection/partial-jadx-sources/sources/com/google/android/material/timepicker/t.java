package com.google.android.material.timepicker;

import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class t implements k6.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5433a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5434b;

    public /* synthetic */ t(int i6, Object obj) {
        this.f5433a = i6;
        this.f5434b = obj;
    }

    public final void a(int i6, boolean z2) {
        int i10;
        int i11 = this.f5433a;
        Object obj = this.f5434b;
        switch (i11) {
            case 0:
                TimePickerView timePickerView = (TimePickerView) obj;
                if (!z2) {
                    int i12 = TimePickerView.f5379o;
                    timePickerView.getClass();
                    break;
                } else {
                    y yVar = timePickerView.f5385l;
                    if (yVar != null) {
                        i10 = i6 == R.id.material_clock_period_pm_button ? 1 : 0;
                        l lVar = ((n) yVar).f5412h;
                        if (i10 != lVar.f5405m) {
                            lVar.f5405m = i10;
                            int i13 = lVar.f5402j;
                            if (i13 < 12 && i10 == 1) {
                                lVar.f5402j = i13 + 12;
                                break;
                            } else if (i13 >= 12 && i10 == 0) {
                                lVar.f5402j = i13 - 12;
                                break;
                            }
                        }
                    }
                }
                break;
            default:
                s sVar = (s) obj;
                sVar.getClass();
                if (z2) {
                    i10 = i6 == R.id.material_clock_period_pm_button ? 1 : 0;
                    l lVar2 = sVar.f5425h;
                    if (i10 != lVar2.f5405m) {
                        lVar2.f5405m = i10;
                        int i14 = lVar2.f5402j;
                        if (i14 < 12 && i10 == 1) {
                            lVar2.f5402j = i14 + 12;
                            break;
                        } else if (i14 >= 12 && i10 == 0) {
                            lVar2.f5402j = i14 - 12;
                            break;
                        }
                    }
                }
                break;
        }
    }
}
