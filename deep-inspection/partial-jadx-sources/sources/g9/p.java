package g9;

import android.content.pm.ShortcutInfo;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.Log;
import androidx.lifecycle.CoroutineLiveDataKt;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.ShortcutDataSource;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.TimeoutKt;

/* JADX INFO: loaded from: classes.dex */
public final class p extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f11919k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f11920l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final f9.t0 f11921m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ShortcutDataSource f11922n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f11923o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f11924p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final long f11925q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f11926r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(String str, String str2, String str3, f9.t0 t0Var, ShortcutDataSource shortcutDataSource, String str4) {
        super("PREDICT_CONTENTS", str);
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        this.f11919k = str2;
        this.f11920l = str3;
        this.f11921m = t0Var;
        this.f11922n = shortcutDataSource;
        this.f11923o = str4;
        this.f11924p = "PredictEngineShortCut";
        this.f11925q = CoroutineLiveDataKt.DEFAULT_TIMEOUT;
        this.f11926r = 5;
    }

    public static final ArrayList j(p pVar) {
        pVar.getClass();
        try {
            ArrayList arrayList = new ArrayList();
            for (ShortcutInfo shortcutInfo : pVar.f11922n.getShortcutList(pVar.f11919k, UserHandleWrapper.INSTANCE.getUserHandle(UserHandle.semGetMyUserId()), 9, pVar.f11923o)) {
                if (arrayList.size() >= pVar.f11926r) {
                    return arrayList;
                }
                CharSequence shortLabel = !TextUtils.isEmpty(shortcutInfo.getShortLabel()) ? shortcutInfo.getShortLabel() : shortcutInfo.getLongLabel();
                c9.c cVar = new c9.c();
                gi.k.k(shortLabel, "null cannot be cast to non-null type kotlin.String");
                cVar.i((String) shortLabel);
                cVar.l(shortcutInfo);
                arrayList.add(cVar);
            }
            return arrayList;
        } catch (Exception e3) {
            Log.i(pVar.f11924p, "error : " + e3);
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        n nVar;
        if (continuation instanceof n) {
            nVar = (n) continuation;
            int i6 = nVar.f11883j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                nVar.f11883j = i6 - Integer.MIN_VALUE;
            } else {
                nVar = new n(this, continuation);
            }
        } else {
            nVar = new n(this, continuation);
        }
        Object objWithTimeoutOrNull = nVar.f11881h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = nVar.f11883j;
        if (i10 == 0) {
            uh.a.l0(objWithTimeoutOrNull);
            if (!this.f11921m.d()) {
                return uh.a.O(new c9.v0("PREDICT_CONTENTS", this.f11733h));
            }
            o oVar = new o(this, null);
            nVar.f11880e = this;
            nVar.f11883j = 1;
            objWithTimeoutOrNull = TimeoutKt.withTimeoutOrNull(this.f11925q, oVar, nVar);
            if (objWithTimeoutOrNull == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = nVar.f11880e;
            uh.a.l0(objWithTimeoutOrNull);
        }
        Object v0Var = (c9.w0) objWithTimeoutOrNull;
        if (v0Var == null) {
            v0Var = new c9.v0("PREDICT_CONTENTS", this.f11733h);
        }
        return uh.a.O(v0Var);
    }
}
