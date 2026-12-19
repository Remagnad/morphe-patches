package k5;

import j5.d;
import j5.e;
import java.math.BigDecimal;
import n5.c;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends e {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f16117h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f16118i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public c f16119j;

    static {
        int i6 = d.WRITE_NUMBERS_AS_STRINGS.f14812h;
        int i10 = d.ESCAPE_NON_ASCII.f14812h;
        int i11 = d.STRICT_DUPLICATE_DETECTION.f14812h;
    }

    public a(int i6) {
        this.f16117h = i6;
        this.f16119j = new c(0, null, d.STRICT_DUPLICATE_DETECTION.a(i6) ? new h0(this) : null);
        this.f16118i = d.WRITE_NUMBERS_AS_STRINGS.a(i6);
    }

    public final String q0(BigDecimal bigDecimal) throws j5.c {
        if (!d.WRITE_BIGDECIMAL_AS_PLAIN.a(this.f16117h)) {
            return bigDecimal.toString();
        }
        int iScale = bigDecimal.scale();
        if (iScale >= -9999 && iScale <= 9999) {
            return bigDecimal.toPlainString();
        }
        e.N(String.format("Attempt to write plain `java.math.BigDecimal` (see JsonGenerator.Feature.WRITE_BIGDECIMAL_AS_PLAIN) with illegal scale (%d): needs to be between [-%d, %d]", Integer.valueOf(iScale), 9999, 9999));
        throw null;
    }

    public final boolean r0(d dVar) {
        return (this.f16117h & dVar.f14812h) != 0;
    }
}
