package g4;

import d4.f;
import d4.j;
import d4.k;
import d4.o;
import d4.r;
import java.util.List;
import w0.h;

/* JADX INFO: loaded from: classes.dex */
public final class a extends h {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f11581i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(List list, int i6) {
        super(4, list);
        this.f11581i = i6;
    }

    @Override // g4.e
    public final d4.e o() {
        int i6 = this.f11581i;
        Object obj = this.f24615h;
        switch (i6) {
            case 0:
                return new f((List) obj);
            case 1:
                return new j((List) obj, 0);
            case 2:
                return new k((List) obj);
            case 3:
                return new j((List) obj, 1);
            case 4:
                return new j((List) obj, 2);
            case 5:
                return new o((List) obj);
            default:
                return new r((List) obj);
        }
    }
}
