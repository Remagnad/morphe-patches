package th;

import android.os.Bundle;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f23062a = new a(0);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f23063b = new a(1);

    public b() {
    }

    public abstract int a();

    public b(Bundle bundle) {
        bundle.getString("key_template_id", "");
    }
}
