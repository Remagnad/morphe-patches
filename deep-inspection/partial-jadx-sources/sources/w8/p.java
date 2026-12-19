package w8;

/* JADX INFO: loaded from: classes.dex */
public final class p extends k.d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f24883d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ p(f3.d0 d0Var, int i6) {
        super(d0Var);
        this.f24883d = i6;
    }

    @Override // k.d
    public final String e() {
        switch (this.f24883d) {
            case 0:
                return "DELETE FROM home";
            case 1:
                return "DELETE FROM frontHome WHERE component_name LIKE ?";
            case 2:
                return "DELETE FROM frontHome";
            case 3:
                return "DELETE FROM apps WHERE component_name LIKE ?";
            case 4:
                return "DELETE FROM apps";
            default:
                return "DELETE FROM home WHERE component_name LIKE ?";
        }
    }
}
