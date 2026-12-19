package androidx.appcompat.widget;

import android.util.IntProperty;

/* JADX INFO: loaded from: classes.dex */
public final class o3 extends IntProperty {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p3 f1203a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o3(p3 p3Var) {
        super("visual_progress");
        this.f1203a = p3Var;
    }

    @Override // android.util.Property
    public final Integer get(Object obj) {
        return Integer.valueOf(((p3) obj).f1222e);
    }

    @Override // android.util.IntProperty
    public final void setValue(Object obj, int i6) {
        ((p3) obj).f1222e = i6;
        this.f1203a.invalidateSelf();
    }
}
