package bc;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;
import com.honeyspace.common.constants.ParserConstants;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f3748a;

    static {
        SparseArray sparseArray = new SparseArray(7);
        f3748a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "appItem");
        sparseArray.put(2, "deepShortcuts");
        sparseArray.put(3, ParserConstants.TAG_ITEM);
        sparseArray.put(4, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(5, "viewModel");
        sparseArray.put(6, "vm");
    }
}
