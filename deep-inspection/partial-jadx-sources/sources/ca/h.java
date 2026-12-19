package ca;

import android.util.SparseArray;
import com.honeyspace.common.constants.ParserConstants;

/* JADX INFO: loaded from: classes.dex */
public abstract class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f4317a;

    static {
        SparseArray sparseArray = new SparseArray(10);
        f4317a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "card");
        sparseArray.put(2, "contentVM");
        sparseArray.put(3, "inputVM");
        sparseArray.put(4, "inset");
        sparseArray.put(5, "insets");
        sparseArray.put(6, "isSettingTag");
        sparseArray.put(7, ParserConstants.TAG_ITEM);
        sparseArray.put(8, "layoutStyle");
        sparseArray.put(9, "privacyVisibility");
    }
}
