package androidx.picker.widget;

import android.os.Message;
import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.PluginSubScreen;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class g0 implements u3.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SeslDatePicker f2608a;

    public g0(SeslDatePicker seslDatePicker) {
        this.f2608a = seslDatePicker;
    }

    @Override // u3.e
    public final void a(int i6) {
    }

    @Override // u3.e
    public final void b(int i6) {
        SeslDatePicker seslDatePicker = this.f2608a;
        if (seslDatePicker.f2443n) {
            seslDatePicker.f2437k = false;
        }
        if (seslDatePicker.f2448p0) {
            seslDatePicker.f2448p0 = false;
            return;
        }
        seslDatePicker.O = i6;
        int minMonth = seslDatePicker.getMinMonth() + i6;
        int minYear = seslDatePicker.getMinYear() + (minMonth / 12);
        int i10 = minMonth % 12;
        int actualMaximum = seslDatePicker.f2449q.get(5);
        Calendar calendar = seslDatePicker.f2455t;
        boolean z2 = minYear != calendar.get(1);
        calendar.set(1, minYear);
        calendar.set(2, i10);
        calendar.set(5, 1);
        if (actualMaximum > calendar.getActualMaximum(5)) {
            actualMaximum = calendar.getActualMaximum(5);
        }
        calendar.set(5, actualMaximum);
        y0.g gVar = seslDatePicker.f2460v0;
        Message messageObtainMessage = gVar.obtainMessage();
        messageObtainMessage.what = 1000;
        messageObtainMessage.obj = Boolean.valueOf(z2);
        gVar.sendMessage(messageObtainMessage);
        Message messageObtainMessage2 = gVar.obtainMessage();
        messageObtainMessage2.what = PluginSubScreen.BIOMETRIC_TYPE_FACE;
        gVar.sendMessage(messageObtainMessage2);
        SparseArray sparseArray = seslDatePicker.T.f2614c;
        if (sparseArray.get(i6) != null) {
            ((j1) sparseArray.get(i6)).a();
            ((j1) sparseArray.get(i6)).setImportantForAccessibility(1);
        }
        if (i6 != 0) {
            int i11 = i6 - 1;
            if (sparseArray.get(i11) != null) {
                ((j1) sparseArray.get(i11)).a();
                ((j1) sparseArray.get(i11)).setImportantForAccessibility(2);
            }
        }
        if (i6 != seslDatePicker.P - 1) {
            int i12 = i6 + 1;
            if (sparseArray.get(i12) != null) {
                ((j1) sparseArray.get(i12)).a();
                ((j1) sparseArray.get(i12)).setImportantForAccessibility(2);
            }
        }
    }

    @Override // u3.e
    public final void c(int i6, float f10) {
    }
}
