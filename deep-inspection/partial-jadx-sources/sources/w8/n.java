package w8;

import com.honeyspace.data.db.IconDB;

/* JADX INFO: loaded from: classes.dex */
public final class n extends k.d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f24876d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ n(IconDB iconDB, int i6) {
        super(iconDB);
        this.f24876d = i6;
    }

    @Override // k.d
    public final String e() {
        switch (this.f24876d) {
            case 0:
                return "DELETE FROM icon WHERE profile_id = ?";
            case 1:
                return "DELETE FROM icon WHERE component_name = ? AND profile_id = ?";
            case 2:
                return "DELETE FROM icon WHERE component_name LIKE ? || '/%' AND profile_id = ?";
            default:
                return "DELETE FROM icon";
        }
    }
}
