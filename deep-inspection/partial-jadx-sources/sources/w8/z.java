package w8;

/* JADX INFO: loaded from: classes.dex */
public final class z extends k.d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f24913d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ z(f3.d0 d0Var, int i6) {
        super(d0Var);
        this.f24913d = i6;
    }

    @Override // k.d
    public final String e() {
        switch (this.f24913d) {
            case 0:
                return "DELETE FROM item";
            case 1:
                return "DELETE FROM item_group";
            case 2:
                return "DELETE FROM multi_display_position";
            case 3:
                return "UPDATE item SET icon = null WHERE length(icon) > (1024*1024)";
            default:
                return "UPDATE item SET icon = null";
        }
    }
}
