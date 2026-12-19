package g9;

import android.accounts.Account;
import android.accounts.AccountManager;
import androidx.lifecycle.CoroutineLiveDataKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.TimeoutKt;

/* JADX INFO: loaded from: classes.dex */
public final class k0 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f11808k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f11809l;

    public k0(String str) {
        super("com.android.vending/", str);
        this.f11808k = "com.google";
        this.f11809l = "SearchEngineAppStoreGoogle";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        g0 g0Var;
        if (continuation instanceof g0) {
            g0Var = (g0) continuation;
            int i6 = g0Var.f11755j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                g0Var.f11755j = i6 - Integer.MIN_VALUE;
            } else {
                g0Var = new g0(this, continuation);
            }
        } else {
            g0Var = new g0(this, continuation);
        }
        Object objWithTimeoutOrNull = g0Var.f11753h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = g0Var.f11755j;
        if (i10 == 0) {
            uh.a.l0(objWithTimeoutOrNull);
            vVar.getClass();
            String str = this.f11808k;
            gi.k.m(str, "accountType");
            Account[] accountsByType = AccountManager.get(vVar.f12006a).getAccountsByType(str);
            gi.k.l(accountsByType, "get(context).getAccountsByType(accountType)");
            if (!(!(accountsByType.length == 0))) {
                return uh.a.O(new c9.v0("com.android.vending/", this.f11733h));
            }
            h0 h0Var = new h0(this, vVar, null);
            g0Var.f11752e = this;
            g0Var.f11755j = 1;
            objWithTimeoutOrNull = TimeoutKt.withTimeoutOrNull(CoroutineLiveDataKt.DEFAULT_TIMEOUT, h0Var, g0Var);
            if (objWithTimeoutOrNull == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = g0Var.f11752e;
            uh.a.l0(objWithTimeoutOrNull);
        }
        Object v0Var = (c9.w0) objWithTimeoutOrNull;
        if (v0Var == null) {
            v0Var = new c9.v0("com.android.vending/", this.f11733h);
        }
        return uh.a.O(v0Var);
    }
}
