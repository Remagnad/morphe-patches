package ui;

import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ h f24105e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f24106h;

    public /* synthetic */ c(h hVar, ArrayList arrayList) {
        this.f24105e = hVar;
        this.f24106h = arrayList;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        h hVar = this.f24105e;
        hVar.getClass();
        return k9.c.Y0(hVar, this.f24106h, (Continuation) obj);
    }
}
