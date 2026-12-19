package xd;

import android.content.Context;
import android.os.Build;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.android.systemui.navigationbar.buttons.KeyButtonRipple;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.sec.android.app.launcher.R;
import java.util.Iterator;
import java.util.PriorityQueue;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f25597a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TaskbarUtil f25598b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f25599c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f25600d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final PriorityQueue f25601e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final PriorityQueue f25602f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public FrameLayout f25603g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public FrameLayout f25604h;

    @Inject
    public x0(Context context, TaskbarUtil taskbarUtil) {
        gi.k.m(context, "context");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f25597a = context;
        this.f25598b = taskbarUtil;
        v0.a aVar = new v0.a(2);
        this.f25600d = Build.VERSION.SEM_PLATFORM_INT >= 150100;
        this.f25601e = new PriorityQueue(aVar);
        this.f25602f = new PriorityQueue(aVar);
        b();
    }

    public final void a(View view) {
        KeyButtonRipple keyButtonRipple;
        gi.k.m(view, "view");
        if (view instanceof ImageView) {
            Context context = this.f25597a;
            Object objEvaluate = s3.c.f21935a.evaluate(this.f25599c, Integer.valueOf(context.getColor(R.color.navbar_remote_icon_color_light)), Integer.valueOf(context.getColor(R.color.navbar_remote_icon_color_dark)));
            gi.k.k(objEvaluate, "null cannot be cast to non-null type kotlin.Int");
            ImageView imageView = (ImageView) view;
            imageView.setColorFilter(((Integer) objEvaluate).intValue());
            if ((imageView.getBackground() instanceof KeyButtonRipple) && (keyButtonRipple = (KeyButtonRipple) imageView.getBackground()) != null) {
                keyButtonRipple.setDarkIntensity(this.f25599c);
            }
            view.invalidate();
        }
    }

    public final void b() {
        this.f25601e.clear();
        this.f25602f.clear();
    }

    public final td.f c(int i6) {
        if (i6 == 0) {
            return (td.f) this.f25601e.peek();
        }
        if (i6 != 1) {
            return null;
        }
        return (td.f) this.f25602f.peek();
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0023  */
    /* JADX WARN: Code duplicated, block: B:19:0x0043  */
    public final boolean d() {
        boolean zBooleanValue;
        boolean zBooleanValue2;
        td.f fVar = (td.f) this.f25601e.peek();
        if (fVar == null) {
            zBooleanValue = false;
        } else {
            String str = fVar.f23045b;
            Boolean boolValueOf = str != null ? Boolean.valueOf(dn.n.h0(str, "honeyboard", false)) : null;
            if (boolValueOf != null) {
                zBooleanValue = boolValueOf.booleanValue();
            } else {
                zBooleanValue = false;
            }
        }
        if (!zBooleanValue) {
            td.f fVar2 = (td.f) this.f25602f.peek();
            if (fVar2 == null) {
                zBooleanValue2 = false;
            } else {
                String str2 = fVar2.f23045b;
                Boolean boolValueOf2 = str2 != null ? Boolean.valueOf(dn.n.h0(str2, "honeyboard", false)) : null;
                if (boolValueOf2 != null) {
                    zBooleanValue2 = boolValueOf2.booleanValue();
                } else {
                    zBooleanValue2 = false;
                }
            }
            if (!zBooleanValue2) {
                return false;
            }
        }
        return true;
    }

    public final void e(int i6, String str) {
        Object next;
        Object next2;
        boolean z2 = str != null && dn.n.h0(str, "honeyboard", false);
        PriorityQueue priorityQueue = this.f25602f;
        PriorityQueue priorityQueue2 = this.f25601e;
        Object obj = null;
        if (z2) {
            Iterator it = priorityQueue2.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!gi.k.d(str, ((td.f) next).f23045b));
            priorityQueue2.remove(next);
            Iterator it2 = priorityQueue.iterator();
            do {
                if (!it2.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it2.next();
            } while (!gi.k.d(str, ((td.f) next2).f23045b));
            priorityQueue.remove(next2);
        }
        if (i6 == 0) {
            for (Object obj2 : priorityQueue2) {
                if (dn.n.k0(str, ((td.f) obj2).f23045b, false)) {
                    obj = obj2;
                    break;
                }
            }
            priorityQueue2.remove(obj);
            return;
        }
        if (i6 != 1) {
            return;
        }
        for (Object obj3 : priorityQueue) {
            if (dn.n.k0(str, ((td.f) obj3).f23045b, false)) {
                obj = obj3;
                break;
            }
        }
        priorityQueue.remove(obj);
    }
}
