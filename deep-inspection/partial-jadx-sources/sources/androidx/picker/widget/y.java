package androidx.picker.widget;

import android.graphics.drawable.GradientDrawable;
import android.widget.SeekBar;

/* JADX INFO: loaded from: classes.dex */
public final class y implements SeekBar.OnSeekBarChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SeslColorPicker f2804a;

    public y(SeslColorPicker seslColorPicker) {
        this.f2804a = seslColorPicker;
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public final void onProgressChanged(SeekBar seekBar, int i6, boolean z2) {
        GradientDrawable gradientDrawable;
        SeslColorPicker seslColorPicker = this.f2804a;
        if (z2) {
            seslColorPicker.getClass();
        }
        seslColorPicker.f2392i.b(i6);
        Integer numA = seslColorPicker.f2392i.a();
        if (numA == null || (gradientDrawable = seslColorPicker.f2400q) == null) {
            return;
        }
        gradientDrawable.setColor(numA.intValue());
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public final void onStartTrackingTouch(SeekBar seekBar) {
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public final void onStopTrackingTouch(SeekBar seekBar) {
    }
}
