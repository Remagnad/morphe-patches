package c;

import android.content.Intent;
import androidx.activity.i;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class c extends a {
    @Override // c.a
    public final Intent a(i iVar, Object obj) {
        Intent intent = (Intent) obj;
        k.m(iVar, "context");
        k.m(intent, "input");
        return intent;
    }

    @Override // c.a
    public final Object c(Intent intent, int i6) {
        return new androidx.activity.result.a(intent, i6);
    }
}
