package h8;

import android.content.Context;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySpace;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.source.IconSource;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt;

/* JADX INFO: loaded from: classes.dex */
public final class x2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f12883e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f12884h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f12885i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Object f12886j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Object f12887k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Object f12888l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Object f12889m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f12890n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f12891o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ y2 f12892p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ int f12893q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ Context f12894r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ Window f12895s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ Bundle f12896t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x2(y2 y2Var, int i6, Context context, Window window, Bundle bundle, Continuation continuation) {
        super(2, continuation);
        this.f12892p = y2Var;
        this.f12893q = i6;
        this.f12894r = context;
        this.f12895s = window;
        this.f12896t = bundle;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x2(this.f12892p, this.f12893q, this.f12894r, this.f12895s, this.f12896t, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((x2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:22:0x00e5 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:23:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:27:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:29:0x010b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:32:0x011a  */
    /* JADX WARN: Code duplicated, block: B:34:0x0122  */
    /* JADX WARN: Code duplicated, block: B:37:0x013a  */
    /* JADX WARN: Code duplicated, block: B:39:0x0142  */
    /* JADX WARN: Code duplicated, block: B:42:0x015f  */
    /* JADX WARN: Code duplicated, block: B:44:0x0185 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:45:0x0186  */
    /* JADX WARN: Code duplicated, block: B:46:0x018f  */
    /* JADX WARN: Code duplicated, block: B:48:0x0196  */
    /* JADX WARN: Code duplicated, block: B:50:0x01b5 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:51:0x01b6  */
    /* JADX WARN: Code duplicated, block: B:54:0x01e2 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:55:0x01e3  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        kotlin.jvm.internal.z zVar;
        int i6;
        y2 y2Var;
        Object objA;
        kotlin.jvm.internal.z zVar2;
        IconSource iconSource;
        WeakReference weakReference;
        Context context;
        Context context2;
        WeakReference weakReference2;
        Window window;
        Window window2;
        HoneySpaceManager honeySpaceManager;
        HoneySpace honeySpace;
        Bundle bundle;
        kotlin.jvm.internal.z zVar3;
        HoneySpace honeySpace2;
        Window window3;
        HoneySpaceManager honeySpaceManager2;
        View decorView;
        byte[] bArr;
        HashMap map;
        Integer numBoxInt;
        Object objCreateSpace;
        Map map2;
        int i10;
        View decorView2;
        byte[] bArr2;
        int i11;
        Object obj2;
        Map map3;
        y2 y2Var2;
        Integer num;
        Context context3;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = this.f12891o;
        int i13 = this.f12893q;
        y2 y2Var3 = this.f12892p;
        switch (i12) {
            case 0:
                uh.a.l0(obj);
                zVar = new kotlin.jvm.internal.z();
                Job job = (Job) y2Var3.B.get(Boxing.boxInt(i13));
                if (job != null && job.isActive()) {
                    this.f12883e = zVar;
                    this.f12884h = y2Var3;
                    this.f12890n = i13;
                    this.f12891o = 1;
                    if (JobKt.cancelAndJoin(job, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    i6 = i13;
                    y2Var = y2Var3;
                    this.f12883e = zVar;
                    this.f12884h = zVar;
                    this.f12891o = 2;
                    objA = y2.a(y2Var, i6, this);
                    if (objA == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    zVar2 = zVar;
                    zVar.f16619e = objA;
                    zVar = zVar2;
                    if (y2Var3.f12899e.getIconSource().needToClearIconCache(true)) {
                        iconSource = y2Var3.f12899e.getIconSource();
                        this.f12883e = zVar;
                        this.f12884h = null;
                        this.f12891o = 3;
                        if (iconSource.clearIconCacheAndDB("clear condition in setUIInfo", this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                } else if (y2Var3.f12899e.getIconSource().needToClearIconCache(true)) {
                    iconSource = y2Var3.f12899e.getIconSource();
                    this.f12883e = zVar;
                    this.f12884h = null;
                    this.f12891o = 3;
                    if (iconSource.clearIconCacheAndDB("clear condition in setUIInfo", this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                weakReference = (WeakReference) y2Var3.f12911s.get(Boxing.boxInt(i13));
                if (weakReference != null || (context = (Context) weakReference.get()) == null) {
                    context = this.f12894r;
                }
                context2 = context;
                gi.k.l(context2, "uiContextMap[displayId]?.get() ?: uiContext");
                weakReference2 = (WeakReference) y2Var3.f12910r.get(Boxing.boxInt(i13));
                window = this.f12895s;
                if (weakReference2 != null || (window2 = (Window) weakReference2.get()) == null) {
                    window2 = window;
                }
                gi.k.l(window2, "windowMap[displayId]?.get() ?: window");
                honeySpaceManager = y2Var3.getHoneySpaceManager(i13);
                honeySpaceManager.setHomeContext(context2);
                honeySpace = (HoneySpace) y2Var3.f12917z.get(Boxing.boxInt(i13));
                bundle = this.f12896t;
                if (honeySpace != null) {
                    decorView = window.getDecorView();
                    gi.k.k(decorView, "null cannot be cast to non-null type android.view.ViewGroup");
                    bArr = (byte[]) zVar.f16619e;
                    this.f12883e = zVar;
                    this.f12884h = context2;
                    this.f12885i = window2;
                    this.f12886j = y2Var3;
                    this.f12887k = bundle;
                    this.f12888l = honeySpaceManager;
                    this.f12889m = honeySpace;
                    this.f12890n = i13;
                    this.f12891o = 4;
                    if (honeySpace.compose((ViewGroup) decorView, bArr, bundle, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    zVar3 = zVar;
                    honeySpace2 = honeySpace;
                    window3 = window2;
                    honeySpaceManager2 = honeySpaceManager;
                } else {
                    zVar3 = zVar;
                    honeySpace2 = null;
                    window3 = window2;
                    honeySpaceManager2 = honeySpaceManager;
                }
                if (honeySpace2 == null) {
                    map = y2Var3.f12917z;
                    numBoxInt = Boxing.boxInt(i13);
                    this.f12883e = zVar3;
                    this.f12884h = context2;
                    this.f12885i = window3;
                    this.f12886j = y2Var3;
                    this.f12887k = bundle;
                    this.f12888l = map;
                    this.f12889m = numBoxInt;
                    this.f12890n = i13;
                    this.f12891o = 5;
                    objCreateSpace = honeySpaceManager2.createSpace(this);
                    if (objCreateSpace == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    int i14 = i13;
                    map2 = map;
                    i10 = i14;
                    decorView2 = window3.getDecorView();
                    gi.k.k(decorView2, "null cannot be cast to non-null type android.view.ViewGroup");
                    bArr2 = (byte[]) zVar3.f16619e;
                    this.f12883e = context2;
                    this.f12884h = y2Var3;
                    this.f12885i = map2;
                    this.f12886j = numBoxInt;
                    this.f12887k = objCreateSpace;
                    this.f12888l = null;
                    this.f12889m = null;
                    this.f12890n = i10;
                    this.f12891o = 6;
                    if (((HoneySpace) objCreateSpace).compose((ViewGroup) decorView2, bArr2, bundle, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    i11 = i10;
                    obj2 = objCreateSpace;
                    map3 = map2;
                    y2Var2 = y2Var3;
                    num = numBoxInt;
                    context3 = context2;
                    map3.put(num, obj2);
                    context2 = context3;
                    i13 = i11;
                    y2Var3 = y2Var2;
                }
                LogTagBuildersKt.info(y2Var3, "setUiInfo honeyspace=" + y2Var3.f12917z.get(Boxing.boxInt(i13)) + " uiContext=" + context2);
                return mm.n.f17980a;
            case 1:
                int i15 = this.f12890n;
                y2 y2Var4 = (y2) this.f12884h;
                kotlin.jvm.internal.z zVar4 = (kotlin.jvm.internal.z) this.f12883e;
                uh.a.l0(obj);
                i6 = i15;
                zVar = zVar4;
                y2Var = y2Var4;
                this.f12883e = zVar;
                this.f12884h = zVar;
                this.f12891o = 2;
                objA = y2.a(y2Var, i6, this);
                if (objA == coroutine_suspended) {
                    return coroutine_suspended;
                }
                zVar2 = zVar;
                zVar.f16619e = objA;
                zVar = zVar2;
                if (y2Var3.f12899e.getIconSource().needToClearIconCache(true)) {
                    iconSource = y2Var3.f12899e.getIconSource();
                    this.f12883e = zVar;
                    this.f12884h = null;
                    this.f12891o = 3;
                    if (iconSource.clearIconCacheAndDB("clear condition in setUIInfo", this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                weakReference = (WeakReference) y2Var3.f12911s.get(Boxing.boxInt(i13));
                if (weakReference != null) {
                    context = this.f12894r;
                } else {
                    context = this.f12894r;
                }
                context2 = context;
                gi.k.l(context2, "uiContextMap[displayId]?.get() ?: uiContext");
                weakReference2 = (WeakReference) y2Var3.f12910r.get(Boxing.boxInt(i13));
                window = this.f12895s;
                if (weakReference2 != null) {
                    window2 = window;
                } else {
                    window2 = window;
                }
                gi.k.l(window2, "windowMap[displayId]?.get() ?: window");
                honeySpaceManager = y2Var3.getHoneySpaceManager(i13);
                honeySpaceManager.setHomeContext(context2);
                honeySpace = (HoneySpace) y2Var3.f12917z.get(Boxing.boxInt(i13));
                bundle = this.f12896t;
                if (honeySpace != null) {
                    decorView = window.getDecorView();
                    gi.k.k(decorView, "null cannot be cast to non-null type android.view.ViewGroup");
                    bArr = (byte[]) zVar.f16619e;
                    this.f12883e = zVar;
                    this.f12884h = context2;
                    this.f12885i = window2;
                    this.f12886j = y2Var3;
                    this.f12887k = bundle;
                    this.f12888l = honeySpaceManager;
                    this.f12889m = honeySpace;
                    this.f12890n = i13;
                    this.f12891o = 4;
                    if (honeySpace.compose((ViewGroup) decorView, bArr, bundle, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    zVar3 = zVar;
                    honeySpace2 = honeySpace;
                    window3 = window2;
                    honeySpaceManager2 = honeySpaceManager;
                } else {
                    zVar3 = zVar;
                    honeySpace2 = null;
                    window3 = window2;
                    honeySpaceManager2 = honeySpaceManager;
                }
                if (honeySpace2 == null) {
                    map = y2Var3.f12917z;
                    numBoxInt = Boxing.boxInt(i13);
                    this.f12883e = zVar3;
                    this.f12884h = context2;
                    this.f12885i = window3;
                    this.f12886j = y2Var3;
                    this.f12887k = bundle;
                    this.f12888l = map;
                    this.f12889m = numBoxInt;
                    this.f12890n = i13;
                    this.f12891o = 5;
                    objCreateSpace = honeySpaceManager2.createSpace(this);
                    if (objCreateSpace == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    int i16 = i13;
                    map2 = map;
                    i10 = i16;
                    decorView2 = window3.getDecorView();
                    gi.k.k(decorView2, "null cannot be cast to non-null type android.view.ViewGroup");
                    bArr2 = (byte[]) zVar3.f16619e;
                    this.f12883e = context2;
                    this.f12884h = y2Var3;
                    this.f12885i = map2;
                    this.f12886j = numBoxInt;
                    this.f12887k = objCreateSpace;
                    this.f12888l = null;
                    this.f12889m = null;
                    this.f12890n = i10;
                    this.f12891o = 6;
                    if (((HoneySpace) objCreateSpace).compose((ViewGroup) decorView2, bArr2, bundle, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    i11 = i10;
                    obj2 = objCreateSpace;
                    map3 = map2;
                    y2Var2 = y2Var3;
                    num = numBoxInt;
                    context3 = context2;
                    map3.put(num, obj2);
                    context2 = context3;
                    i13 = i11;
                    y2Var3 = y2Var2;
                }
                LogTagBuildersKt.info(y2Var3, "setUiInfo honeyspace=" + y2Var3.f12917z.get(Boxing.boxInt(i13)) + " uiContext=" + context2);
                return mm.n.f17980a;
            case 2:
                zVar = (kotlin.jvm.internal.z) this.f12884h;
                kotlin.jvm.internal.z zVar5 = (kotlin.jvm.internal.z) this.f12883e;
                uh.a.l0(obj);
                zVar2 = zVar5;
                objA = obj;
                zVar.f16619e = objA;
                zVar = zVar2;
                if (y2Var3.f12899e.getIconSource().needToClearIconCache(true)) {
                    iconSource = y2Var3.f12899e.getIconSource();
                    this.f12883e = zVar;
                    this.f12884h = null;
                    this.f12891o = 3;
                    if (iconSource.clearIconCacheAndDB("clear condition in setUIInfo", this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                weakReference = (WeakReference) y2Var3.f12911s.get(Boxing.boxInt(i13));
                if (weakReference != null) {
                    context = this.f12894r;
                } else {
                    context = this.f12894r;
                }
                context2 = context;
                gi.k.l(context2, "uiContextMap[displayId]?.get() ?: uiContext");
                weakReference2 = (WeakReference) y2Var3.f12910r.get(Boxing.boxInt(i13));
                window = this.f12895s;
                if (weakReference2 != null) {
                    window2 = window;
                } else {
                    window2 = window;
                }
                gi.k.l(window2, "windowMap[displayId]?.get() ?: window");
                honeySpaceManager = y2Var3.getHoneySpaceManager(i13);
                honeySpaceManager.setHomeContext(context2);
                honeySpace = (HoneySpace) y2Var3.f12917z.get(Boxing.boxInt(i13));
                bundle = this.f12896t;
                if (honeySpace != null) {
                    decorView = window.getDecorView();
                    gi.k.k(decorView, "null cannot be cast to non-null type android.view.ViewGroup");
                    bArr = (byte[]) zVar.f16619e;
                    this.f12883e = zVar;
                    this.f12884h = context2;
                    this.f12885i = window2;
                    this.f12886j = y2Var3;
                    this.f12887k = bundle;
                    this.f12888l = honeySpaceManager;
                    this.f12889m = honeySpace;
                    this.f12890n = i13;
                    this.f12891o = 4;
                    if (honeySpace.compose((ViewGroup) decorView, bArr, bundle, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    zVar3 = zVar;
                    honeySpace2 = honeySpace;
                    window3 = window2;
                    honeySpaceManager2 = honeySpaceManager;
                } else {
                    zVar3 = zVar;
                    honeySpace2 = null;
                    window3 = window2;
                    honeySpaceManager2 = honeySpaceManager;
                }
                if (honeySpace2 == null) {
                    map = y2Var3.f12917z;
                    numBoxInt = Boxing.boxInt(i13);
                    this.f12883e = zVar3;
                    this.f12884h = context2;
                    this.f12885i = window3;
                    this.f12886j = y2Var3;
                    this.f12887k = bundle;
                    this.f12888l = map;
                    this.f12889m = numBoxInt;
                    this.f12890n = i13;
                    this.f12891o = 5;
                    objCreateSpace = honeySpaceManager2.createSpace(this);
                    if (objCreateSpace == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    int i17 = i13;
                    map2 = map;
                    i10 = i17;
                    decorView2 = window3.getDecorView();
                    gi.k.k(decorView2, "null cannot be cast to non-null type android.view.ViewGroup");
                    bArr2 = (byte[]) zVar3.f16619e;
                    this.f12883e = context2;
                    this.f12884h = y2Var3;
                    this.f12885i = map2;
                    this.f12886j = numBoxInt;
                    this.f12887k = objCreateSpace;
                    this.f12888l = null;
                    this.f12889m = null;
                    this.f12890n = i10;
                    this.f12891o = 6;
                    if (((HoneySpace) objCreateSpace).compose((ViewGroup) decorView2, bArr2, bundle, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    i11 = i10;
                    obj2 = objCreateSpace;
                    map3 = map2;
                    y2Var2 = y2Var3;
                    num = numBoxInt;
                    context3 = context2;
                    map3.put(num, obj2);
                    context2 = context3;
                    i13 = i11;
                    y2Var3 = y2Var2;
                }
                LogTagBuildersKt.info(y2Var3, "setUiInfo honeyspace=" + y2Var3.f12917z.get(Boxing.boxInt(i13)) + " uiContext=" + context2);
                return mm.n.f17980a;
            case 3:
                zVar = (kotlin.jvm.internal.z) this.f12883e;
                uh.a.l0(obj);
                weakReference = (WeakReference) y2Var3.f12911s.get(Boxing.boxInt(i13));
                if (weakReference != null) {
                    context = this.f12894r;
                } else {
                    context = this.f12894r;
                }
                context2 = context;
                gi.k.l(context2, "uiContextMap[displayId]?.get() ?: uiContext");
                weakReference2 = (WeakReference) y2Var3.f12910r.get(Boxing.boxInt(i13));
                window = this.f12895s;
                if (weakReference2 != null) {
                    window2 = window;
                } else {
                    window2 = window;
                }
                gi.k.l(window2, "windowMap[displayId]?.get() ?: window");
                honeySpaceManager = y2Var3.getHoneySpaceManager(i13);
                honeySpaceManager.setHomeContext(context2);
                honeySpace = (HoneySpace) y2Var3.f12917z.get(Boxing.boxInt(i13));
                bundle = this.f12896t;
                if (honeySpace != null) {
                    decorView = window.getDecorView();
                    gi.k.k(decorView, "null cannot be cast to non-null type android.view.ViewGroup");
                    bArr = (byte[]) zVar.f16619e;
                    this.f12883e = zVar;
                    this.f12884h = context2;
                    this.f12885i = window2;
                    this.f12886j = y2Var3;
                    this.f12887k = bundle;
                    this.f12888l = honeySpaceManager;
                    this.f12889m = honeySpace;
                    this.f12890n = i13;
                    this.f12891o = 4;
                    if (honeySpace.compose((ViewGroup) decorView, bArr, bundle, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    zVar3 = zVar;
                    honeySpace2 = honeySpace;
                    window3 = window2;
                    honeySpaceManager2 = honeySpaceManager;
                } else {
                    zVar3 = zVar;
                    honeySpace2 = null;
                    window3 = window2;
                    honeySpaceManager2 = honeySpaceManager;
                }
                if (honeySpace2 == null) {
                    map = y2Var3.f12917z;
                    numBoxInt = Boxing.boxInt(i13);
                    this.f12883e = zVar3;
                    this.f12884h = context2;
                    this.f12885i = window3;
                    this.f12886j = y2Var3;
                    this.f12887k = bundle;
                    this.f12888l = map;
                    this.f12889m = numBoxInt;
                    this.f12890n = i13;
                    this.f12891o = 5;
                    objCreateSpace = honeySpaceManager2.createSpace(this);
                    if (objCreateSpace == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    int i18 = i13;
                    map2 = map;
                    i10 = i18;
                    decorView2 = window3.getDecorView();
                    gi.k.k(decorView2, "null cannot be cast to non-null type android.view.ViewGroup");
                    bArr2 = (byte[]) zVar3.f16619e;
                    this.f12883e = context2;
                    this.f12884h = y2Var3;
                    this.f12885i = map2;
                    this.f12886j = numBoxInt;
                    this.f12887k = objCreateSpace;
                    this.f12888l = null;
                    this.f12889m = null;
                    this.f12890n = i10;
                    this.f12891o = 6;
                    if (((HoneySpace) objCreateSpace).compose((ViewGroup) decorView2, bArr2, bundle, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    i11 = i10;
                    obj2 = objCreateSpace;
                    map3 = map2;
                    y2Var2 = y2Var3;
                    num = numBoxInt;
                    context3 = context2;
                    map3.put(num, obj2);
                    context2 = context3;
                    i13 = i11;
                    y2Var3 = y2Var2;
                }
                LogTagBuildersKt.info(y2Var3, "setUiInfo honeyspace=" + y2Var3.f12917z.get(Boxing.boxInt(i13)) + " uiContext=" + context2);
                return mm.n.f17980a;
            case 4:
                i13 = this.f12890n;
                honeySpace2 = (HoneySpace) this.f12889m;
                honeySpaceManager2 = (HoneySpaceManager) this.f12888l;
                Bundle bundle2 = (Bundle) this.f12887k;
                y2 y2Var5 = (y2) this.f12886j;
                window3 = (Window) this.f12885i;
                context2 = (Context) this.f12884h;
                zVar3 = (kotlin.jvm.internal.z) this.f12883e;
                uh.a.l0(obj);
                bundle = bundle2;
                y2Var3 = y2Var5;
                if (honeySpace2 == null) {
                    map = y2Var3.f12917z;
                    numBoxInt = Boxing.boxInt(i13);
                    this.f12883e = zVar3;
                    this.f12884h = context2;
                    this.f12885i = window3;
                    this.f12886j = y2Var3;
                    this.f12887k = bundle;
                    this.f12888l = map;
                    this.f12889m = numBoxInt;
                    this.f12890n = i13;
                    this.f12891o = 5;
                    objCreateSpace = honeySpaceManager2.createSpace(this);
                    if (objCreateSpace == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    int i19 = i13;
                    map2 = map;
                    i10 = i19;
                    decorView2 = window3.getDecorView();
                    gi.k.k(decorView2, "null cannot be cast to non-null type android.view.ViewGroup");
                    bArr2 = (byte[]) zVar3.f16619e;
                    this.f12883e = context2;
                    this.f12884h = y2Var3;
                    this.f12885i = map2;
                    this.f12886j = numBoxInt;
                    this.f12887k = objCreateSpace;
                    this.f12888l = null;
                    this.f12889m = null;
                    this.f12890n = i10;
                    this.f12891o = 6;
                    if (((HoneySpace) objCreateSpace).compose((ViewGroup) decorView2, bArr2, bundle, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    i11 = i10;
                    obj2 = objCreateSpace;
                    map3 = map2;
                    y2Var2 = y2Var3;
                    num = numBoxInt;
                    context3 = context2;
                    map3.put(num, obj2);
                    context2 = context3;
                    i13 = i11;
                    y2Var3 = y2Var2;
                }
                LogTagBuildersKt.info(y2Var3, "setUiInfo honeyspace=" + y2Var3.f12917z.get(Boxing.boxInt(i13)) + " uiContext=" + context2);
                return mm.n.f17980a;
            case 5:
                i10 = this.f12890n;
                Integer num2 = (Integer) this.f12889m;
                map2 = (Map) this.f12888l;
                Bundle bundle3 = (Bundle) this.f12887k;
                y2 y2Var6 = (y2) this.f12886j;
                window3 = (Window) this.f12885i;
                context2 = (Context) this.f12884h;
                zVar3 = (kotlin.jvm.internal.z) this.f12883e;
                uh.a.l0(obj);
                bundle = bundle3;
                y2Var3 = y2Var6;
                numBoxInt = num2;
                objCreateSpace = obj;
                decorView2 = window3.getDecorView();
                gi.k.k(decorView2, "null cannot be cast to non-null type android.view.ViewGroup");
                bArr2 = (byte[]) zVar3.f16619e;
                this.f12883e = context2;
                this.f12884h = y2Var3;
                this.f12885i = map2;
                this.f12886j = numBoxInt;
                this.f12887k = objCreateSpace;
                this.f12888l = null;
                this.f12889m = null;
                this.f12890n = i10;
                this.f12891o = 6;
                if (((HoneySpace) objCreateSpace).compose((ViewGroup) decorView2, bArr2, bundle, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                i11 = i10;
                obj2 = objCreateSpace;
                map3 = map2;
                y2Var2 = y2Var3;
                num = numBoxInt;
                context3 = context2;
                map3.put(num, obj2);
                context2 = context3;
                i13 = i11;
                y2Var3 = y2Var2;
                LogTagBuildersKt.info(y2Var3, "setUiInfo honeyspace=" + y2Var3.f12917z.get(Boxing.boxInt(i13)) + " uiContext=" + context2);
                return mm.n.f17980a;
            case 6:
                i11 = this.f12890n;
                obj2 = this.f12887k;
                num = (Integer) this.f12886j;
                map3 = (Map) this.f12885i;
                y2Var2 = (y2) this.f12884h;
                context3 = (Context) this.f12883e;
                uh.a.l0(obj);
                map3.put(num, obj2);
                context2 = context3;
                i13 = i11;
                y2Var3 = y2Var2;
                LogTagBuildersKt.info(y2Var3, "setUiInfo honeyspace=" + y2Var3.f12917z.get(Boxing.boxInt(i13)) + " uiContext=" + context2);
                return mm.n.f17980a;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
