package androidx.appcompat.widget;

import android.widget.EditText;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class f4 extends androidx.emoji2.text.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1036a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final WeakReference f1037b;

    public f4(EditText editText) {
        this.f1037b = new WeakReference(editText);
    }

    @Override // androidx.emoji2.text.h
    public final void a() {
        switch (this.f1036a) {
            case 0:
                SwitchCompat switchCompat = (SwitchCompat) this.f1037b.get();
                if (switchCompat != null) {
                    switchCompat.e();
                }
                break;
        }
    }

    @Override // androidx.emoji2.text.h
    public final void b() {
        WeakReference weakReference = this.f1037b;
        switch (this.f1036a) {
            case 0:
                SwitchCompat switchCompat = (SwitchCompat) weakReference.get();
                if (switchCompat != null) {
                    switchCompat.e();
                }
                break;
            default:
                l1.j.a((EditText) weakReference.get(), 1);
                break;
        }
    }

    public f4(SwitchCompat switchCompat) {
        this.f1037b = new WeakReference(switchCompat);
    }
}
