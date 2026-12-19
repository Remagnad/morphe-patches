package com.google.gson.internal;

/* JADX INFO: loaded from: classes.dex */
public final class h extends j {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f5722k = 0;

    public h(i iVar) {
        super((l) iVar.f5724h);
    }

    @Override // java.util.Iterator
    public final Object next() {
        switch (this.f5722k) {
            case 0:
                return a();
            default:
                return a().f5734l;
        }
    }

    public h(i iVar, int i6) {
        super((l) iVar.f5724h);
    }
}
