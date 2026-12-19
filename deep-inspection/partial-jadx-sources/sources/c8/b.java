package c8;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import java.io.Closeable;
import java.io.Flushable;
import java.io.IOException;
import java.io.Writer;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.Arrays;
import java.util.Objects;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class b implements Closeable, Flushable {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final Pattern f4159p = Pattern.compile("-?(?:0|[1-9][0-9]*)(?:\\.[0-9]+)?(?:[eE][-+]?[0-9]+)?");

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final String[] f4160q = new String[128];

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final String[] f4161r;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Writer f4162e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int[] f4163h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f4164i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f4165j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f4166k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f4167l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f4168m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public String f4169n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f4170o;

    static {
        for (int i6 = 0; i6 <= 31; i6++) {
            f4160q[i6] = String.format("\\u%04x", Integer.valueOf(i6));
        }
        String[] strArr = f4160q;
        strArr[34] = "\\\"";
        strArr[92] = "\\\\";
        strArr[9] = "\\t";
        strArr[8] = "\\b";
        strArr[10] = "\\n";
        strArr[13] = "\\r";
        strArr[12] = "\\f";
        String[] strArr2 = (String[]) strArr.clone();
        f4161r = strArr2;
        strArr2[60] = "\\u003c";
        strArr2[62] = "\\u003e";
        strArr2[38] = "\\u0026";
        strArr2[61] = "\\u003d";
        strArr2[39] = "\\u0027";
    }

    public b(Writer writer) {
        int[] iArr = new int[32];
        this.f4163h = iArr;
        this.f4164i = 0;
        if (iArr.length == 0) {
            this.f4163h = Arrays.copyOf(iArr, 0 * 2);
        }
        int[] iArr2 = this.f4163h;
        int i6 = this.f4164i;
        this.f4164i = i6 + 1;
        iArr2[i6] = 6;
        this.f4166k = PairAppsItem.DELIMITER_USER_ID;
        this.f4170o = true;
        Objects.requireNonNull(writer, "out == null");
        this.f4162e = writer;
    }

    public final void N() throws IOException {
        int iF0 = f0();
        if (iF0 == 1) {
            this.f4163h[this.f4164i - 1] = 2;
            d0();
            return;
        }
        Writer writer = this.f4162e;
        if (iF0 == 2) {
            writer.append(',');
            d0();
        } else {
            if (iF0 == 4) {
                writer.append((CharSequence) this.f4166k);
                this.f4163h[this.f4164i - 1] = 5;
                return;
            }
            if (iF0 != 6) {
                if (iF0 != 7) {
                    throw new IllegalStateException("Nesting problem.");
                }
                if (!this.f4167l) {
                    throw new IllegalStateException("JSON must have only one top-level value.");
                }
            }
            this.f4163h[this.f4164i - 1] = 7;
        }
    }

    public void U() throws IOException {
        n0();
        N();
        int i6 = this.f4164i;
        int[] iArr = this.f4163h;
        if (i6 == iArr.length) {
            this.f4163h = Arrays.copyOf(iArr, i6 * 2);
        }
        int[] iArr2 = this.f4163h;
        int i10 = this.f4164i;
        this.f4164i = i10 + 1;
        iArr2[i10] = 1;
        this.f4162e.write(91);
    }

    public void Y() throws IOException {
        n0();
        N();
        int i6 = this.f4164i;
        int[] iArr = this.f4163h;
        if (i6 == iArr.length) {
            this.f4163h = Arrays.copyOf(iArr, i6 * 2);
        }
        int[] iArr2 = this.f4163h;
        int i10 = this.f4164i;
        this.f4164i = i10 + 1;
        iArr2[i10] = 3;
        this.f4162e.write(123);
    }

    public final void Z(int i6, int i10, char c3) throws IOException {
        int iF0 = f0();
        if (iF0 != i10 && iF0 != i6) {
            throw new IllegalStateException("Nesting problem.");
        }
        if (this.f4169n != null) {
            throw new IllegalStateException("Dangling name: " + this.f4169n);
        }
        this.f4164i--;
        if (iF0 == i10) {
            d0();
        }
        this.f4162e.write(c3);
    }

    public void a0() throws IOException {
        Z(1, 2, ']');
    }

    public void b0() throws IOException {
        Z(3, 5, '}');
    }

    public void c0(String str) {
        Objects.requireNonNull(str, "name == null");
        if (this.f4169n != null) {
            throw new IllegalStateException();
        }
        if (this.f4164i == 0) {
            throw new IllegalStateException("JsonWriter is closed.");
        }
        this.f4169n = str;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.f4162e.close();
        int i6 = this.f4164i;
        if (i6 > 1 || (i6 == 1 && this.f4163h[i6 - 1] != 7)) {
            throw new IOException("Incomplete document");
        }
        this.f4164i = 0;
    }

    public final void d0() throws IOException {
        if (this.f4165j == null) {
            return;
        }
        Writer writer = this.f4162e;
        writer.write(10);
        int i6 = this.f4164i;
        for (int i10 = 1; i10 < i6; i10++) {
            writer.write(this.f4165j);
        }
    }

    public b e0() throws IOException {
        if (this.f4169n != null) {
            if (!this.f4170o) {
                this.f4169n = null;
                return this;
            }
            n0();
        }
        N();
        this.f4162e.write("null");
        return this;
    }

    public final int f0() {
        int i6 = this.f4164i;
        if (i6 != 0) {
            return this.f4163h[i6 - 1];
        }
        throw new IllegalStateException("JsonWriter is closed.");
    }

    @Override // java.io.Flushable
    public void flush() throws IOException {
        if (this.f4164i == 0) {
            throw new IllegalStateException("JsonWriter is closed.");
        }
        this.f4162e.flush();
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0034  */
    public final void g0(String str) throws IOException {
        String str2;
        String[] strArr = this.f4168m ? f4161r : f4160q;
        Writer writer = this.f4162e;
        writer.write(34);
        int length = str.length();
        int i6 = 0;
        for (int i10 = 0; i10 < length; i10++) {
            char cCharAt = str.charAt(i10);
            if (cCharAt < 128) {
                str2 = strArr[cCharAt];
                if (str2 != null) {
                    if (i6 < i10) {
                        writer.write(str, i6, i10 - i6);
                    }
                    writer.write(str2);
                    i6 = i10 + 1;
                }
            } else {
                if (cCharAt == 8232) {
                    str2 = "\\u2028";
                } else if (cCharAt == 8233) {
                    str2 = "\\u2029";
                }
                if (i6 < i10) {
                    writer.write(str, i6, i10 - i6);
                }
                writer.write(str2);
                i6 = i10 + 1;
            }
        }
        if (i6 < length) {
            writer.write(str, i6, length - i6);
        }
        writer.write(34);
    }

    public void h0(double d3) throws IOException {
        n0();
        if (this.f4167l || !(Double.isNaN(d3) || Double.isInfinite(d3))) {
            N();
            this.f4162e.append((CharSequence) Double.toString(d3));
        } else {
            throw new IllegalArgumentException("Numeric values must be finite, but was " + d3);
        }
    }

    public void i0(long j10) throws IOException {
        n0();
        N();
        this.f4162e.write(Long.toString(j10));
    }

    public void j0(Boolean bool) throws IOException {
        if (bool == null) {
            e0();
            return;
        }
        n0();
        N();
        this.f4162e.write(bool.booleanValue() ? ParserConstants.VALUE_TRUE : "false");
    }

    public void k0(Number number) throws IOException {
        if (number == null) {
            e0();
            return;
        }
        n0();
        String string = number.toString();
        if (!string.equals("-Infinity") && !string.equals("Infinity") && !string.equals("NaN")) {
            Class<?> cls = number.getClass();
            if (!(cls == Integer.class || cls == Long.class || cls == Double.class || cls == Float.class || cls == Byte.class || cls == Short.class || cls == BigDecimal.class || cls == BigInteger.class || cls == AtomicInteger.class || cls == AtomicLong.class) && !f4159p.matcher(string).matches()) {
                throw new IllegalArgumentException("String created by " + cls + " is not a valid JSON number: " + string);
            }
        } else if (!this.f4167l) {
            throw new IllegalArgumentException("Numeric values must be finite, but was ".concat(string));
        }
        N();
        this.f4162e.append((CharSequence) string);
    }

    public void l0(String str) throws IOException {
        if (str == null) {
            e0();
            return;
        }
        n0();
        N();
        g0(str);
    }

    public void m0(boolean z2) throws IOException {
        n0();
        N();
        this.f4162e.write(z2 ? ParserConstants.VALUE_TRUE : "false");
    }

    public final void n0() throws IOException {
        if (this.f4169n != null) {
            int iF0 = f0();
            if (iF0 == 5) {
                this.f4162e.write(44);
            } else if (iF0 != 3) {
                throw new IllegalStateException("Nesting problem.");
            }
            d0();
            this.f4163h[this.f4164i - 1] = 4;
            g0(this.f4169n);
            this.f4169n = null;
        }
    }
}
