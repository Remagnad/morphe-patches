package b9;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;
import com.honeyspace.common.constants.ParserConstants;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f3643a;

    static {
        SparseArray sparseArray = new SparseArray(13);
        f3643a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "card");
        sparseArray.put(2, "contentVM");
        sparseArray.put(3, "deepShortcuts");
        sparseArray.put(4, "inputVM");
        sparseArray.put(5, "inset");
        sparseArray.put(6, "insets");
        sparseArray.put(7, "isSettingTag");
        sparseArray.put(8, ParserConstants.TAG_ITEM);
        sparseArray.put(9, "layoutStyle");
        sparseArray.put(10, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(11, "privacyVisibility");
        sparseArray.put(12, "vm");
    }
}
