package qf;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;
import com.honeyspace.common.constants.ParserConstants;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f20927a;

    static {
        SparseArray sparseArray = new SparseArray(5);
        f20927a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "deepShortcuts");
        sparseArray.put(2, ParserConstants.TAG_ITEM);
        sparseArray.put(3, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(4, "vm");
    }
}
