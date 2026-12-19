package cc;

import java.util.ArrayList;
import java.util.List;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ List f4502e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ float f4503h = 0.0f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(List list) {
        super(0);
        this.f4502e = list;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int size = this.f4502e.size();
        ArrayList arrayList = new ArrayList(size);
        for (int i6 = 0; i6 < size; i6++) {
            float[] fArr = new float[8];
            for (int i10 = 0; i10 < 8; i10++) {
                fArr[i10] = this.f4503h;
            }
            arrayList.add(fArr);
        }
        return arrayList;
    }
}
