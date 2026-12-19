package zc;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f26348a;

    static {
        SparseArray sparseArray = new SparseArray(6);
        f26348a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "appWidgetId");
        sparseArray.put(2, "deepShortcuts");
        sparseArray.put(3, "fRVModel");
        sparseArray.put(4, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(5, "vm");
    }
}
