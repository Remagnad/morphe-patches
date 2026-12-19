package qc;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f20842a;

    static {
        SparseArray sparseArray = new SparseArray(18);
        f20842a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "alphaUpdater");
        sparseArray.put(2, "clickBlocked");
        sparseArray.put(3, "deepShortcuts");
        sparseArray.put(4, "fgsNum");
        sparseArray.put(5, "handOffItem");
        sparseArray.put(6, "isFgsLayoutFixed");
        sparseArray.put(7, "isTablet");
        sparseArray.put(8, "maxLines");
        sparseArray.put(9, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(10, "settingsEnabled");
        sparseArray.put(11, "taskChangerEnabled");
        sparseArray.put(12, "topMargin");
        sparseArray.put(13, "visibility");
        sparseArray.put(14, "vm");
        sparseArray.put(15, "widthGuideLineEnd");
        sparseArray.put(16, "widthGuideLineStart");
        sparseArray.put(17, "widthRatio");
    }
}
