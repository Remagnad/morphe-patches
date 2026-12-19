package k;

import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.view.Display;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.PopupWindow;
import android.widget.TextView;
import androidx.appcompat.widget.c2;
import androidx.appcompat.widget.l1;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f15984a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l f15985b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f15986c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f15987d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f15988e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public View f15989f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f15990g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f15991h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public y f15992i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public e0 f15993j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public PopupWindow.OnDismissListener f15994k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f15995l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final v f15996m;

    public x(Context context, l lVar, View view, boolean z2) {
        this(R.attr.actionOverflowMenuStyle, 0, context, view, lVar, z2);
    }

    public final u a() {
        if (this.f15993j == null) {
            Context context = this.f15984a;
            Display defaultDisplay = ((WindowManager) context.getSystemService("window")).getDefaultDisplay();
            Point point = new Point();
            w.a(defaultDisplay, point);
            Math.min(point.x, point.y);
            context.getResources().getDimensionPixelSize(R.dimen.abc_cascading_menus_min_smallest_width);
            Context context2 = this.f15984a;
            l lVar = this.f15985b;
            e0 e0Var = new e0(this.f15987d, this.f15988e, context2, this.f15989f, lVar, this.f15986c);
            if (!this.f15995l) {
                e0Var.f15892r = false;
            }
            e0Var.f15895u = this.f15996m;
            e0Var.f15896v = this.f15989f;
            e0Var.f15897x = this.f15992i;
            e0Var.f15884j.f15915k = this.f15991h;
            e0Var.C = this.f15990g;
            this.f15993j = e0Var;
        }
        return this.f15993j;
    }

    public final boolean b() {
        e0 e0Var = this.f15993j;
        return e0Var != null && e0Var.a();
    }

    public void c() {
        this.f15993j = null;
        PopupWindow.OnDismissListener onDismissListener = this.f15994k;
        if (onDismissListener != null) {
            onDismissListener.onDismiss();
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void d(int i6, int i10, boolean z2, boolean z3) {
        View view;
        androidx.appcompat.widget.b0 b0Var;
        u uVarA = a();
        e0 e0Var = (e0) uVarA;
        e0Var.D = z3;
        boolean z9 = false;
        if (z2) {
            View view2 = this.f15989f;
            WeakHashMap weakHashMap = y0.f25901a;
            boolean z10 = l0.d(view2) == 1;
            Context context = this.f15984a;
            int dimensionPixelOffset = context.getResources().getDimensionPixelOffset(R.dimen.sesl_menu_popup_offset_horizontal);
            if (z10) {
                e0Var.f15889o.f1366l = dimensionPixelOffset + i6;
            } else {
                e0Var.f15889o.f1366l = i6 - dimensionPixelOffset;
            }
            e0Var.f15889o.g(i10);
            int i11 = (int) ((context.getResources().getDisplayMetrics().density * 48.0f) / 2.0f);
            uVarA.f15981e = new Rect(i6 - i11, i10 - i11, i6 + i11, i10 + i11);
        }
        if (e0Var.a()) {
            z9 = true;
        } else if (!e0Var.f15899z && (view = e0Var.f15896v) != null) {
            e0Var.w = view;
            boolean z11 = e0Var.f15892r;
            c2 c2Var = e0Var.f15889o;
            if (!z11 && (b0Var = c2Var.D) != null) {
                b0Var.b(z11);
            }
            c2Var.D.setOnDismissListener(e0Var);
            c2Var.f1374t = e0Var;
            c2Var.C = true;
            androidx.appcompat.widget.b0 b0Var2 = c2Var.D;
            b0Var2.setFocusable(true);
            View view3 = e0Var.w;
            boolean z12 = e0Var.f15898y == null;
            ViewTreeObserver viewTreeObserver = view3.getViewTreeObserver();
            e0Var.f15898y = viewTreeObserver;
            if (z12) {
                viewTreeObserver.addOnGlobalLayoutListener(e0Var.f15893s);
            }
            view3.addOnAttachStateChangeListener(e0Var.f15894t);
            c2Var.f1373s = view3;
            c2Var.f1370p = e0Var.C;
            boolean z13 = e0Var.A;
            Context context2 = e0Var.f15882h;
            i iVar = e0Var.f15884j;
            if (!z13) {
                e0Var.B = u.j(iVar, context2, e0Var.f15886l);
                e0Var.A = true;
            }
            c2Var.p(e0Var.B);
            b0Var2.setInputMethodMode(2);
            Rect rect = e0Var.f15981e;
            c2Var.B = rect != null ? new Rect(rect) : null;
            c2Var.q();
            l1 l1Var = c2Var.f1363i;
            l1Var.setOnKeyListener(e0Var);
            boolean z14 = e0Var.f15890p;
            e0Var.f15891q = z14 ? null : l1Var;
            if (e0Var.D) {
                l lVar = e0Var.f15883i;
                if (lVar.f15932m != null && !z14) {
                    FrameLayout frameLayout = (FrameLayout) LayoutInflater.from(context2).inflate(R.layout.sesl_popup_menu_header_item_layout, (ViewGroup) l1Var, false);
                    TextView textView = (TextView) frameLayout.findViewById(android.R.id.title);
                    if (textView != null) {
                        textView.setText(lVar.f15932m);
                    }
                    frameLayout.setEnabled(false);
                    l1Var.addHeaderView(frameLayout, null, false);
                }
            }
            c2Var.n(iVar);
            c2Var.q();
            z9 = true;
        }
        if (!z9) {
            throw new IllegalStateException("StandardMenuPopup cannot be used without an anchor");
        }
    }

    public final boolean e(int i6, int i10) {
        if (b()) {
            return true;
        }
        if (this.f15989f == null) {
            return false;
        }
        d(i6, i10, true, true);
        return true;
    }

    public x(int i6, int i10, Context context, View view, l lVar, boolean z2) {
        this.f15990g = 8388611;
        this.f15995l = true;
        this.f15996m = new v(0, this);
        this.f15984a = context;
        this.f15985b = lVar;
        this.f15989f = view;
        this.f15986c = z2;
        this.f15987d = i6;
        this.f15988e = i10;
    }
}
