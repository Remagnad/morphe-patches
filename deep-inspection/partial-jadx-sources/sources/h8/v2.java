package h8;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.HoneySpace;
import com.honeyspace.sdk.HoneySpaceManager;
import com.sec.android.app.launcher.plugins.apptray.AppsListPlugin;
import com.sec.android.app.launcher.plugins.apptray.AppsPageLoopingPlugin;
import com.sec.android.app.launcher.plugins.apptray.BackgroundDimControlPlugin;
import com.sec.android.app.launcher.plugins.apptray.ExpandableAppsGrid;
import com.sec.android.app.launcher.plugins.finderaccess.FinderAccessPlugin;
import com.sec.android.app.launcher.plugins.folder.FolderFlexibleGrid;
import com.sec.android.app.launcher.plugins.folder.FolderLayoutInfo;
import com.sec.android.app.launcher.plugins.folder.FolderSettingPlugin;
import com.sec.android.app.launcher.plugins.home.BlurSettingPlugin;
import com.sec.android.app.launcher.plugins.home.ExpandableHomeGrid;
import com.sec.android.app.launcher.plugins.home.ExpandableHotseat;
import com.sec.android.app.launcher.plugins.icon.IconSettingProviderPlugin;
import com.sec.android.app.launcher.plugins.model.BackupLayout;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes.dex */
public final class v2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f12867e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f12868h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Context f12869i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Integer f12870j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public HashMap f12871k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f12872l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f12873m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ y2 f12874n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ int f12875o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v2(y2 y2Var, int i6, Continuation continuation) {
        super(2, continuation);
        this.f12874n = y2Var;
        this.f12875o = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new v2(this.f12874n, this.f12875o, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((v2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0133 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:31:0x0134  */
    /* JADX WARN: Code duplicated, block: B:34:0x0149  */
    /* JADX WARN: Code duplicated, block: B:38:0x015f  */
    /* JADX WARN: Code duplicated, block: B:40:0x017e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:41:0x017f  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        byte[] bArr;
        HoneySpaceManager honeySpaceManager$default;
        WeakReference weakReference;
        Context context;
        Integer numBoxInt;
        HashMap map;
        Object objCreateSpace;
        Integer num;
        byte[] bArr2;
        HashMap map2;
        WeakReference weakReference2;
        Window window;
        HoneySpace honeySpace;
        View decorView;
        Context context2;
        int i6;
        y2 y2Var;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f12873m;
        int i11 = this.f12875o;
        y2 y2Var2 = this.f12874n;
        if (i10 != 0) {
            if (i10 == 1) {
                uh.a.l0(obj);
            } else {
                if (i10 == 2) {
                    uh.a.l0(obj);
                    bArr = (byte[]) obj;
                    honeySpaceManager$default = HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(y2Var2, 0, 1, null);
                    weakReference = (WeakReference) y2Var2.f12911s.get(Boxing.boxInt(i11));
                    if (weakReference != null && (context = (Context) weakReference.get()) != null) {
                        honeySpaceManager$default.setHomeContext(context);
                        numBoxInt = Boxing.boxInt(i11);
                        map = y2Var2.f12917z;
                        this.f12867e = bArr;
                        this.f12868h = y2Var2;
                        this.f12869i = context;
                        this.f12870j = numBoxInt;
                        this.f12871k = map;
                        this.f12872l = i11;
                        this.f12873m = 3;
                        objCreateSpace = honeySpaceManager$default.createSpace(this);
                        if (objCreateSpace == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        num = numBoxInt;
                        bArr2 = bArr;
                        obj = objCreateSpace;
                        map2 = map;
                        map2.put(num, obj);
                        weakReference2 = (WeakReference) y2Var2.f12910r.get(Boxing.boxInt(i11));
                        if (weakReference2 != null) {
                            honeySpace = (HoneySpace) y2Var2.f12917z.get(Boxing.boxInt(i11));
                            if (honeySpace != null) {
                                decorView = window.getDecorView();
                                gi.k.k(decorView, "null cannot be cast to non-null type android.view.ViewGroup");
                                this.f12867e = y2Var2;
                                this.f12868h = context;
                                this.f12869i = null;
                                this.f12870j = null;
                                this.f12871k = null;
                                this.f12872l = i11;
                                this.f12873m = 4;
                                if (honeySpace.compose((ViewGroup) decorView, bArr2, null, this) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                context2 = context;
                                i6 = i11;
                                y2Var = y2Var2;
                            }
                            LogTagBuildersKt.info(y2Var2, "rebuildSpace honeyspace=" + y2Var2.f12917z.get(Boxing.boxInt(i11)) + " uiContext=" + context);
                        }
                    }
                    return mm.n.f17980a;
                }
                if (i10 == 3) {
                    i11 = this.f12872l;
                    map2 = this.f12871k;
                    num = this.f12870j;
                    context = this.f12869i;
                    y2Var2 = (y2) this.f12868h;
                    bArr2 = (byte[]) this.f12867e;
                    uh.a.l0(obj);
                    map2.put(num, obj);
                    weakReference2 = (WeakReference) y2Var2.f12910r.get(Boxing.boxInt(i11));
                    if (weakReference2 != null && (window = (Window) weakReference2.get()) != null) {
                        honeySpace = (HoneySpace) y2Var2.f12917z.get(Boxing.boxInt(i11));
                        if (honeySpace != null) {
                            decorView = window.getDecorView();
                            gi.k.k(decorView, "null cannot be cast to non-null type android.view.ViewGroup");
                            this.f12867e = y2Var2;
                            this.f12868h = context;
                            this.f12869i = null;
                            this.f12870j = null;
                            this.f12871k = null;
                            this.f12872l = i11;
                            this.f12873m = 4;
                            if (honeySpace.compose((ViewGroup) decorView, bArr2, null, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            context2 = context;
                            i6 = i11;
                            y2Var = y2Var2;
                        }
                        LogTagBuildersKt.info(y2Var2, "rebuildSpace honeyspace=" + y2Var2.f12917z.get(Boxing.boxInt(i11)) + " uiContext=" + context);
                    }
                    return mm.n.f17980a;
                }
                if (i10 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                i6 = this.f12872l;
                context2 = (Context) this.f12868h;
                y2Var = (y2) this.f12867e;
                uh.a.l0(obj);
            }
            y2Var2 = y2Var;
            i11 = i6;
            context = context2;
            LogTagBuildersKt.info(y2Var2, "rebuildSpace honeyspace=" + y2Var2.f12917z.get(Boxing.boxInt(i11)) + " uiContext=" + context);
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        Job job = (Job) y2Var2.A.get(Boxing.boxInt(i11));
        if (job != null && job.isActive()) {
            LogTagBuildersKt.info(y2Var2, "rebuildSpace compose job is active");
            this.f12873m = 1;
            if (DelayKt.delay(3000L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        o8.b bVar = y2Var2.f12905m;
        bVar.b().removePluginListener(FolderFlexibleGrid.class);
        bVar.b().removePluginListener(FolderLayoutInfo.class);
        bVar.b().removePluginListener(BackupLayout.class);
        bVar.b().removePluginListener(FolderSettingPlugin.class);
        bVar.b().removePluginListener(AppsPageLoopingPlugin.class);
        bVar.b().removePluginListener(AppsListPlugin.class);
        bVar.b().removePluginListener(BackgroundDimControlPlugin.class);
        bVar.b().removePluginListener(BlurSettingPlugin.class);
        bVar.b().removePluginListener(IconSettingProviderPlugin.class);
        bVar.b().removePluginListener(ExpandableHotseat.class);
        bVar.b().removePluginListener(ExpandableAppsGrid.class);
        bVar.b().removePluginListener(ExpandableHomeGrid.class);
        bVar.b().removePluginListener(FinderAccessPlugin.class);
        bVar.a();
        this.f12873m = 2;
        obj = y2.a(y2Var2, i11, this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        bArr = (byte[]) obj;
        honeySpaceManager$default = HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(y2Var2, 0, 1, null);
        weakReference = (WeakReference) y2Var2.f12911s.get(Boxing.boxInt(i11));
        if (weakReference != null) {
            honeySpaceManager$default.setHomeContext(context);
            numBoxInt = Boxing.boxInt(i11);
            map = y2Var2.f12917z;
            this.f12867e = bArr;
            this.f12868h = y2Var2;
            this.f12869i = context;
            this.f12870j = numBoxInt;
            this.f12871k = map;
            this.f12872l = i11;
            this.f12873m = 3;
            objCreateSpace = honeySpaceManager$default.createSpace(this);
            if (objCreateSpace == coroutine_suspended) {
                return coroutine_suspended;
            }
            num = numBoxInt;
            bArr2 = bArr;
            obj = objCreateSpace;
            map2 = map;
            map2.put(num, obj);
            weakReference2 = (WeakReference) y2Var2.f12910r.get(Boxing.boxInt(i11));
            if (weakReference2 != null) {
                honeySpace = (HoneySpace) y2Var2.f12917z.get(Boxing.boxInt(i11));
                if (honeySpace != null) {
                    decorView = window.getDecorView();
                    gi.k.k(decorView, "null cannot be cast to non-null type android.view.ViewGroup");
                    this.f12867e = y2Var2;
                    this.f12868h = context;
                    this.f12869i = null;
                    this.f12870j = null;
                    this.f12871k = null;
                    this.f12872l = i11;
                    this.f12873m = 4;
                    if (honeySpace.compose((ViewGroup) decorView, bArr2, null, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    context2 = context;
                    i6 = i11;
                    y2Var = y2Var2;
                    y2Var2 = y2Var;
                    i11 = i6;
                    context = context2;
                }
                LogTagBuildersKt.info(y2Var2, "rebuildSpace honeyspace=" + y2Var2.f12917z.get(Boxing.boxInt(i11)) + " uiContext=" + context);
            }
        }
        return mm.n.f17980a;
    }
}
