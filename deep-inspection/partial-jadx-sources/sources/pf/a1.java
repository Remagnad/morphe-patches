package pf;

/* JADX INFO: loaded from: classes2.dex */
public final class a1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final a1 f20007h = new a1(0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final a1 f20008i = new a1(1);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final a1 f20009j = new a1(2);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final a1 f20010k = new a1(3);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final a1 f20011l = new a1(4);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final a1 f20012m = new a1(5);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final a1 f20013n = new a1(6);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final a1 f20014o = new a1(7);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final a1 f20015p = new a1(8);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20016e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a1(int i6) {
        super(0);
        this.f20016e = i6;
    }

    public final hn.g a() {
        switch (this.f20016e) {
            case 4:
                return kn.w.f16603a;
            case 5:
                return kn.p.f16595a;
            case 6:
                return kn.n.f16593a;
            case 7:
                return kn.t.f16601a;
            default:
                return kn.f.f16576a;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f20016e) {
            case 0:
            case 1:
            case 2:
            case 3:
                return nVar;
            case 4:
                return a();
            case 5:
                return a();
            case 6:
                return a();
            case 7:
                return a();
            default:
                return a();
        }
    }
}
