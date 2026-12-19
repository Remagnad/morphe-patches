package db;

import cb.n;
import java.util.ArrayList;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: loaded from: classes2.dex */
public interface a {
    void a(int i6, ArrayList arrayList);

    void b(n nVar, int i6);

    void c(n nVar, String str);

    void d(int i6, String str);

    int e();

    void f(int i6, int i10, int i11);

    void g(n nVar, int i6);

    Flow get(int i6);

    Flow getPackageUpdateEvent();
}
