package p000if;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f14535a;

    static {
        SparseArray sparseArray = new SparseArray(18);
        f14535a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "cellLayoutItem");
        sparseArray.put(2, "cellType");
        sparseArray.put(3, "deepShortcuts");
        sparseArray.put(4, "fastRecyclerViewModel");
        sparseArray.put(5, "frvModel");
        sparseArray.put(6, "honeySharedData");
        sparseArray.put(7, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(8, "onCellLayoutClicked");
        sparseArray.put(9, "pageId");
        sparseArray.put(10, "pageReorder");
        sparseArray.put(11, "parentHoneyPot");
        sparseArray.put(12, "resourceData");
        sparseArray.put(13, "vibratorUtil");
        sparseArray.put(14, "viewModel");
        sparseArray.put(15, "vm");
        sparseArray.put(16, "widgetItem");
        sparseArray.put(17, "workspaceFRVModel");
    }
}
