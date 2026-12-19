package sh;

import android.os.Bundle;
import java.util.UUID;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f22555a = "";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d f22556b = new d(0);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f22557c;

    static {
        new b(0);
        new b(1);
    }

    public String a() {
        return this.f22555a;
    }

    public abstract int b();

    public final d c() {
        return this.f22556b;
    }

    public Bundle d() {
        Bundle bundle = new Bundle();
        if (this.f22557c == null) {
            this.f22557c = UUID.randomUUID().toString();
        }
        bundle.putString("key_action_id", this.f22557c);
        bundle.putInt("key_action_type", b());
        bundle.putString("key_template_id", a());
        d dVar = this.f22556b;
        dVar.getClass();
        Bundle bundle2 = new Bundle();
        bundle2.putBoolean("dex_mode", dVar.f22559b);
        bundle.putBundle("command_param", bundle2);
        return bundle;
    }
}
