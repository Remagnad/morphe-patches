package androidx.dynamicanimation.animation;

import android.util.FloatProperty;

/* JADX INFO: loaded from: classes.dex */
public final class n extends o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ FloatProperty f1941a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(String str, FloatProperty floatProperty) {
        super(str);
        this.f1941a = floatProperty;
    }

    @Override // androidx.dynamicanimation.animation.o
    public final float getValue(Object obj) {
        return ((Float) this.f1941a.get(obj)).floatValue();
    }

    @Override // androidx.dynamicanimation.animation.o
    public final void setValue(Object obj, float f10) {
        this.f1941a.setValue(obj, f10);
    }
}
