package androidx.picker3.widget;

import android.view.View;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class g implements View.OnFocusChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2900e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SeslColorPicker f2901h;

    public /* synthetic */ g(SeslColorPicker seslColorPicker, int i6) {
        this.f2900e = i6;
        this.f2901h = seslColorPicker;
    }

    @Override // android.view.View.OnFocusChangeListener
    public final void onFocusChange(View view, boolean z2) {
        int i6 = this.f2900e;
        SeslColorPicker seslColorPicker = this.f2901h;
        switch (i6) {
            case 0:
                if (!seslColorPicker.K.hasFocus() && seslColorPicker.K.getText().toString().isEmpty()) {
                    seslColorPicker.K.setText("" + String.format(Locale.getDefault(), "%d", 0));
                    break;
                }
                break;
            default:
                if (!seslColorPicker.J.hasFocus() && seslColorPicker.J.getText().toString().isEmpty()) {
                    seslColorPicker.J.setText("" + String.format(Locale.getDefault(), "%d", 0));
                    break;
                }
                break;
        }
    }
}
