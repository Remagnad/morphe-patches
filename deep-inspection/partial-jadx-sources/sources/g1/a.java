package g1;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class a extends IOException {
    public a(androidx.datastore.preferences.protobuf.d0 d0Var) {
        super("Unable to parse preferences proto.", d0Var);
    }

    public a(String str) {
        super(str, null);
    }
}
