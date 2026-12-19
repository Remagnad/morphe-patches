package u7;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b[] f23700a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w7.b f23701b;

    public c(b[] bVarArr) {
        this.f23700a = (b[]) bVarArr.clone();
        this.f23701b = new w7.b(bVarArr.length);
        for (int i6 = 0; i6 < bVarArr.length; i6++) {
            this.f23701b.g(i6, bVarArr[i6].f23698b);
        }
    }

    public final boolean equals(Object obj) {
        return (obj instanceof c) && Arrays.equals(((c) obj).f23700a, this.f23700a);
    }

    public final int hashCode() {
        return Arrays.hashCode(this.f23700a);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        int i6 = 0;
        while (true) {
            b[] bVarArr = this.f23700a;
            if (i6 >= bVarArr.length) {
                return sb2.toString();
            }
            if (i6 > 0) {
                sb2.append(", ");
            }
            sb2.append(bVarArr[i6]);
            i6++;
        }
    }
}
