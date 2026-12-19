package w6;

import android.graphics.RectF;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class b implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f24678a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f24679b;

    public b(float f10, c cVar) {
        while (cVar instanceof b) {
            cVar = ((b) cVar).f24678a;
            f10 += ((b) cVar).f24679b;
        }
        this.f24678a = cVar;
        this.f24679b = f10;
    }

    @Override // w6.c
    public final float a(RectF rectF) {
        return Math.max(0.0f, this.f24678a.a(rectF) + this.f24679b);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return this.f24678a.equals(bVar.f24678a) && this.f24679b == bVar.f24679b;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f24678a, Float.valueOf(this.f24679b)});
    }
}
