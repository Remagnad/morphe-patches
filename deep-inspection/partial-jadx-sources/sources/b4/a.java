package b4;

import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.os.LocaleList;
import com.samsung.android.sdk.cover.ScoverState;
import m4.e;

/* JADX INFO: loaded from: classes.dex */
public final class a extends Paint {
    public a() {
    }

    @Override // android.graphics.Paint
    public final void setAlpha(int i6) {
        PointF pointF = e.f17428a;
        super.setAlpha(Math.max(0, Math.min(ScoverState.TYPE_NFC_SMART_COVER, i6)));
    }

    @Override // android.graphics.Paint
    public final void setTextLocales(LocaleList localeList) {
    }

    public a(int i6) {
        super(i6);
    }

    public a(PorterDuff.Mode mode) {
        setXfermode(new PorterDuffXfermode(mode));
    }

    public a(PorterDuff.Mode mode, int i6) {
        super(1);
        setXfermode(new PorterDuffXfermode(mode));
    }
}
