package t;

import android.animation.Animator;
import android.content.Context;
import android.view.View;
import com.honeyspace.common.performance.BinderChecker;
import com.sec.android.app.launcher.R;
import j8.z;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.Map;
import k3.j;
import kotlin.jvm.internal.k;
import mm.n;
import nm.o;

/* JADX INFO: loaded from: classes.dex */
public final class f extends k implements um.c {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final f f22674h = new f(3);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final f f22675i = new f(4);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final f f22676j = new f(5);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final f f22677k = new f(6);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final f f22678l = new f(7);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final f f22679m = new f(8);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final f f22680n = new f(17);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final f f22681o = new f(18);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final f f22682p = new f(19);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final f f22683q = new f(20);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final f f22684r = new f(21);

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final f f22685s = new f(22);

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final f f22686t = new f(23);

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final f f22687u = new f(24);

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final f f22688v = new f(25);
    public static final f w = new f(26);

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final f f22689x = new f(27);

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final f f22690y = new f(28);

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final f f22691z = new f(29);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22692e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f(int i6) {
        super(1);
        this.f22692e = i6;
    }

    public final Integer a(z zVar) {
        switch (this.f22692e) {
            case 18:
                gi.k.m(zVar, "it");
                return Integer.valueOf(zVar.f15132a.getRank());
            case 19:
                gi.k.m(zVar, "it");
                return Integer.valueOf(zVar.f15133b);
            case 20:
                gi.k.m(zVar, "it");
                return Integer.valueOf(zVar.f15132a.getPositionY());
            case 21:
                gi.k.m(zVar, "it");
                return Integer.valueOf(zVar.f15132a.getPositionX());
            case 22:
                gi.k.m(zVar, "it");
                return Integer.valueOf(zVar.f15133b);
            case 23:
                gi.k.m(zVar, "it");
                return Integer.valueOf(zVar.f15132a.getRank());
            case 24:
                gi.k.m(zVar, "it");
                return Integer.valueOf(zVar.f15133b);
            case 25:
                gi.k.m(zVar, "it");
                return Integer.valueOf(zVar.f15132a.getPositionY());
            case 26:
                gi.k.m(zVar, "it");
                return Integer.valueOf(zVar.f15132a.getPositionX());
            default:
                gi.k.m(zVar, "it");
                return Integer.valueOf(zVar.f15133b);
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        n nVar = n.f17980a;
        int i6 = this.f22692e;
        switch (i6) {
            case 0:
                gi.k.m((e) obj, "it");
                return nVar;
            case 1:
                android.support.v4.media.e.w(obj);
                gi.k.m(null, "it");
                throw null;
            case 2:
                gi.k.m(obj, "it");
                return Boolean.valueOf(t5.f.i(obj));
            case 3:
                Animator animator = (Animator) obj;
                switch (i6) {
                    case 3:
                        gi.k.m(animator, "it");
                        return nVar;
                    default:
                        gi.k.m(animator, "it");
                        return nVar;
                }
            case 4:
                Animator animator2 = (Animator) obj;
                switch (i6) {
                    case 3:
                        gi.k.m(animator2, "it");
                        return nVar;
                    default:
                        gi.k.m(animator2, "it");
                        return nVar;
                }
            case 5:
                gi.k.m((Context) obj, "it");
                return o.f18313e;
            case 6:
                Map.Entry entry = (Map.Entry) obj;
                gi.k.m(entry, "entry");
                return BinderChecker.LINE_PREFIX + ((j1.d) entry.getKey()).f14712a + " = " + entry.getValue();
            case 7:
                ((Boolean) obj).booleanValue();
                return nVar;
            case 8:
                ((Boolean) obj).booleanValue();
                return nVar;
            case 9:
                k3.b bVar = (k3.b) obj;
                gi.k.m(bVar, "obj");
                return bVar.e();
            case 10:
                k3.b bVar2 = (k3.b) obj;
                gi.k.m(bVar2, "db");
                return Boolean.valueOf(bVar2.Q());
            case 11:
                k3.b bVar3 = (k3.b) obj;
                gi.k.m(bVar3, "obj");
                return bVar3.b();
            case 12:
                gi.k.m((k3.b) obj, "it");
                return null;
            case 13:
                j jVar = (j) obj;
                gi.k.m(jVar, "obj");
                return Long.valueOf(jVar.V());
            case 14:
                j jVar2 = (j) obj;
                gi.k.m(jVar2, "obj");
                return Integer.valueOf(jVar2.l());
            case 15:
                View view = (View) obj;
                gi.k.m(view, "view");
                Object parent = view.getParent();
                if (parent instanceof View) {
                    return (View) parent;
                }
                return null;
            case 16:
                View view2 = (View) obj;
                gi.k.m(view2, "view");
                Object tag = view2.getTag(R.id.view_tree_saved_state_registry_owner);
                if (tag instanceof h3.f) {
                    return (h3.f) tag;
                }
                return null;
            case 17:
                y3.f fVar = (y3.f) obj;
                gi.k.m(fVar, "it");
                return fVar;
            case 18:
                return a((z) obj);
            case 19:
                return a((z) obj);
            case 20:
                return a((z) obj);
            case 21:
                return a((z) obj);
            case 22:
                return a((z) obj);
            case 23:
                return a((z) obj);
            case 24:
                return a((z) obj);
            case 25:
                return a((z) obj);
            case 26:
                return a((z) obj);
            case 27:
                return a((z) obj);
            case 28:
                FileOutputStream fileOutputStream = (FileOutputStream) obj;
                gi.k.m(fileOutputStream, "fos");
                return fileOutputStream;
            default:
                FileInputStream fileInputStream = (FileInputStream) obj;
                gi.k.m(fileInputStream, "fos");
                return fileInputStream;
        }
    }
}
