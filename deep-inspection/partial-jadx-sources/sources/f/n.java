package f;

import android.content.Context;
import android.content.DialogInterface;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Message;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewStub;
import android.view.Window;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.TextView;
import androidx.appcompat.app.AlertController$RecycleListView;
import androidx.core.widget.NestedScrollView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class n {
    public TextView A;
    public TextView B;
    public View C;
    public ListAdapter D;
    public final int F;
    public final int G;
    public final int H;
    public final int I;
    public final int J;
    public int K;
    public d L;
    public final boolean M;
    public final l N;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10054a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n0 f10055b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Window f10056c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f10057d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public CharSequence f10058e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public CharSequence f10059f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public AlertController$RecycleListView f10060g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f10061h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f10062i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Button f10064k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public CharSequence f10065l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Message f10066m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Drawable f10067n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Button f10068o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CharSequence f10069p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Message f10070q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Drawable f10071r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Button f10072s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public CharSequence f10073t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public Message f10074u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Drawable f10075v;
    public NestedScrollView w;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Drawable f10077y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public ImageView f10078z;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f10063j = false;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f10076x = 0;
    public int E = -1;
    public final f O = new f(0, this);

    public n(Context context, n0 n0Var, Window window) {
        this.f10054a = context;
        this.f10055b = n0Var;
        this.f10056c = window;
        this.N = new l(n0Var);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, d.a.f8209e, R.attr.alertDialogStyle, 0);
        this.F = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        typedArrayObtainStyledAttributes.getResourceId(2, 0);
        this.G = typedArrayObtainStyledAttributes.getResourceId(5, 0);
        this.H = typedArrayObtainStyledAttributes.getResourceId(6, 0);
        this.I = typedArrayObtainStyledAttributes.getResourceId(9, 0);
        this.J = typedArrayObtainStyledAttributes.getResourceId(4, 0);
        this.M = typedArrayObtainStyledAttributes.getBoolean(8, true);
        this.f10057d = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, 0);
        typedArrayObtainStyledAttributes.recycle();
        n0Var.c().l(1);
    }

    public static boolean a(View view) {
        if (view.onCheckIsTextEditor()) {
            return true;
        }
        if (!(view instanceof ViewGroup)) {
            return false;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        while (childCount > 0) {
            childCount--;
            if (a(viewGroup.getChildAt(childCount))) {
                return true;
            }
        }
        return false;
    }

    public static void b(Button button) {
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) button.getLayoutParams();
        layoutParams.gravity = 1;
        layoutParams.weight = 0.5f;
        button.setLayoutParams(layoutParams);
    }

    public static void d(View view, View view2, View view3) {
        if (view2 != null) {
            view2.setVisibility(view.canScrollVertically(-1) ? 0 : 4);
        }
        if (view3 != null) {
            view3.setVisibility(view.canScrollVertically(1) ? 0 : 4);
        }
    }

    public static ViewGroup e(View view, View view2) {
        if (view == null) {
            if (view2 instanceof ViewStub) {
                view2 = ((ViewStub) view2).inflate();
            }
            return (ViewGroup) view2;
        }
        if (view2 != null) {
            ViewParent parent = view2.getParent();
            if (parent instanceof ViewGroup) {
                ((ViewGroup) parent).removeView(view2);
            }
        }
        if (view instanceof ViewStub) {
            view = ((ViewStub) view).inflate();
        }
        return (ViewGroup) view;
    }

    public final void c(TextView textView, int i6) {
        float f10 = this.f10054a.getResources().getConfiguration().fontScale;
        if (f10 > 1.3f) {
            textView.setTextSize(0, (i6 / f10) * 1.3f);
        }
    }

    public final void f(int i6, CharSequence charSequence, DialogInterface.OnClickListener onClickListener) {
        Message messageObtainMessage = onClickListener != null ? this.N.obtainMessage(i6, onClickListener) : null;
        if (i6 == -3) {
            this.f10073t = charSequence;
            this.f10074u = messageObtainMessage;
            this.f10075v = null;
        } else if (i6 == -2) {
            this.f10069p = charSequence;
            this.f10070q = messageObtainMessage;
            this.f10071r = null;
        } else {
            if (i6 != -1) {
                throw new IllegalArgumentException("Button does not exist");
            }
            this.f10065l = charSequence;
            this.f10066m = messageObtainMessage;
            this.f10067n = null;
        }
    }
}
