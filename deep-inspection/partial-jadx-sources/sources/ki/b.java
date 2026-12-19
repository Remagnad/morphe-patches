package ki;

import com.honeyspace.ui.common.ModelFeature;
import com.samsung.android.view.SemWindowManager;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {
    public static boolean a() {
        return SemWindowManager.getInstance().isFolded();
    }

    public static boolean b() {
        return c.f16551a;
    }

    public static boolean c() {
        ModelFeature.Companion companion = ModelFeature.Companion;
        return (companion.isFoldModel() && !a()) || companion.isTabletModel();
    }
}
