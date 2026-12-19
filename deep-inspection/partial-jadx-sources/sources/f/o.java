package f;

import android.content.Context;
import android.content.DialogInterface;
import android.graphics.drawable.Drawable;
import android.view.ContextThemeWrapper;
import android.view.DragEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.TextView;
import androidx.appcompat.app.AlertController$RecycleListView;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class o implements z0.u {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10081e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f10082h;

    public /* synthetic */ o(int i6, Object obj) {
        this.f10082h = obj;
        this.f10081e = i6;
    }

    public static void e(View view, qe.m mVar) {
        gi.k.m(mVar, "touchController");
        view.setAlpha(1 - Math.min(Math.abs(((qe.p) mVar).f20919m.y / view.getHeight()), 1.0f));
    }

    @Override // z0.u
    public final boolean a(View view) {
        ((BottomSheetBehavior) this.f10082h).D(this.f10081e);
        return true;
    }

    public final p b() {
        ListAdapter mVar;
        p pVar = new p(((k) this.f10082h).f9988a, this.f10081e);
        k kVar = (k) this.f10082h;
        View view = kVar.f9992e;
        n nVar = pVar.f10088k;
        int i6 = 0;
        if (view != null) {
            nVar.C = view;
        } else {
            CharSequence charSequence = kVar.f9991d;
            if (charSequence != null) {
                nVar.f10058e = charSequence;
                TextView textView = nVar.A;
                if (textView != null) {
                    textView.setText(charSequence);
                }
            }
            Drawable drawable = kVar.f9990c;
            if (drawable != null) {
                nVar.f10077y = drawable;
                nVar.f10076x = 0;
                ImageView imageView = nVar.f10078z;
                if (imageView != null) {
                    imageView.setVisibility(0);
                    nVar.f10078z.setImageDrawable(drawable);
                }
            }
        }
        CharSequence charSequence2 = kVar.f9993f;
        if (charSequence2 != null) {
            nVar.f10059f = charSequence2;
            TextView textView2 = nVar.B;
            if (textView2 != null) {
                textView2.setText(charSequence2);
            }
        }
        CharSequence charSequence3 = kVar.f9994g;
        if (charSequence3 != null) {
            nVar.f(-1, charSequence3, kVar.f9995h);
        }
        CharSequence charSequence4 = kVar.f9996i;
        if (charSequence4 != null) {
            nVar.f(-2, charSequence4, kVar.f9997j);
        }
        if (kVar.f9999l != null || kVar.f10000m != null) {
            AlertController$RecycleListView alertController$RecycleListView = (AlertController$RecycleListView) kVar.f9989b.inflate(nVar.G, (ViewGroup) null);
            if (kVar.f10004q) {
                mVar = new h(kVar, kVar.f9988a, nVar.H, kVar.f9999l, alertController$RecycleListView);
            } else {
                int i10 = kVar.f10005r ? nVar.I : nVar.J;
                mVar = kVar.f10000m;
                if (mVar == null) {
                    mVar = new m(kVar.f9988a, i10, kVar.f9999l);
                }
            }
            nVar.D = mVar;
            nVar.E = kVar.f10006s;
            if (kVar.f10001n != null) {
                alertController$RecycleListView.setOnItemClickListener(new i(i6, kVar, nVar));
            } else if (kVar.f10007t != null) {
                alertController$RecycleListView.setOnItemClickListener(new j(kVar, alertController$RecycleListView, nVar));
            }
            if (kVar.f10005r) {
                alertController$RecycleListView.setChoiceMode(1);
            } else if (kVar.f10004q) {
                alertController$RecycleListView.setChoiceMode(2);
            }
            nVar.f10060g = alertController$RecycleListView;
        }
        View view2 = kVar.f10002o;
        if (view2 != null) {
            nVar.f10061h = view2;
            nVar.f10062i = 0;
            nVar.f10063j = false;
        }
        ((k) this.f10082h).getClass();
        pVar.setCancelable(true);
        ((k) this.f10082h).getClass();
        pVar.setCanceledOnTouchOutside(true);
        ((k) this.f10082h).getClass();
        pVar.setOnCancelListener(null);
        ((k) this.f10082h).getClass();
        pVar.setOnDismissListener(null);
        DialogInterface.OnKeyListener onKeyListener = ((k) this.f10082h).f9998k;
        if (onKeyListener != null) {
            pVar.setOnKeyListener(onKeyListener);
        }
        return pVar;
    }

    public final int c() {
        if ((this.f10081e & 128) != 0) {
            return ((int[]) this.f10082h)[7];
        }
        return 65535;
    }

    public final void d(View view, DragEvent dragEvent) {
        gi.k.m(view, "view");
        gi.k.m(dragEvent, "event");
        int action = dragEvent.getAction();
        if (action == 4) {
            this.f10081e = 0;
            um.c cVar = (um.c) this.f10082h;
            if (cVar != null) {
                return;
            }
            return;
        }
        if (action != 5) {
            return;
        }
        if (view.getId() == R.id.drag_scroll_down) {
            if (this.f10081e != 2) {
                this.f10081e = 2;
                um.c cVar2 = (um.c) this.f10082h;
                if (cVar2 != null) {
                    return;
                }
                return;
            }
            return;
        }
        if (view.getId() != R.id.drag_scroll_up || this.f10081e == 1) {
            return;
        }
        this.f10081e = 1;
        um.c cVar3 = (um.c) this.f10082h;
        if (cVar3 != null) {
        }
    }

    public final void f(int i6, int i10) {
        if (i6 >= 0) {
            int[] iArr = (int[]) this.f10082h;
            if (i6 >= iArr.length) {
                return;
            }
            this.f10081e = (1 << i6) | this.f10081e;
            iArr[i6] = i10;
        }
    }

    public /* synthetic */ o(com.honeyspace.ui.common.parser.a aVar) {
    }

    public /* synthetic */ o(Object obj) {
    }

    public o(int i6, qe.k kVar) {
        gi.k.m(kVar, "swipeAnimator");
        this.f10081e = i6;
        this.f10082h = kVar;
    }

    public o() {
        this.f10082h = new int[10];
    }

    public o(Context context) {
        this(context, p.e(context, 0));
    }

    public o(Context context, int i6) {
        this.f10082h = new k(new ContextThemeWrapper(context, p.e(context, i6)));
        this.f10081e = i6;
    }

    public o(int i6, v0.h[] hVarArr) {
        this.f10081e = i6;
        this.f10082h = hVarArr;
    }
}
