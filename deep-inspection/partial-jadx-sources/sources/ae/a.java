package ae;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.ExternalMethodEvent;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f406a;

    static {
        SparseArray sparseArray = new SparseArray(19);
        f406a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "alphaUpdater");
        sparseArray.put(2, "buttonStyleSet");
        sparseArray.put(3, "clearAllBlocked");
        sparseArray.put(4, "clearAllEnabled");
        sparseArray.put(5, "deepShortcuts");
        sparseArray.put(6, "dwbRemainingTime");
        sparseArray.put(7, "emptyMessageEnabled");
        sparseArray.put(8, "maxWidth");
        sparseArray.put(9, "minWidth");
        sparseArray.put(10, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(11, ParserConstants.ATTR_PACKAGE_NAME);
        sparseArray.put(12, "taskData");
        sparseArray.put(13, "taskListVM");
        sparseArray.put(14, "taskMenuItem");
        sparseArray.put(15, "taskVM");
        sparseArray.put(16, "topMarginRatio");
        sparseArray.put(17, ExternalMethodEvent.USER_ID);
        sparseArray.put(18, "vm");
    }
}
