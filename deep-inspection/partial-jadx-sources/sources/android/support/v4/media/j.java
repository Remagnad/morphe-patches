package android.support.v4.media;

import android.content.ComponentName;
import android.content.ContentValues;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarButtonsLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.PanelSearchActivity;
import f3.e0;
import ie.u0;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.Collections;
import java.util.List;
import java.util.Objects;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.CancellableContinuation;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.StateFlow;
import nn.x;
import xd.r0;

/* JADX INFO: loaded from: classes.dex */
public final class j implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f579e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f580h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f581i;

    public /* synthetic */ j(int i6, Object obj, Object obj2) {
        this.f579e = i6;
        this.f581i = obj;
        this.f580h = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0093  */
    /* JADX WARN: Code duplicated, block: B:29:0x00af  */
    @Override // java.lang.Runnable
    public final void run() {
        k.j jVar;
        StateFlow stateFlow;
        StateFlow stateFlow2;
        Bitmap bitmapCreateBitmap;
        Bitmap bitmap;
        switch (this.f579e) {
            case 0:
                boolean z2 = r.f593b;
                Object obj = this.f581i;
                if (!z2) {
                    ((k) obj).a("onServiceDisconnected");
                    throw null;
                }
                Objects.toString((ComponentName) this.f580h);
                e.w(((k) obj).f583b);
                throw null;
            case 1:
                androidx.appcompat.widget.n nVar = (androidx.appcompat.widget.n) this.f581i;
                k.l lVar = nVar.f1170i;
                if (lVar != null && (jVar = lVar.f15924e) != null) {
                    jVar.k(lVar);
                }
                View view = (View) nVar.f1175n;
                if (view != null && view.getWindowToken() != null) {
                    androidx.appcompat.widget.i iVar = (androidx.appcompat.widget.i) this.f580h;
                    if (iVar.e(0, 0)) {
                        nVar.f1185y = iVar;
                    }
                }
                nVar.A = null;
                return;
            case 2:
            case 3:
            default:
                fm.s sVar = (fm.s) this.f580h;
                sVar.cancel(true);
                x xVar = sVar.f11321j;
                if (xVar != null) {
                    xVar.a();
                    return;
                }
                return;
            case 4:
                try {
                    Method method = n0.h.f17992b;
                    Object obj2 = this.f581i;
                    Object obj3 = this.f580h;
                    if (method != null) {
                        method.invoke(obj3, obj2, Boolean.FALSE, "AppCompat recreation");
                    } else {
                        n0.h.f17993c.invoke(obj3, obj2, Boolean.FALSE);
                    }
                    return;
                } catch (RuntimeException e3) {
                    if (e3.getClass() == RuntimeException.class && e3.getMessage() != null && e3.getMessage().startsWith("Unable to stop")) {
                        throw e3;
                    }
                    return;
                } catch (Throwable th2) {
                    Log.e("ActivityRecreator", "Exception while invoking performStopActivity", th2);
                    return;
                }
            case 5:
                androidx.recyclerview.widget.e eVar = (androidx.recyclerview.widget.e) this.f581i;
                androidx.recyclerview.widget.g gVar = eVar.f3187k;
                if (gVar.f3233g == eVar.f3185i) {
                    List list = eVar.f3184h;
                    androidx.recyclerview.widget.t tVar = (androidx.recyclerview.widget.t) this.f580h;
                    Runnable runnable = eVar.f3186j;
                    gVar.f3231e = list;
                    gVar.f3232f = Collections.unmodifiableList(list);
                    tVar.a(gVar.f3227a);
                    gVar.a(runnable);
                    return;
                }
                return;
            case 6:
                BuildersKt__BuildersKt.runBlocking$default(null, new e0((CancellableContinuation) this.f580h, (Job) this.f581i, null), 1, null);
                return;
            case 7:
                r0 r0Var = (r0) this.f580h;
                NavigationBarButtonsLayout navigationBarButtonsLayout = r0Var.F;
                if (navigationBarButtonsLayout == null) {
                    gi.k.Z("navigationBarButtonsLayout");
                    throw null;
                }
                ud.a aVar = (ud.a) this.f581i;
                TaskbarViewModel taskbarViewModel = aVar.f23799v;
                navigationBarButtonsLayout.e((taskbarViewModel == null || (stateFlow2 = taskbarViewModel.K) == null || ((Number) stateFlow2.getValue()).intValue() != 1) ? false : true);
                xd.d dVar = r0Var.G;
                if (dVar == null) {
                    gi.k.Z("navigationBarContextualLayout");
                    throw null;
                }
                TaskbarViewModel taskbarViewModel2 = aVar.f23799v;
                dVar.B = (taskbarViewModel2 == null || (stateFlow = taskbarViewModel2.K) == null || ((Number) stateFlow.getValue()).intValue() != 1) ? false : true;
                NavigationBarButtonsLayout navigationBarButtonsLayout2 = r0Var.F;
                if (navigationBarButtonsLayout2 == null) {
                    gi.k.Z("navigationBarButtonsLayout");
                    throw null;
                }
                navigationBarButtonsLayout2.setDockedTaskbarValue(((Boolean) r0Var.l().f7259p.getValue()).booleanValue());
                NavigationBarButtonsLayout navigationBarButtonsLayout3 = r0Var.F;
                if (navigationBarButtonsLayout3 == null) {
                    gi.k.Z("navigationBarButtonsLayout");
                    throw null;
                }
                navigationBarButtonsLayout3.f();
                NavigationBarGesturesLayout navigationBarGesturesLayout = r0Var.J;
                if (navigationBarGesturesLayout == null) {
                    gi.k.Z("navigationBarGesturesLayout");
                    throw null;
                }
                navigationBarGesturesLayout.p();
                xd.d dVar2 = r0Var.G;
                if (dVar2 == null) {
                    gi.k.Z("navigationBarContextualLayout");
                    throw null;
                }
                dVar2.k();
                r0Var.f25564j.b();
                return;
            case 8:
                u0 u0Var = (u0) this.f581i;
                um.a aVar2 = u0Var.f14501v;
                if (aVar2 != null) {
                    aVar2.mo181invoke();
                }
                u0Var.f14501v = null;
                return;
            case 9:
                String str = ((sj.f) this.f580h).f22576a;
                if (TextUtils.isEmpty(str)) {
                    return;
                }
                String strTrim = str.trim();
                ContentValues contentValues = new ContentValues();
                contentValues.put("word", strTrim);
                ((PanelSearchActivity) this.f581i).getContentResolver().insert(sj.e.f22575a, contentValues);
                return;
            case 10:
                zh.a aVar3 = (zh.a) this.f581i;
                ImageView imageView = (ImageView) ((WeakReference) aVar3.f26391h).get();
                ik.f fVarH = aVar3.h();
                if (imageView == null || fVarH == null || !zh.a.b(aVar3)) {
                    return;
                }
                imageView.setImageDrawable((Drawable) this.f580h);
                return;
            case 11:
                if (!zh.a.b((zh.a) this.f580h)) {
                    Log.i("Edge.ImageLoader", "run() canceled " + ((zh.a) this.f580h).h().toString());
                    return;
                }
                Log.i("Edge.ImageLoader", "run() image uri : " + ((zh.a) this.f580h).h().toString());
                Drawable drawable = ((zh.a) this.f580h).h().getDrawable(((ik.b) this.f581i).f14557b);
                ik.b bVar = (ik.b) this.f581i;
                if (bVar.f14560e != 0 && bVar.f14561f != 0) {
                    if (drawable instanceof BitmapDrawable) {
                        BitmapDrawable bitmapDrawable = (BitmapDrawable) drawable;
                        if (bitmapDrawable.getBitmap() != null) {
                            bitmap = bitmapDrawable.getBitmap();
                        } else {
                            if (drawable.getIntrinsicWidth() > 0 || drawable.getIntrinsicHeight() <= 0) {
                                bitmapCreateBitmap = Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
                            } else {
                                bitmapCreateBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
                            }
                            Canvas canvas = new Canvas(bitmapCreateBitmap);
                            drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
                            drawable.draw(canvas);
                            bitmap = bitmapCreateBitmap;
                        }
                    } else {
                        if (drawable.getIntrinsicWidth() > 0) {
                            bitmapCreateBitmap = Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
                        } else {
                            bitmapCreateBitmap = Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
                        }
                        Canvas canvas2 = new Canvas(bitmapCreateBitmap);
                        drawable.setBounds(0, 0, canvas2.getWidth(), canvas2.getHeight());
                        drawable.draw(canvas2);
                        bitmap = bitmapCreateBitmap;
                    }
                    Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(Bitmap.createScaledBitmap(bitmap, bVar.f14560e, (int) (bitmap.getHeight() * (bVar.f14560e / bitmap.getWidth())), true), 0, 0, bVar.f14560e, bVar.f14561f);
                    ik.b bVar2 = (ik.b) this.f581i;
                    drawable = new BitmapDrawable(((ik.b) this.f581i).f14558c, Bitmap.createBitmap(bitmapCreateBitmap2, 0, 0, bVar2.f14560e, bVar2.f14561f));
                }
                ik.e eVar2 = ik.e.f14563b;
                String strValueOf = String.valueOf(((zh.a) this.f580h).h().getUid());
                eVar2.getClass();
                Log.i("Edge.ImageLruCache", "MEMCHECK put entry : key = ".concat(strValueOf));
                synchronized (eVar2.f14565a) {
                    eVar2.f14565a.put(strValueOf, drawable);
                    break;
                }
                ((ik.b) this.f581i).f14556a.post(new j(drawable, (zh.a) this.f580h, 10));
                return;
            case 12:
                yl.b bVar3 = (yl.b) this.f580h;
                bVar3.run();
                bVar3.onFinish();
                return;
            case 13:
                fm.e eVar3 = (fm.e) this.f581i;
                int i6 = eVar3.f11263b;
                Object obj4 = this.f580h;
                if (i6 != 0) {
                    eVar3.f11262a.setImageDrawable(new fm.f((Bitmap) obj4, eVar3.f11264c.getDimension(i6)));
                    return;
                } else {
                    eVar3.f11262a.setImageBitmap((Bitmap) obj4);
                    return;
                }
        }
    }

    public /* synthetic */ j(Object obj, Object obj2, int i6) {
        this.f579e = i6;
        this.f580h = obj;
        this.f581i = obj2;
    }
}
