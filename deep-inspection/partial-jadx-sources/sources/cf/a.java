package cf;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f4600a;

    static {
        SparseArray sparseArray = new SparseArray(7);
        f4600a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "data");
        sparseArray.put(2, "deepShortcuts");
        sparseArray.put(3, "expandVm");
        sparseArray.put(4, "listVm");
        sparseArray.put(5, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(6, "vm");
    }
}
