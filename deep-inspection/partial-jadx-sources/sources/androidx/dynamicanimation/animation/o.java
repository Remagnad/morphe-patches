package androidx.dynamicanimation.animation;

import android.util.FloatProperty;

/* JADX INFO: loaded from: classes.dex */
public abstract class o {
    final String mPropertyName;

    public o(String str) {
        this.mPropertyName = str;
    }

    public static <T> o createFloatPropertyCompat(FloatProperty<T> floatProperty) {
        return new n(floatProperty.getName(), floatProperty);
    }

    public abstract float getValue(Object obj);

    public abstract void setValue(Object obj, float f10);
}
