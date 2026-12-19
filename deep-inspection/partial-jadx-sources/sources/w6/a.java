package w6;

import android.graphics.RectF;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class a implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f24677a;

    public a(float f10) {
        this.f24677a = f10;
    }

    @Override // w6.c
    public final float a(RectF rectF) {
        return this.f24677a;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof a) && this.f24677a == ((a) obj).f24677a;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Float.valueOf(this.f24677a)});
    }
}
