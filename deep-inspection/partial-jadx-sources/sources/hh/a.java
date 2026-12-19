package hh;

import android.content.Context;
import android.os.Bundle;
import ch.c;
import com.honeyspace.common.log.LoggingConstants;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {
    public abstract Object a();

    public abstract b b(String str);

    public final Bundle c(Context context, String str, String str2, Bundle bundle) {
        b bVarB = b(str);
        if (bVarB != null) {
            return bVarB.a(context, a(), str2, bundle);
        }
        c.c(LoggingConstants.VALUE_A, "handleRequest can't find method:" + str);
        return null;
    }
}
