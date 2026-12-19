package jn;

import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15823e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f15824h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ q0(r0 r0Var, int i6) {
        super(0);
        this.f15823e = i6;
        this.f15824h = r0Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        ArrayList arrayList;
        gn.b[] bVarArrTypeParametersSerializers;
        gn.b[] bVarArrChildSerializers;
        int i6 = this.f15823e;
        int i10 = 0;
        r0 r0Var = this.f15824h;
        switch (i6) {
            case 0:
                return Integer.valueOf(t5.f.u(r0Var, r0Var.j()));
            case 1:
                v vVar = r0Var.f15837j;
                return (vVar == null || (bVarArrChildSerializers = vVar.childSerializers()) == null) ? new gn.b[0] : bVarArrChildSerializers;
            case 2:
                r0Var.getClass();
                HashMap map = new HashMap();
                String[] strArr = r0Var.f15829b;
                int length = strArr.length;
                while (i10 < length) {
                    map.put(strArr[i10], Integer.valueOf(i10));
                    i10++;
                }
                return map;
            default:
                v vVar2 = r0Var.f15837j;
                if (vVar2 == null || (bVarArrTypeParametersSerializers = vVar2.typeParametersSerializers()) == null) {
                    arrayList = null;
                } else {
                    arrayList = new ArrayList(bVarArrTypeParametersSerializers.length);
                    int length2 = bVarArrTypeParametersSerializers.length;
                    while (i10 < length2) {
                        arrayList.add(bVarArrTypeParametersSerializers[i10].getDescriptor());
                        i10++;
                    }
                }
                return tm.a.n(arrayList);
        }
    }
}
