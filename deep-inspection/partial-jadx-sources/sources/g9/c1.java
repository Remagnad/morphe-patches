package g9;

import android.util.Log;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import java.util.ArrayList;
import java.util.Collection;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class c1 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f9.e2 f11691k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f9.t0 f11692l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HoneySystemSource f11693m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final f9.j f11694n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final HoneySharedData f11695o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final PreferenceDataSource f11696p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final f9.f f11697q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f11698r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f11699s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c1(f9.e2 e2Var, f9.t0 t0Var, HoneySystemSource honeySystemSource, f9.j jVar, HoneySharedData honeySharedData, PreferenceDataSource preferenceDataSource, HoneySpaceInfo honeySpaceInfo, f9.f fVar) {
        super("SUGGESTED_APPS", "");
        gi.k.m(e2Var, "suggestedAppManager");
        gi.k.m(t0Var, "preferenceManager");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(jVar, "appLaunchHistoryManager");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(honeySpaceInfo, "honeySpaceInfo");
        gi.k.m(fVar, "appGridManager");
        this.f11691k = e2Var;
        this.f11692l = t0Var;
        this.f11693m = honeySystemSource;
        this.f11694n = jVar;
        this.f11695o = honeySharedData;
        this.f11696p = preferenceDataSource;
        this.f11697q = fVar;
        this.f11698r = "SearchEngineAppSuggestion";
    }

    @Override // g9.f0
    public final Object d(v vVar) {
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new r0(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new u0(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new v0(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new w0(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new x0(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new y0(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new z0(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new a1(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new q0(this, null), 3, null);
        return this.f11735j;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        b1 b1Var;
        c9.w0 v0Var;
        ArrayList arrayList;
        if (continuation instanceof b1) {
            b1Var = (b1) continuation;
            int i6 = b1Var.f11661k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                b1Var.f11661k = i6 - Integer.MIN_VALUE;
            } else {
                b1Var = new b1(this, continuation);
            }
        } else {
            b1Var = new b1(this, continuation);
        }
        Object obj = b1Var.f11659i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = b1Var.f11661k;
        if (i10 == 0) {
            uh.a.l0(obj);
            boolean zF = this.f11692l.f();
            String str = this.f11732e;
            if (zF) {
                c9.w0 w0Var = new c9.w0(str, this.f11733h);
                ArrayList arrayList2 = w0Var.f4272e;
                int i11 = this.f11697q.f10518q;
                b1Var.f11657e = w0Var;
                b1Var.f11658h = arrayList2;
                b1Var.f11661k = 1;
                Object objJ = j(vVar, i11, 2, b1Var);
                if (objJ == coroutine_suspended) {
                    return coroutine_suspended;
                }
                v0Var = w0Var;
                obj = objJ;
                arrayList = arrayList2;
            } else {
                Log.i(this.f11698r, "queryImpl: suggestApps off");
                v0Var = new c9.v0(str, this.f11733h);
            }
            return uh.a.O(v0Var);
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        arrayList = b1Var.f11658h;
        v0Var = b1Var.f11657e;
        uh.a.l0(obj);
        arrayList.addAll((Collection) obj);
        return uh.a.O(v0Var);
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0071  */
    /* JADX WARN: Code duplicated, block: B:24:0x0086  */
    /* JADX WARN: Code duplicated, block: B:27:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:29:0x00bb A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:30:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:32:0x00be A[DONT_INVERT, PHI: r2 r4 r10 r11 r12 r13
      0x00be: PHI (r2v3 g9.v) = (r2v2 g9.v), (r2v4 g9.v) binds: [B:23:0x0084, B:31:0x00bd] A[DONT_GENERATE, DONT_INLINE]
      0x00be: PHI (r4v3 g9.c1) = (r4v2 g9.c1), (r4v4 g9.c1) binds: [B:23:0x0084, B:31:0x00bd] A[DONT_GENERATE, DONT_INLINE]
      0x00be: PHI (r10v6 java.lang.Object) = (r10v5 java.lang.Object), (r10v7 java.lang.Object) binds: [B:23:0x0084, B:31:0x00bd] A[DONT_GENERATE, DONT_INLINE]
      0x00be: PHI (r11v10 java.util.Iterator) = (r11v3 java.util.Iterator), (r11v11 java.util.Iterator) binds: [B:23:0x0084, B:31:0x00bd] A[DONT_GENERATE, DONT_INLINE]
      0x00be: PHI (r12v6 java.util.Collection) = (r12v3 java.util.Collection), (r12v7 java.util.Collection) binds: [B:23:0x0084, B:31:0x00bd] A[DONT_GENERATE, DONT_INLINE]
      0x00be: PHI (r13v13 boolean) = (r13v12 boolean), (r13v14 boolean) binds: [B:23:0x0084, B:31:0x00bd] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:33:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x0084 -> B:32:0x00be). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:30:0x00bc -> B:31:0x00bd). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object j(g9.v r10, int r11, int r12, kotlin.coroutines.Continuation r13) {
        /*
            Method dump skipped, instruction units count: 281
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: g9.c1.j(g9.v, int, int, kotlin.coroutines.Continuation):java.lang.Object");
    }
}
