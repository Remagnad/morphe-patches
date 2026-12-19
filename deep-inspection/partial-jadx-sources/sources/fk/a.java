package fk;

import android.view.WindowManager;
import com.honeyspace.common.reflection.AbstractBaseReflection;
import com.honeyspace.transition.data.AppTransitionParams;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends AbstractBaseReflection {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11237e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11238h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f11239i;

    public final int a(Object obj) {
        return ((Integer) getNormalValue(obj, "privateFlags")).intValue();
    }

    public final void b(WindowManager.LayoutParams layoutParams, int i6) {
        setNormalValue(layoutParams, "privateFlags", Integer.valueOf(i6));
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public final String getBaseClassName() {
        return "android.view.WindowManager$LayoutParams";
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public final void loadStaticFields() {
        this.f11237e = getIntStaticValue("SEM_TYPE_EDGE_OVERLAY", 2226);
        this.f11239i = getIntStaticValue("PRIVATE_FLAG_UNRESTRICTED_GESTURE_EXCLUSION", 32);
        this.f11238h = getIntStaticValue("EXTENSION_FLAG_SHOULD_NOT_AFFECT_LIGHT_BAR_APPEARANCE", AppTransitionParams.TransitionParams.FLAG_WIDGET_WINDOW);
    }
}
