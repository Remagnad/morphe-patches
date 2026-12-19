package androidx.picker3.widget;

import android.view.View;
import android.widget.EditText;

/* JADX INFO: loaded from: classes.dex */
public final class b implements View.OnFocusChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ EditText f2891e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SeslColorPicker f2892h;

    public b(SeslColorPicker seslColorPicker, EditText editText) {
        this.f2892h = seslColorPicker;
        this.f2891e = editText;
    }

    @Override // android.view.View.OnFocusChangeListener
    public final void onFocusChange(View view, boolean z2) {
        if (z2) {
            SeslColorPicker seslColorPicker = this.f2892h;
            seslColorPicker.P = this.f2891e;
            seslColorPicker.f2832k = true;
        }
    }
}
