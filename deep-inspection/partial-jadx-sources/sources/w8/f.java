package w8;

import com.honeyspace.data.db.IconDB;

/* JADX INFO: loaded from: classes.dex */
public final class f extends k.d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f24843d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f(IconDB iconDB, int i6) {
        super(iconDB);
        this.f24843d = i6;
    }

    @Override // k.d
    public final String e() {
        switch (this.f24843d) {
            case 0:
                return "DELETE FROM denylist";
            default:
                return "DELETE FROM denylist WHERE length(icon) > (1024*1024)";
        }
    }
}
