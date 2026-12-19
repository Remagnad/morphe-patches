package gi;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;

/* JADX INFO: loaded from: classes2.dex */
public abstract class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f12251a;

    static {
        SparseArray sparseArray = new SparseArray(4);
        f12251a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "deepShortcuts");
        sparseArray.put(2, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(3, "vm");
    }
}
