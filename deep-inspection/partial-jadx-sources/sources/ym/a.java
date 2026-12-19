package ym;

import java.util.Random;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends d {
    @Override // ym.d
    public final int a() {
        return b().nextInt();
    }

    public abstract Random b();
}
