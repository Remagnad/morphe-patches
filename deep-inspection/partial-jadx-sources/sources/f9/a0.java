package f9;

import android.content.Context;
import com.android.wm.shell.util.SplitScreenProxyMessenger;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.io.IOException;
import java.util.ArrayList;
import org.json.JSONException;

/* JADX INFO: loaded from: classes.dex */
public final class a0 implements nn.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ c0 f10431a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Context f10432b;

    public a0(c0 c0Var, Context context) {
        this.f10431a = c0Var;
        this.f10432b = context;
    }

    @Override // nn.e
    public final void a(nn.x xVar, nn.a0 a0Var) {
        Context context = this.f10432b;
        gi.k.m(xVar, "call");
        gi.k.m(a0Var, SplitScreenProxyMessenger.KEY_RESPONSE);
        c0 c0Var = this.f10431a;
        nn.c0 c0Var2 = a0Var.f18340m;
        if (c0Var2 == null) {
            LogTagBuildersKt.warn(c0Var, "Response body null");
            return;
        }
        String strU = c0Var2.U();
        try {
            gi.k.l(strU, "s");
            ArrayList arrayListC = c0Var.c(strU);
            String str = c0Var.f10458h;
            if (!arrayListC.isEmpty()) {
                String string = context.getSharedPreferences(str, 0).getString(c0Var.f10459i, "");
                String strB = c0.b(arrayListC);
                if (!gi.k.d(strB, string)) {
                    c0Var.d(strB);
                    context.getSharedPreferences(c0Var.f10461k, 0).edit().putInt(c0Var.f10462l, 0).apply();
                    context.getSharedPreferences(str, 0).edit().putLong(c0Var.f10460j, System.currentTimeMillis()).apply();
                }
            } else {
                LogTagBuildersKt.warn(c0Var, "get no hot words");
            }
        } catch (JSONException e3) {
            LogTagBuildersKt.info(c0Var, "getOnlineHotWords JSONException : " + e3.getMessage());
        }
    }

    @Override // nn.e
    public final void b(nn.x xVar, IOException iOException) {
        gi.k.m(xVar, "call");
        gi.k.m(iOException, "e");
        LogTagBuildersKt.info(this.f10431a, "getOnlineHotWords onFailure : " + iOException.getMessage());
    }
}
