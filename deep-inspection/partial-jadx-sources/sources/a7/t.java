package a7;

import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.textfield.TextInputLayout;

/* JADX INFO: loaded from: classes.dex */
public final class t implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f256e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TextInputLayout f257h;

    public /* synthetic */ t(TextInputLayout textInputLayout, int i6) {
        this.f256e = i6;
        this.f257h = textInputLayout;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f256e;
        TextInputLayout textInputLayout = this.f257h;
        switch (i6) {
            case 0:
                CheckableImageButton checkableImageButton = textInputLayout.f5291i.f192m;
                checkableImageButton.performClick();
                checkableImageButton.jumpDrawablesToCurrentState();
                break;
            default:
                textInputLayout.f5293j.requestLayout();
                break;
        }
    }
}
