package h2;

import androidx.picker.features.composable.left.ComposableCheckBoxViewHolder;
import androidx.picker.features.composable.left.ComposableRadioButtonViewHolder;
import com.sec.android.app.launcher.R;
import e2.e;

/* JADX INFO: loaded from: classes.dex */
public enum b implements e {
    Radio(R.layout.picker_app_composable_frame_radiobutton, ComposableRadioButtonViewHolder.class),
    CheckBox(R.layout.picker_app_composable_frame_checkbox, ComposableCheckBoxViewHolder.class);


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f12639e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Class f12640h;

    b(int i6, Class cls) {
        this.f12639e = i6;
        this.f12640h = cls;
    }

    @Override // e2.e
    public final int a() {
        return this.f12639e;
    }

    @Override // e2.e
    public final Class b() {
        return this.f12640h;
    }
}
