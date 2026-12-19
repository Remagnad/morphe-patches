package com.google.android.material.timepicker;

import android.view.View;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class h implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f5392e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MaterialTimePicker f5393h;

    public /* synthetic */ h(MaterialTimePicker materialTimePicker, int i6) {
        this.f5392e = i6;
        this.f5393h = materialTimePicker;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f5392e;
        MaterialTimePicker materialTimePicker = this.f5393h;
        switch (i6) {
            case 0:
                Iterator it = materialTimePicker.f5360e.iterator();
                while (it.hasNext()) {
                    ((View.OnClickListener) it.next()).onClick(view);
                }
                materialTimePicker.dismiss();
                break;
            case 1:
                Iterator it2 = materialTimePicker.f5361h.iterator();
                while (it2.hasNext()) {
                    ((View.OnClickListener) it2.next()).onClick(view);
                }
                materialTimePicker.dismiss();
                break;
            default:
                materialTimePicker.f5378z = materialTimePicker.f5378z == 0 ? 1 : 0;
                materialTimePicker.l(materialTimePicker.f5376x);
                break;
        }
    }
}
