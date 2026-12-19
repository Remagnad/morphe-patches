package x8;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f25233a;

    static {
        SparseArray sparseArray = new SparseArray(5);
        f25233a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "alphaUpdater");
        sparseArray.put(2, "deepShortcuts");
        sparseArray.put(3, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(4, "vm");
    }
}
