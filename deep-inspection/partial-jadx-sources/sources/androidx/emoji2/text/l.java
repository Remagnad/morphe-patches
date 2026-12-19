package androidx.emoji2.text;

import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.Context;
import android.graphics.Rect;
import android.net.Uri;
import android.os.Bundle;
import android.view.SurfaceControl;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.appcompat.widget.b3;
import androidx.lifecycle.LifecycleKt;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LiveData;
import com.android.systemui.shared.navigationbar.RegionSamplingHelper;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import eb.u1;
import eb.w2;
import f9.p1;
import f9.t0;
import fd.d0;
import java.util.Map;
import java.util.concurrent.ThreadPoolExecutor;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1979e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f1980h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f1981i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f1982j;

    public /* synthetic */ l(Object obj, Object obj2, int i6, Object obj3) {
        this.f1979e = i6;
        this.f1980h = obj;
        this.f1981i = obj2;
        this.f1982j = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String lastPathSegment;
        switch (this.f1979e) {
            case 0:
                t5.e eVar = (t5.e) this.f1980h;
                uh.a aVar = (uh.a) this.f1981i;
                ThreadPoolExecutor threadPoolExecutor = (ThreadPoolExecutor) this.f1982j;
                eVar.getClass();
                try {
                    k kVarL = xn.s.l(eVar.f22762e);
                    if (kVarL == null) {
                        throw new RuntimeException("EmojiCompat font provider not available on this device.");
                    }
                    s sVar = (s) kVarL.f1965a;
                    synchronized (sVar.f2003j) {
                        sVar.f2005l = threadPoolExecutor;
                        break;
                    }
                    kVarL.f1965a.b(new m(aVar, threadPoolExecutor));
                    return;
                } catch (Throwable th2) {
                    aVar.S(th2);
                    threadPoolExecutor.shutdown();
                    return;
                }
            case 1:
                ((RegionSamplingHelper) this.f1980h).lambda$updateSamplingListener$0((SurfaceControl) this.f1981i, (Rect) this.f1982j);
                return;
            case 2:
                i8.g gVar = (i8.g) this.f1980h;
                ViewGroup viewGroup = (ViewGroup) this.f1981i;
                ImageView imageView = (ImageView) this.f1982j;
                gi.k.m(gVar, "this$0");
                gi.k.m(viewGroup, "$root");
                gi.k.m(imageView, "$this_apply");
                gVar.f14139s = null;
                viewGroup.removeView(imageView);
                return;
            case 3:
                Context context = (Context) this.f1980h;
                t0 t0Var = (t0) this.f1981i;
                p1 p1Var = (p1) this.f1982j;
                i9.c cVar = i9.c.f14208e;
                gi.k.m(context, "$context");
                gi.k.m(t0Var, "$preferenceManager");
                gi.k.m(p1Var, "$searchableManager");
                try {
                    cVar.j(context, t0Var, p1Var);
                    return;
                } catch (Exception e3) {
                    LogTagBuildersKt.info(cVar, "fail to register: " + e3);
                    return;
                }
            case 4:
                w2 w2Var = (w2) this.f1980h;
                Context context2 = (Context) this.f1981i;
                AccessibilityUtils accessibilityUtils = (AccessibilityUtils) this.f1982j;
                gi.k.m(w2Var, "this$0");
                gi.k.m(context2, "$context");
                gi.k.m(accessibilityUtils, "$accessibilityUtils");
                u1 u1Var = w2Var.f9613h;
                if (u1Var != null) {
                    u1Var.c();
                }
                w2Var.k(context2, accessibilityUtils, true);
                w2Var.c();
                return;
            case 5:
                ShellTransition.TaskInfo taskInfo = (ShellTransition.TaskInfo) this.f1980h;
                TaskView taskView = (TaskView) this.f1981i;
                TaskViewModel taskViewModel = (TaskViewModel) this.f1982j;
                int i6 = TaskView.f7292v;
                gi.k.m(taskInfo, "$info");
                gi.k.m(taskView, "this$0");
                gi.k.m(taskViewModel, "$vm");
                if (taskInfo.getTasks().size() == 1) {
                    ie.f recentsView = taskView.getRecentsView();
                    if ((recentsView != null ? recentsView.getRunningTaskView() : null) == null) {
                        taskViewModel.f7366q.gotoScreen(HomeScreen.Normal.INSTANCE);
                    }
                    LogTagBuildersKt.info(taskView, "startSingleTask success");
                    return;
                }
                return;
            case 6:
                cg.b bVar = (cg.b) this.f1980h;
                ComponentName componentName = (ComponentName) this.f1981i;
                ag.b bVar2 = (ag.b) this.f1982j;
                gi.k.m(bVar, "this$0");
                gi.k.m(componentName, "$widgetComponentName");
                gi.k.m(bVar2, "$feedbackType");
                Bundle bundle = new Bundle();
                bundle.putParcelable("widget_component_name", componentName);
                bundle.putInt("feedback_type", bVar2.f440e);
                ((zf.b) bVar.f4603a).a(ag.a.f437a, "submit_feedback_widget", bundle);
                return;
            case 7:
                y1.a aVar2 = (y1.a) this.f1980h;
                ((LiveData) this.f1981i).observe((LifecycleOwner) aVar2.f25912c, new d0(2, aVar2, (Context) this.f1982j));
                return;
            default:
                wh.b bVar3 = (wh.b) this.f1980h;
                String str = (String) this.f1981i;
                sh.c cVar2 = (sh.c) this.f1982j;
                int i10 = wh.b.f25042o;
                Context context3 = bVar3.getContext();
                Uri uri = Uri.parse(str);
                try {
                    new Bundle().putBundle("action", cVar2.d());
                    tm.a.R("CommandWrapper", "actCommand: " + uri + " commandAction=" + cVar2);
                    ContentResolver contentResolver = context3.getContentResolver();
                    String authority = uri.getAuthority();
                    String string = uri.toString();
                    hi.a.e(context3, cVar2);
                    Bundle bundle2 = new Bundle();
                    bundle2.putBundle("action", cVar2.d());
                    Bundle bundleCall = contentResolver.call(authority, "method_ACTION", string, bundle2);
                    if (bundleCall != null) {
                        int i11 = bundleCall.getInt("response_code");
                        tm.a.R("CommandWrapper", "actCommand: " + uri + " result=" + i11);
                        if (i11 != 1) {
                            tm.a.R("CommandWrapper", "actCommand: " + uri + " result=" + i11 + bundleCall.getString("response_message"));
                        }
                    } else {
                        tm.a.R("CommandWrapper", "actCommand: " + uri + " noResponse");
                    }
                    break;
                } catch (Exception unused) {
                    new Exception(b3.e("error actCommand ", uri)).printStackTrace();
                }
                if (bVar3.f25046j != null) {
                    bVar3.f25047k = System.currentTimeMillis();
                    androidx.picker.widget.g gVar2 = (androidx.picker.widget.g) bVar3.f25046j;
                    y1.a aVar3 = (y1.a) gVar2.f2606h;
                    String str2 = (String) gVar2.f2607i;
                    Map map = (Map) aVar3.f25911b;
                    o9.e eVar2 = map.get(str2) != null ? ((vh.c) map.get(str2)).f24564c : null;
                    if (eVar2 != null) {
                        String strQ = android.support.v4.media.e.q("onActCommand: ", str);
                        o9.f fVar = eVar2.f18633b;
                        LogTagBuildersKt.info(fVar, strQ);
                        if (nm.m.D0(fVar.f18643j, str)) {
                            LogTagBuildersKt.info(fVar, "onActCommand: update onAct");
                            fVar.f18641h.d(str);
                        }
                        BuildersKt__Builders_commonKt.launch$default(LifecycleKt.getCoroutineScope(fVar.f18640e), null, null, new o9.d(fVar, null), 3, null);
                        if (str == null || (lastPathSegment = Uri.parse(str).getLastPathSegment()) == null) {
                            return;
                        }
                        i9.c.f14208e.f("513", lastPathSegment);
                        return;
                    }
                    return;
                }
                return;
        }
    }
}
