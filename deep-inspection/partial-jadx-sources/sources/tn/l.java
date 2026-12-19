package tn;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends on.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f23404h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f23405i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ u f23406j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(u uVar, Object[] objArr, int i6, ArrayList arrayList, boolean z2) {
        super("OkHttp %s Push Headers[%s]", objArr);
        this.f23406j = uVar;
        this.f23404h = i6;
        this.f23405i = arrayList;
    }

    @Override // on.a
    public final void a() {
        this.f23406j.f23439p.getClass();
        try {
            this.f23406j.w.c0(this.f23404h, b.CANCEL);
            synchronized (this.f23406j) {
                this.f23406j.f23447y.remove(Integer.valueOf(this.f23404h));
            }
        } catch (IOException unused) {
        }
    }
}
