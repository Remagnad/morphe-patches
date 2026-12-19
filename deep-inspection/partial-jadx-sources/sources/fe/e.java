package fe;

import f3.d0;
import f3.m;
import k3.j;
import ui.i;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends m {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f11178d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f11179e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e(Object obj, d0 d0Var, int i6) {
        super(d0Var, 0);
        this.f11178d = i6;
        this.f11179e = obj;
    }

    @Override // k.d
    public final String e() {
        switch (this.f11178d) {
            case 0:
                return "DELETE FROM `tasklock` WHERE `lock_id` = ?";
            case 1:
                return "UPDATE OR ABORT `item` SET `id` = ?,`container_id` = ?,`type` = ?,`position` = ?,`component_name` = ?,`user_id` = ?,`label` = ?,`color_index` = ?,`options` = ?,`intent` = ? WHERE `id` = ?";
            default:
                return "UPDATE OR ABORT `apps` SET `packageName` = ?,`userId` = ?,`count` = ?,`lastUpdate` = ?,`id` = ? WHERE `id` = ?";
        }
    }

    @Override // f3.m
    public final void i(j jVar, Object obj) {
        switch (this.f11178d) {
            case 0:
                String str = ((ee.c) obj).f9711a;
                if (str != null) {
                    jVar.i(1, str);
                } else {
                    jVar.L(1);
                }
                break;
            case 1:
                i iVar = (i) obj;
                jVar.x(1, iVar.f24123a);
                jVar.x(2, iVar.f24124b);
                jVar.x(3, iVar.f24125c);
                jVar.x(4, iVar.f24126d);
                String str2 = iVar.f24127e;
                if (str2 == null) {
                    jVar.L(5);
                } else {
                    jVar.i(5, str2);
                }
                jVar.x(6, iVar.f24128f);
                String str3 = iVar.f24129g;
                if (str3 == null) {
                    jVar.L(7);
                } else {
                    jVar.i(7, str3);
                }
                jVar.x(8, iVar.f24130h);
                jVar.x(9, iVar.f24131i);
                String str4 = iVar.f24132j;
                if (str4 == null) {
                    jVar.L(10);
                } else {
                    jVar.i(10, str4);
                }
                jVar.x(11, iVar.f24123a);
                break;
            default:
                mk.c cVar = (mk.c) obj;
                String str5 = cVar.f17915a;
                if (str5 == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, str5);
                }
                jVar.x(2, cVar.f17916b);
                jVar.x(3, cVar.f17917c);
                jVar.x(4, cVar.f17918d);
                jVar.x(5, cVar.f17919e);
                jVar.x(6, cVar.f17919e);
                break;
        }
    }
}
