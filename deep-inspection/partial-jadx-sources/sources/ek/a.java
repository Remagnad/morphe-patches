package ek;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.IntentSender;
import android.util.Log;
import android.view.View;
import cl.p;
import cl.q;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;
import java.lang.reflect.Method;
import k.d;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f9864d;

    public a() {
        super("com.samsung.android.cocktailbar.SemAbsCocktailLoadablePanel$OnCocktailClickHandler");
    }

    @Override // k.d
    public final Object g(Object obj, Method method, Object[] objArr) {
        if (!"onClickHandler".equals(method.getName())) {
            return super.g(obj, method, objArr);
        }
        this.f9864d = obj;
        boolean z2 = false;
        View view = (View) objArr[0];
        PendingIntent pendingIntent = (PendingIntent) objArr[1];
        Context context = view.getContext();
        q qVar = ((p) this).f4688e;
        String strH = hi.a.H(qVar.f4663b);
        SALoggingUtils.setIsPanelClicked(true);
        SALoggingUtils.sendEventLogWithoutSI(qVar.f4662a, SALoggingId.Common.EDGE_PANELS_ACTION, strH);
        try {
            if (!hi.a.c1(pendingIntent, context, null)) {
                try {
                    Log.i("Edge.AbstractProxyReflection", "onClickHandler() send PendingIntent " + pendingIntent);
                    context.startIntentSender(pendingIntent.getIntentSender(), new Intent(), 268435456, 268435456, 0, hi.a.y(context));
                } catch (IntentSender.SendIntentException e3) {
                    Log.e("Edge.AbstractProxyReflection", "Cannot send pending intent: ", e3);
                } catch (Exception e10) {
                    Log.e("Edge.AbstractProxyReflection", "Cannot send pending intent due to unknown exception: ", e10);
                }
            }
            z2 = true;
        } catch (IllegalArgumentException e11) {
            Log.e("Edge.AbstractProxyReflection", e11.toString());
        }
        return Boolean.valueOf(z2);
    }
}
