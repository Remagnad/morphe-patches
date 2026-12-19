package qb;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f20840a;

    static {
        SparseArray sparseArray = new SparseArray(8);
        f20840a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "buttonInfo");
        sparseArray.put(2, "deepShortcuts");
        sparseArray.put(3, "homeGridViewModel");
        sparseArray.put(4, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(5, "pageEditPanelManager");
        sparseArray.put(6, "viewModel");
        sparseArray.put(7, "vm");
    }
}
