package q7;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public abstract class w0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final u0 f20779e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final v0 f20780h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ w0[] f20781i;

    static {
        u0 u0Var = new u0();
        f20779e = u0Var;
        v0 v0Var = new v0();
        f20780h = v0Var;
        f20781i = new w0[]{u0Var, v0Var};
    }

    public w0(String str, int i6) {
        super(str, i6);
    }

    public static w0 valueOf(String str) {
        return (w0) Enum.valueOf(w0.class, str);
    }

    public static w0[] values() {
        return (w0[]) f20781i.clone();
    }

    public abstract int a(x0 x0Var);

    public abstract long b(x0 x0Var);
}
