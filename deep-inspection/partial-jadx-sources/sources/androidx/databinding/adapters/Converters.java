package androidx.databinding.adapters;

import android.content.res.ColorStateList;
import android.graphics.drawable.ColorDrawable;

/* JADX INFO: loaded from: classes.dex */
public class Converters {
    public static ColorStateList convertColorToColorStateList(int i6) {
        return ColorStateList.valueOf(i6);
    }

    public static ColorDrawable convertColorToDrawable(int i6) {
        return new ColorDrawable(i6);
    }
}
