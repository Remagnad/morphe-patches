package sd;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f22473a;

    static {
        SparseArray sparseArray = new SparseArray(6);
        f22473a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "alphaUpdater");
        sparseArray.put(2, "deepShortcuts");
        sparseArray.put(3, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(4, "viewModel");
        sparseArray.put(5, "vm");
    }
}
