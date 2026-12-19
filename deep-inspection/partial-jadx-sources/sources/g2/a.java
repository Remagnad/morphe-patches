package g2;

import androidx.picker.features.composable.icon.ComposableIconViewHolder;
import com.sec.android.app.launcher.R;
import e2.e;

/* JADX INFO: loaded from: classes.dex */
public enum a implements e {
    Icon;

    @Override // e2.e
    public final int a() {
        return R.layout.picker_app_composable_frame_icon;
    }

    @Override // e2.e
    public final Class b() {
        return ComposableIconViewHolder.class;
    }
}
