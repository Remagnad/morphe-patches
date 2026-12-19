package androidx.datastore.preferences.protobuf;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'EF2' uses external variables
	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes.dex */
public class c2 {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final y1 f1737i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final z1 f1738j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final a2 f1739k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ c2[] f1740l;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d2 f1741e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f1742h;

    /* JADX INFO: Fake field, exist only in values array */
    c2 EF0;

    /* JADX INFO: Fake field, exist only in values array */
    c2 EF1;

    /* JADX INFO: Fake field, exist only in values array */
    c2 EF2;

    static {
        c2 c2Var = new c2("DOUBLE", 0, d2.f1749k, 1);
        c2 c2Var2 = new c2("FLOAT", 1, d2.f1748j, 5);
        d2 d2Var = d2.f1747i;
        c2 c2Var3 = new c2("INT64", 2, d2Var, 0);
        c2 c2Var4 = new c2("UINT64", 3, d2Var, 0);
        d2 d2Var2 = d2.f1746h;
        c2 c2Var5 = new c2("INT32", 4, d2Var2, 0);
        c2 c2Var6 = new c2("FIXED64", 5, d2Var, 1);
        c2 c2Var7 = new c2("FIXED32", 6, d2Var2, 5);
        c2 c2Var8 = new c2("BOOL", 7, d2.f1750l, 0);
        y1 y1Var = new y1();
        f1737i = y1Var;
        d2 d2Var3 = d2.f1754p;
        z1 z1Var = new z1(d2Var3);
        f1738j = z1Var;
        a2 a2Var = new a2(d2Var3);
        f1739k = a2Var;
        final d2 d2Var4 = d2.f1752n;
        f1740l = new c2[]{c2Var, c2Var2, c2Var3, c2Var4, c2Var5, c2Var6, c2Var7, c2Var8, y1Var, z1Var, a2Var, new c2(d2Var4) { // from class: androidx.datastore.preferences.protobuf.b2
        }, new c2("UINT32", 12, d2Var2, 0), new c2("ENUM", 13, d2.f1753o, 0), new c2("SFIXED32", 14, d2Var2, 5), new c2("SFIXED64", 15, d2Var, 1), new c2("SINT32", 16, d2Var2, 0), new c2("SINT64", 17, d2Var, 0)};
    }

    public c2(String str, int i6, d2 d2Var, int i10) {
        super(str, i6);
        this.f1741e = d2Var;
        this.f1742h = i10;
    }

    public static c2 valueOf(String str) {
        return (c2) Enum.valueOf(c2.class, str);
    }

    public static c2[] values() {
        return (c2[]) f1740l.clone();
    }
}
