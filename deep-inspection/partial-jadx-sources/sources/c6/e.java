package c6;

import com.google.gson.internal.m;
import com.google.gson.n;

/* JADX INFO: loaded from: classes.dex */
public final class e implements m {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4131e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f4132h;

    public /* synthetic */ e() {
    }

    public /* synthetic */ e(String str, int i6) {
        this.f4131e = i6;
        this.f4132h = str;
    }

    @Override // com.google.gson.internal.m
    public Object e() {
        int i6 = this.f4131e;
        String str = this.f4132h;
        switch (i6) {
            case 0:
                throw new n(str);
            default:
                throw new n(str);
        }
    }
}
