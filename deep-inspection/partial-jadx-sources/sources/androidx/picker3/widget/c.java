package androidx.picker3.widget;

import android.view.KeyEvent;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class c implements TextView.OnEditorActionListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2893e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SeslColorPicker f2894h;

    public /* synthetic */ c(SeslColorPicker seslColorPicker, int i6) {
        this.f2893e = i6;
        this.f2894h = seslColorPicker;
    }

    @Override // android.widget.TextView.OnEditorActionListener
    public final boolean onEditorAction(TextView textView, int i6, KeyEvent keyEvent) {
        int i10 = this.f2893e;
        SeslColorPicker seslColorPicker = this.f2894h;
        switch (i10) {
            case 0:
                if (i6 == 6) {
                    seslColorPicker.O.clearFocus();
                }
                return false;
            default:
                if (i6 != 5) {
                    return false;
                }
                seslColorPicker.L.requestFocus();
                return true;
        }
    }
}
