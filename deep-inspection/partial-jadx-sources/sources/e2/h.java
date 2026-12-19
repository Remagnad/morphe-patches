package e2;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'j' uses external variables
	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes.dex */
public final class h implements g {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final h f9202j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final h f9203k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final h f9204l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final h f9205m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final h f9206n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final h f9207o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final h f9208p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final h f9209q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final /* synthetic */ h[] f9210r;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final h2.b f9211e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final g2.a f9212h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final androidx.picker.features.composable.widget.d f9213i;

    static {
        g2.a aVar = g2.a.Icon;
        h hVar = new h("TextOnly", 0, null, aVar, null);
        f9202j = hVar;
        h hVar2 = new h("Switch", 1, null, aVar, androidx.picker.features.composable.widget.d.Switch);
        f9203k = hVar2;
        h hVar3 = new h("AllSwitch", 2, null, null, androidx.picker.features.composable.widget.d.AllAppsSwitch);
        f9204l = hVar3;
        h2.b bVar = h2.b.CheckBox;
        h hVar4 = new h("CheckBox", 3, bVar, aVar, null);
        f9205m = hVar4;
        androidx.picker.features.composable.widget.d dVar = androidx.picker.features.composable.widget.d.Action;
        h hVar5 = new h("CheckBox_Action", 4, bVar, aVar, dVar);
        f9206n = hVar5;
        h hVar6 = new h("CheckBox_Expander", 5, bVar, aVar, androidx.picker.features.composable.widget.d.Expander);
        f9207o = hVar6;
        h2.b bVar2 = h2.b.Radio;
        h hVar7 = new h("Radio", 6, bVar2, aVar, null);
        f9208p = hVar7;
        h hVar8 = new h("Radio_Action", 7, bVar2, aVar, dVar);
        f9209q = hVar8;
        f9210r = new h[]{hVar, hVar2, hVar3, hVar4, hVar5, hVar6, hVar7, hVar8};
    }

    public h(String str, int i6, h2.b bVar, g2.a aVar, androidx.picker.features.composable.widget.d dVar) {
        super(str, i6);
        this.f9211e = bVar;
        this.f9212h = aVar;
        this.f9213i = dVar;
    }

    public static h valueOf(String str) {
        return (h) Enum.valueOf(h.class, str);
    }

    public static h[] values() {
        return (h[]) f9210r.clone();
    }

    @Override // e2.g
    public final e a() {
        return this.f9211e;
    }

    @Override // e2.g
    public final e b() {
        return this.f9213i;
    }

    @Override // e2.g
    public final e c() {
        return this.f9212h;
    }

    @Override // e2.g
    public final e d() {
        return androidx.picker.features.composable.title.a.Title;
    }
}
