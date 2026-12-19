package w8;

import com.honeyspace.sdk.database.entity.SpaceData;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends f3.m {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f24842d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e0(f3.d0 d0Var, int i6) {
        super(d0Var, 0);
        this.f24842d = i6;
    }

    @Override // k.d
    public final String e() {
        switch (this.f24842d) {
            case 0:
                return "DELETE FROM `space` WHERE `db_name` = ?";
            default:
                return "UPDATE OR ABORT `space` SET `db_name` = ?,`title` = ?,`unique_key` = ?,`package_name` = ? WHERE `db_name` = ?";
        }
    }

    @Override // f3.m
    public final /* bridge */ /* synthetic */ void i(k3.j jVar, Object obj) {
        switch (this.f24842d) {
            case 0:
                m(jVar, (SpaceData) obj);
                break;
            default:
                m(jVar, (SpaceData) obj);
                break;
        }
    }

    public final void m(k3.j jVar, SpaceData spaceData) {
        switch (this.f24842d) {
            case 0:
                if (spaceData.getDbName() != null) {
                    jVar.i(1, spaceData.getDbName());
                } else {
                    jVar.L(1);
                }
                break;
            default:
                if (spaceData.getDbName() == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, spaceData.getDbName());
                }
                if (spaceData.getTitle() == null) {
                    jVar.L(2);
                } else {
                    jVar.i(2, spaceData.getTitle());
                }
                if (spaceData.getUniqueKey() == null) {
                    jVar.L(3);
                } else {
                    jVar.i(3, spaceData.getUniqueKey());
                }
                if (spaceData.getPackageName() == null) {
                    jVar.L(4);
                } else {
                    jVar.i(4, spaceData.getPackageName());
                }
                if (spaceData.getDbName() != null) {
                    jVar.i(5, spaceData.getDbName());
                } else {
                    jVar.L(5);
                }
                break;
        }
    }
}
