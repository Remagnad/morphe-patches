package androidx.picker.widget;

import android.animation.ObjectAnimator;
import android.view.View;
import android.widget.LinearLayout;

/* JADX INFO: loaded from: classes.dex */
public final class a0 implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2494e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LinearLayout f2495h;

    public /* synthetic */ a0(LinearLayout linearLayout, int i6) {
        this.f2494e = i6;
        this.f2495h = linearLayout;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f2494e;
        LinearLayout linearLayout = this.f2495h;
        switch (i6) {
            case 0:
                SeslColorPicker seslColorPicker = (SeslColorPicker) linearLayout;
                int size = seslColorPicker.f2408z.size();
                for (int i10 = 0; i10 < size && i10 < 6; i10++) {
                    if (seslColorPicker.f2405v.getChildAt(i10).equals(view)) {
                        int iIntValue = ((Integer) seslColorPicker.f2408z.get(i10)).intValue();
                        seslColorPicker.f2392i.c(iIntValue);
                        seslColorPicker.a(iIntValue);
                    }
                }
                break;
            default:
                SeslDatePicker seslDatePicker = (SeslDatePicker) linearLayout;
                seslDatePicker.setCurrentViewType((seslDatePicker.f2462x + 1) % 2);
                int i11 = seslDatePicker.f2462x;
                ObjectAnimator objectAnimator = seslDatePicker.f2446o0;
                ObjectAnimator objectAnimator2 = seslDatePicker.f2444n0;
                if (i11 == 0) {
                    if (objectAnimator.isRunning()) {
                        objectAnimator.cancel();
                    }
                    objectAnimator2.start();
                } else {
                    if (objectAnimator2.isRunning()) {
                        objectAnimator2.cancel();
                    }
                    objectAnimator.start();
                }
                break;
        }
    }
}
