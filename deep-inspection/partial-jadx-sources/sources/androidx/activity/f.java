package androidx.activity;

import android.content.Intent;
import android.content.IntentSender;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;

/* JADX INFO: loaded from: classes.dex */
public final class f extends androidx.activity.result.h {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i f648i;

    public f(i iVar) {
        this.f648i = iVar;
    }

    @Override // androidx.activity.result.h
    public final void b(int i6, c.a aVar, Object obj) {
        Bundle bundle;
        i iVar = this.f648i;
        j4.c cVarB = aVar.b(iVar, obj);
        if (cVarB != null) {
            new Handler(Looper.getMainLooper()).post(new a.b(this, i6, cVarB, 1));
            return;
        }
        Intent intentA = aVar.a(iVar, obj);
        if (intentA.getExtras() != null && intentA.getExtras().getClassLoader() == null) {
            intentA.setExtrasClassLoader(iVar.getClassLoader());
        }
        if (intentA.hasExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE")) {
            Bundle bundleExtra = intentA.getBundleExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE");
            intentA.removeExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE");
            bundle = bundleExtra;
        } else {
            bundle = null;
        }
        if ("androidx.activity.result.contract.action.REQUEST_PERMISSIONS".equals(intentA.getAction())) {
            String[] stringArrayExtra = intentA.getStringArrayExtra("androidx.activity.result.contract.extra.PERMISSIONS");
            if (stringArrayExtra == null) {
                stringArrayExtra = new String[0];
            }
            n0.g.e(iVar, stringArrayExtra, i6);
            return;
        }
        if (!"androidx.activity.result.contract.action.INTENT_SENDER_REQUEST".equals(intentA.getAction())) {
            Object obj2 = n0.g.f17990a;
            n0.a.b(iVar, intentA, i6, bundle);
            return;
        }
        androidx.activity.result.k kVar = (androidx.activity.result.k) intentA.getParcelableExtra("androidx.activity.result.contract.extra.INTENT_SENDER_REQUEST");
        try {
            IntentSender intentSender = kVar.f694e;
            Intent intent = kVar.f695h;
            int i10 = kVar.f696i;
            int i11 = kVar.f697j;
            Object obj3 = n0.g.f17990a;
            n0.a.c(iVar, intentSender, i6, intent, i10, i11, 0, bundle);
        } catch (IntentSender.SendIntentException e3) {
            new Handler(Looper.getMainLooper()).post(new a.b(this, i6, e3, 2));
        }
    }
}
