package w6;

import android.graphics.RectF;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class i implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f24724a;

    public i(float f10) {
        this.f24724a = f10;
    }

    @Override // w6.c
    public final float a(RectF rectF) {
        return rectF.height() * this.f24724a;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof i) && this.f24724a == ((i) obj).f24724a;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Float.valueOf(this.f24724a)});
    }
}
