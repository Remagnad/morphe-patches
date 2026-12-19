package th;

import android.os.Bundle;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends b {
    public c(Bundle bundle) {
        super(bundle);
        bundle.getInt("key_current_active_mode");
        bundle.getInt("key_mode_flags");
        bundle.getString("key_media_info");
    }

    @Override // th.b
    public final int a() {
        return 7;
    }
}
