package ln;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f17320a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f17321b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f17322c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f17323d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f17324e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f17325f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f17326g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f17327h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f17328i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f17329j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mn.a f17330k;

    public c(boolean z2, boolean z3, boolean z9, boolean z10, boolean z11, String str, boolean z12, boolean z13, String str2, boolean z14, mn.a aVar) {
        gi.k.m(str, "prettyPrintIndent");
        gi.k.m(str2, "classDiscriminator");
        gi.k.m(aVar, "serializersModule");
        this.f17320a = z2;
        this.f17321b = z3;
        this.f17322c = z9;
        this.f17323d = z10;
        this.f17324e = z11;
        this.f17325f = str;
        this.f17326g = z12;
        this.f17327h = z13;
        this.f17328i = str2;
        this.f17329j = z14;
        this.f17330k = aVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.f17320a == cVar.f17320a && this.f17321b == cVar.f17321b && this.f17322c == cVar.f17322c && this.f17323d == cVar.f17323d && this.f17324e == cVar.f17324e && gi.k.d(this.f17325f, cVar.f17325f) && this.f17326g == cVar.f17326g && this.f17327h == cVar.f17327h && gi.k.d(this.f17328i, cVar.f17328i) && this.f17329j == cVar.f17329j && gi.k.d(this.f17330k, cVar.f17330k);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0 */
    /* JADX WARN: Type inference failed for: r0v1, types: [int] */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v13, types: [int] */
    /* JADX WARN: Type inference failed for: r1v22 */
    /* JADX WARN: Type inference failed for: r1v23 */
    /* JADX WARN: Type inference failed for: r1v3, types: [int] */
    /* JADX WARN: Type inference failed for: r1v5, types: [int] */
    /* JADX WARN: Type inference failed for: r1v7, types: [int] */
    /* JADX WARN: Type inference failed for: r1v9, types: [int] */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v11 */
    /* JADX WARN: Type inference failed for: r2v12 */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v14 */
    /* JADX WARN: Type inference failed for: r2v15 */
    /* JADX WARN: Type inference failed for: r2v16 */
    /* JADX WARN: Type inference failed for: r2v17 */
    /* JADX WARN: Type inference failed for: r2v18 */
    /* JADX WARN: Type inference failed for: r2v3, types: [int] */
    /* JADX WARN: Type inference failed for: r2v5, types: [int] */
    /* JADX WARN: Type inference failed for: r2v7, types: [int] */
    /* JADX WARN: Type inference failed for: r3v12 */
    /* JADX WARN: Type inference failed for: r3v13 */
    /* JADX WARN: Type inference failed for: r3v15 */
    /* JADX WARN: Type inference failed for: r3v16 */
    /* JADX WARN: Type inference failed for: r3v4, types: [int] */
    /* JADX WARN: Type inference failed for: r3v6, types: [int] */
    public final int hashCode() {
        boolean z2 = this.f17320a;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = r10 * 31;
        boolean z3 = this.f17321b;
        ?? r11 = z3;
        if (z3) {
            r11 = 1;
        }
        int i10 = (i6 + r11) * 31;
        boolean z9 = this.f17322c;
        ?? r12 = z9;
        if (z9) {
            r12 = 1;
        }
        int i11 = (i10 + r12) * 31;
        boolean z10 = this.f17323d;
        ?? r13 = z10;
        if (z10) {
            r13 = 1;
        }
        int i12 = (i11 + r13) * 31;
        boolean z11 = this.f17324e;
        ?? r14 = z11;
        if (z11) {
            r14 = 1;
        }
        int i13 = (i12 + r14) * 31;
        String str = this.f17325f;
        int iHashCode = (i13 + (str != null ? str.hashCode() : 0)) * 31;
        boolean z12 = this.f17326g;
        ?? r15 = z12;
        if (z12) {
            r15 = 1;
        }
        int i14 = (iHashCode + r15) * 31;
        boolean z13 = this.f17327h;
        ?? r16 = z13;
        if (z13) {
            r16 = 1;
        }
        int i15 = (i14 + r16) * 31;
        String str2 = this.f17328i;
        int iHashCode2 = (i15 + (str2 != null ? str2.hashCode() : 0)) * 31;
        boolean z14 = this.f17329j;
        int i16 = (iHashCode2 + (z14 ? 1 : z14)) * 31;
        mn.a aVar = this.f17330k;
        return i16 + (aVar != null ? aVar.hashCode() : 0);
    }

    public final String toString() {
        return "JsonConf(encodeDefaults=" + this.f17320a + ", ignoreUnknownKeys=" + this.f17321b + ", isLenient=" + this.f17322c + ", allowStructuredMapKeys=" + this.f17323d + ", prettyPrint=" + this.f17324e + ", prettyPrintIndent=" + this.f17325f + ", coerceInputValues=" + this.f17326g + ", useArrayPolymorphism=" + this.f17327h + ", classDiscriminator=" + this.f17328i + ", allowSpecialFloatingPointValues=" + this.f17329j + ", serializersModule=" + this.f17330k + ")";
    }
}
