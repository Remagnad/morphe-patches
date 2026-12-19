package ua;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f23782a;

    static {
        SparseArray sparseArray = new SparseArray(6);
        f23782a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "alphaUpdater");
        sparseArray.put(2, "appPickerVM");
        sparseArray.put(3, "deepShortcuts");
        sparseArray.put(4, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(5, "vm");
    }
}
