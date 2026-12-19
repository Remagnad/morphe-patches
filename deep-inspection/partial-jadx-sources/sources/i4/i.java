package i4;

import android.graphics.Paint;

/* JADX INFO: loaded from: classes.dex */
public final class i extends Paint {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(int i6) {
        super(1);
        if (i6 != 1) {
            setStyle(Paint.Style.FILL);
        } else {
            super(1);
            setStyle(Paint.Style.STROKE);
        }
    }
}
