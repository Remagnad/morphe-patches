package androidx.profileinstaller;

import android.content.Context;
import f.e;
import java.util.Collections;
import java.util.List;
import n3.b;
import t2.g;

/* JADX INFO: loaded from: classes.dex */
public class ProfileInstallerInitializer implements b {
    @Override // n3.b
    public final Object create(Context context) {
        g.a(new e(9, this, context.getApplicationContext()));
        return new e2.b(7);
    }

    @Override // n3.b
    public final List dependencies() {
        return Collections.emptyList();
    }
}
