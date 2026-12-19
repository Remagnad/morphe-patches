package y0;

import android.view.ViewGroup;
import java.util.Iterator;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/* JADX INFO: loaded from: classes.dex */
public final class b1 implements cn.j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25824a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f25825b;

    public /* synthetic */ b1(int i6, Object obj) {
        this.f25824a = i6;
        this.f25825b = obj;
    }

    @Override // cn.j
    public final Iterator iterator() {
        int i6 = this.f25824a;
        Object obj = this.f25825b;
        switch (i6) {
            case 0:
                ViewGroup viewGroup = (ViewGroup) obj;
                gi.k.m(viewGroup, "<this>");
                return new x0.f(1, viewGroup);
            case 1:
                int[] iArr = (int[]) obj;
                gi.k.m(iArr, "array");
                return new x0.g(iArr);
            case 2:
                return ((Iterable) obj).iterator();
            case 3:
                return new nm.s(this);
            case 4:
                um.e eVar = (um.e) obj;
                gi.k.m(eVar, "block");
                cn.k kVar = new cn.k();
                kVar.f4718j = IntrinsicsKt.createCoroutineUnintercepted(eVar, kVar, kVar);
                return kVar;
            default:
                return (Iterator) obj;
        }
    }

    public b1(b1 b1Var) {
        this.f25824a = 3;
        this.f25825b = b1Var;
    }
}
