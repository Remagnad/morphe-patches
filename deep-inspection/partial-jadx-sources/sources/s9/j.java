package s9;

import android.content.ComponentName;
import android.content.pm.ShortcutInfo;
import android.graphics.Bitmap;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class j extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f22195e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public kotlin.jvm.internal.z f22196h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f22197i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ int f22198j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ c9.i0 f22199k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ c9.w0 f22200l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ i0 f22201m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(c9.w0 w0Var, i0 i0Var, Continuation continuation) {
        super(3, continuation);
        this.f22200l = w0Var;
        this.f22201m = i0Var;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        int iIntValue = ((Number) obj).intValue();
        j jVar = new j(this.f22200l, this.f22201m, (Continuation) obj3);
        jVar.f22198j = iIntValue;
        jVar.f22199k = (c9.i0) obj2;
        return jVar.invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        c9.i0 i0Var;
        Object objC;
        int i6;
        String str;
        kotlin.jvm.internal.z zVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f22197i;
        i0 i0Var2 = this.f22201m;
        if (i10 == 0) {
            uh.a.l0(obj);
            int i11 = this.f22198j;
            i0Var = this.f22199k;
            gi.k.k(i0Var, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppOptionsContent");
            String strD = i0Var.d();
            kotlin.jvm.internal.z zVar2 = new kotlin.jvm.internal.z();
            c9.w0 w0Var = this.f22200l;
            c9.w0 w0Var2 = new c9.w0(w0Var.f4268a, w0Var.f4269b);
            zVar2.f16619e = w0Var2;
            ShortcutInfo shortcutInfo = ((c9.c) i0Var).f4182m;
            if (shortcutInfo != null) {
                c9.w0 w0Var3 = new c9.w0(w0Var2.f4268a, w0Var2.f4269b);
                String str2 = shortcutInfo.getPackage();
                gi.k.l(str2, "info.`package`");
                w0Var3.f4273f = str2;
                ComponentName activity = shortcutInfo.getActivity();
                w0Var3.f4274g = String.valueOf(activity != null ? activity.getClassName() : null);
                w0Var3.f4277j = new ComponentName(w0Var3.f4273f, w0Var3.f4274g);
                zVar2.f16619e = w0Var3;
            }
            g gVar = i0Var2.f22181h;
            c9.w0 w0Var4 = (c9.w0) zVar2.f16619e;
            boolean zD = i0Var2.f22182i.d();
            this.f22199k = i0Var;
            this.f22195e = strD;
            this.f22196h = zVar2;
            this.f22198j = i11;
            this.f22197i = 1;
            objC = gVar.c(i0Var2.f22180e, w0Var4, zD, this);
            if (objC == coroutine_suspended) {
                return coroutine_suspended;
            }
            i6 = i11;
            str = strD;
            zVar = zVar2;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i12 = this.f22198j;
            zVar = this.f22196h;
            String str3 = this.f22195e;
            c9.i0 i0Var3 = this.f22199k;
            uh.a.l0(obj);
            i0Var = i0Var3;
            i6 = i12;
            str = str3;
            objC = obj;
        }
        IconAndLabel iconAndLabel = (IconAndLabel) objC;
        String strValueOf = String.valueOf(iconAndLabel != null ? iconAndLabel.getLabel() : null);
        String str4 = ((c9.w0) zVar.f16619e).f4268a;
        w9.d dVar = i0Var2.f22184k;
        Bitmap icon = iconAndLabel != null ? iconAndLabel.getIcon() : null;
        dVar.getClass();
        return new u9.c(0, str4, i6, str, strValueOf, null, null, null, null, ((c9.w0) zVar.f16619e).f4269b, w9.d.a(i0Var2.f22180e, icon), null, null, 0, 0, null, false, i0Var2.f22192s, null, 0, new r.b(i0Var, i0Var2, zVar, i6), 7338464);
    }
}
