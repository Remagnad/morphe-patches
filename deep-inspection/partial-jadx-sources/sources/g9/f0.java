package g9;

import android.content.ComponentName;
import android.content.pm.PackageManager;
import android.os.UserHandle;
import android.util.Log;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public abstract class f0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f11732e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f11733h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f11734i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final MutableSharedFlow f11735j;

    public f0(String str, String str2) {
        gi.k.m(str, "informantKey");
        gi.k.m(str2, "keyword");
        this.f11732e = str;
        this.f11733h = str2;
        this.f11734i = "SearchEngine";
        this.f11735j = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
    }

    public final String a() {
        return this.f11732e;
    }

    public String b() {
        return this.f11733h;
    }

    public final boolean c(v vVar, ComponentName componentName, int i6) {
        gi.k.m(vVar, "searchContext");
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        String str = this.f11734i;
        try {
            PackageManager packageManager = (i6 == 0 ? vVar.b() : vVar.b().semCreatePackageContextAsUser(componentName.getPackageName(), 0, UserHandle.semOf(i6))).getPackageManager();
            packageManager.getActivityInfo(componentName, 0);
            int applicationEnabledSetting = packageManager.getApplicationEnabledSetting(componentName.getPackageName());
            Log.i(str, "isComponentInApps() packageName : " + componentName.getPackageName() + " / className : " + componentName.getClassName() + " / userId : " + i6 + " / enable true / enabledSetting " + applicationEnabledSetting);
            return true;
        } catch (Exception e3) {
            Log.e(str, "isComponentInApps() " + e3 + " / packageName : " + componentName.getPackageName() + " / userId : " + i6);
            return false;
        }
    }

    public Object d(v vVar) {
        return null;
    }

    public List e() {
        return uh.a.O(this.f11732e);
    }

    public final Flow f(v vVar) {
        return FlowKt.m227catch(FlowKt.flow(new z(vVar, this, null)), new a0(this, null));
    }

    public abstract Object g(v vVar, Continuation continuation);

    public void h(String str) {
        this.f11733h = str;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object i(v vVar, Continuation continuation) {
        b0 b0Var;
        if (continuation instanceof b0) {
            b0Var = (b0) continuation;
            int i6 = b0Var.f11656k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                b0Var.f11656k = i6 - Integer.MIN_VALUE;
            } else {
                b0Var = new b0(this, continuation);
            }
        } else {
            b0Var = new b0(this, continuation);
        }
        Object objD = b0Var.f11654i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = b0Var.f11656k;
        if (i10 == 0) {
            uh.a.l0(objD);
            b0Var.f11652e = this;
            b0Var.f11653h = vVar;
            b0Var.f11656k = 1;
            objD = d(vVar);
            if (objD == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            vVar = b0Var.f11653h;
            this = b0Var.f11652e;
            uh.a.l0(objD);
        }
        Flow flow = (Flow) objD;
        if (flow != null) {
            return FlowKt.flow(new e0(flow, this, vVar, null));
        }
        return null;
    }
}
