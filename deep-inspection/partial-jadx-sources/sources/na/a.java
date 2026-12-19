package na;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f18122a;

    static {
        SparseArray sparseArray = new SparseArray(7);
        f18122a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "appsSearchBarClickListener");
        sparseArray.put(2, "buttonName");
        sparseArray.put(3, "deepShortcuts");
        sparseArray.put(4, "guideType");
        sparseArray.put(5, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(6, "vm");
    }
}
