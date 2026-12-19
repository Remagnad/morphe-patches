package f;

import android.content.ContentResolver;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.AdapterView;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.TextView;
import androidx.appcompat.app.AlertController$RecycleListView;
import androidx.appcompat.widget.p1;
import androidx.core.widget.NestedScrollView;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class p extends n0 implements DialogInterface {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final n f10088k;

    public p(Context context, int i6) {
        super(context, e(context, i6));
        this.f10088k = new n(getContext(), this, getWindow());
    }

    public static int e(Context context, int i6) {
        if (((i6 >>> 24) & ScoverState.TYPE_NFC_SMART_COVER) >= 1) {
            return i6;
        }
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(R.attr.alertDialogTheme, typedValue, true);
        return typedValue.resourceId;
    }

    public final void f(int i6, String str, DialogInterface.OnClickListener onClickListener) {
        this.f10088k.f(i6, str, onClickListener);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0276  */
    /* JADX WARN: Code duplicated, block: B:101:0x027c  */
    /* JADX WARN: Code duplicated, block: B:107:0x0295  */
    /* JADX WARN: Code duplicated, block: B:109:0x02a1  */
    /* JADX WARN: Code duplicated, block: B:113:0x02c7  */
    /* JADX WARN: Code duplicated, block: B:114:0x02c9  */
    /* JADX WARN: Code duplicated, block: B:117:0x02cd A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:118:0x02cf  */
    /* JADX WARN: Code duplicated, block: B:119:0x02d5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:120:0x02d7  */
    /* JADX WARN: Code duplicated, block: B:121:0x02dd  */
    /* JADX WARN: Code duplicated, block: B:123:0x02e0  */
    /* JADX WARN: Code duplicated, block: B:125:0x02e7  */
    /* JADX WARN: Code duplicated, block: B:126:0x02e9  */
    /* JADX WARN: Code duplicated, block: B:128:0x02ec  */
    /* JADX WARN: Code duplicated, block: B:131:0x02f9  */
    /* JADX WARN: Code duplicated, block: B:132:0x02fb  */
    /* JADX WARN: Code duplicated, block: B:135:0x0304  */
    /* JADX WARN: Code duplicated, block: B:136:0x0306  */
    /* JADX WARN: Code duplicated, block: B:139:0x030f  */
    /* JADX WARN: Code duplicated, block: B:140:0x0311  */
    /* JADX WARN: Code duplicated, block: B:148:0x0328  */
    /* JADX WARN: Code duplicated, block: B:161:0x0354  */
    /* JADX WARN: Code duplicated, block: B:162:0x036c  */
    /* JADX WARN: Code duplicated, block: B:174:0x03e0  */
    /* JADX WARN: Code duplicated, block: B:177:0x03f7  */
    /* JADX WARN: Code duplicated, block: B:178:0x03f9  */
    /* JADX WARN: Code duplicated, block: B:183:0x0404  */
    /* JADX WARN: Code duplicated, block: B:186:0x040b  */
    /* JADX WARN: Code duplicated, block: B:187:0x040d  */
    /* JADX WARN: Code duplicated, block: B:192:0x0418  */
    /* JADX WARN: Code duplicated, block: B:197:0x0423  */
    /* JADX WARN: Code duplicated, block: B:203:0x0430  */
    /* JADX WARN: Code duplicated, block: B:216:0x0470  */
    /* JADX WARN: Code duplicated, block: B:217:0x047d  */
    /* JADX WARN: Code duplicated, block: B:220:0x0486  */
    /* JADX WARN: Code duplicated, block: B:223:0x0499  */
    /* JADX WARN: Code duplicated, block: B:226:0x04aa A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:227:0x04ac  */
    /* JADX WARN: Code duplicated, block: B:228:0x04af  */
    /* JADX WARN: Code duplicated, block: B:232:0x04b8  */
    /* JADX WARN: Code duplicated, block: B:234:0x04bc  */
    /* JADX WARN: Code duplicated, block: B:235:0x04c0  */
    /* JADX WARN: Code duplicated, block: B:236:0x04c2  */
    /* JADX WARN: Code duplicated, block: B:238:0x04c5  */
    /* JADX WARN: Code duplicated, block: B:240:0x04cd  */
    /* JADX WARN: Code duplicated, block: B:241:0x04d3  */
    /* JADX WARN: Code duplicated, block: B:243:0x04db  */
    /* JADX WARN: Code duplicated, block: B:244:0x04e1  */
    /* JADX WARN: Code duplicated, block: B:246:0x04e9  */
    /* JADX WARN: Code duplicated, block: B:253:0x04fe  */
    /* JADX WARN: Code duplicated, block: B:256:0x0505  */
    /* JADX WARN: Code duplicated, block: B:258:0x050b  */
    /* JADX WARN: Code duplicated, block: B:259:0x0510  */
    /* JADX WARN: Code duplicated, block: B:262:0x0518  */
    /* JADX WARN: Code duplicated, block: B:263:0x051d  */
    /* JADX WARN: Code duplicated, block: B:266:0x0524  */
    /* JADX WARN: Code duplicated, block: B:269:0x0529  */
    /* JADX WARN: Code duplicated, block: B:271:0x052d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:273:0x0530  */
    /* JADX WARN: Code duplicated, block: B:276:0x054a  */
    /* JADX WARN: Code duplicated, block: B:278:0x054f  */
    /* JADX WARN: Code duplicated, block: B:51:0x0159  */
    /* JADX WARN: Code duplicated, block: B:52:0x0164  */
    /* JADX WARN: Code duplicated, block: B:55:0x0171  */
    /* JADX WARN: Code duplicated, block: B:56:0x0173  */
    /* JADX WARN: Code duplicated, block: B:59:0x018c  */
    /* JADX WARN: Code duplicated, block: B:60:0x0197  */
    /* JADX WARN: Code duplicated, block: B:63:0x01ab  */
    /* JADX WARN: Code duplicated, block: B:66:0x01b4  */
    /* JADX WARN: Code duplicated, block: B:67:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:73:0x01da  */
    /* JADX WARN: Code duplicated, block: B:75:0x01e7  */
    /* JADX WARN: Code duplicated, block: B:76:0x01f6  */
    /* JADX WARN: Code duplicated, block: B:80:0x020f  */
    /* JADX WARN: Code duplicated, block: B:83:0x0218  */
    /* JADX WARN: Code duplicated, block: B:84:0x021e  */
    /* JADX WARN: Code duplicated, block: B:90:0x0239  */
    /* JADX WARN: Code duplicated, block: B:92:0x0244  */
    /* JADX WARN: Code duplicated, block: B:93:0x0253  */
    /* JADX WARN: Code duplicated, block: B:97:0x026d  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // f.n0, androidx.activity.j, android.app.Dialog
    public final void onCreate(Bundle bundle) {
        boolean z2;
        boolean z3;
        TypedValue typedValue;
        int color;
        boolean z9;
        TypedValue typedValue2;
        int color2;
        boolean zIsEmpty;
        int i6;
        Drawable drawable;
        int i10;
        Drawable drawable2;
        Drawable drawable3;
        TypedValue typedValue3;
        boolean z10;
        boolean z11;
        boolean z12;
        boolean z13;
        boolean z14;
        View viewFindViewById;
        int i11;
        View viewFindViewById2;
        int i12;
        boolean z15;
        int i13;
        boolean z16;
        boolean z17;
        boolean z18;
        View view;
        boolean z19;
        View view2;
        int i14;
        int dimensionPixelSize;
        int i15;
        AlertController$RecycleListView alertController$RecycleListView;
        AlertController$RecycleListView alertController$RecycleListView2;
        ListAdapter listAdapter;
        View view3;
        View viewFindViewById3;
        View viewFindViewById4;
        int paddingTop;
        int paddingBottom;
        NestedScrollView nestedScrollView;
        ViewGroup viewGroup;
        boolean z20;
        AlertController$RecycleListView alertController$RecycleListView3;
        ViewGroup viewGroup2;
        super.onCreate(bundle);
        final n nVar = this.f10088k;
        nVar.f10055b.setContentView(nVar.F);
        Window window = nVar.f10056c;
        View viewFindViewById5 = window.findViewById(R.id.parentPanel);
        viewFindViewById5.addOnLayoutChangeListener(new g(nVar, viewFindViewById5, 0));
        View viewFindViewById6 = viewFindViewById5.findViewById(R.id.topPanel);
        View viewFindViewById7 = viewFindViewById5.findViewById(R.id.contentPanel);
        View viewFindViewById8 = viewFindViewById5.findViewById(R.id.buttonPanel);
        ViewGroup viewGroup3 = (ViewGroup) viewFindViewById5.findViewById(R.id.customPanel);
        View viewInflate = nVar.f10061h;
        Context context = nVar.f10054a;
        if (viewInflate == null) {
            viewInflate = nVar.f10062i != 0 ? LayoutInflater.from(context).inflate(nVar.f10062i, viewGroup3, false) : null;
        }
        boolean z21 = viewInflate != null;
        if (!z21 || !n.a(viewInflate)) {
            window.setFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND, AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND);
        }
        if (z21) {
            FrameLayout frameLayout = (FrameLayout) window.findViewById(R.id.custom);
            frameLayout.addView(viewInflate, new ViewGroup.LayoutParams(-1, -1));
            if (nVar.f10063j) {
                frameLayout.setPadding(0, 0, 0, 0);
            }
            if (nVar.f10060g != null) {
                if (viewGroup3.getLayoutParams() instanceof LinearLayout.LayoutParams) {
                    ((LinearLayout.LayoutParams) viewGroup3.getLayoutParams()).weight = 0.0f;
                } else {
                    ((LinearLayout.LayoutParams) ((p1) viewGroup3.getLayoutParams())).weight = 0.0f;
                }
            }
        } else {
            viewGroup3.setVisibility(8);
        }
        View viewFindViewById9 = viewGroup3.findViewById(R.id.topPanel);
        View viewFindViewById10 = viewGroup3.findViewById(R.id.contentPanel);
        View viewFindViewById11 = viewGroup3.findViewById(R.id.buttonPanel);
        ViewGroup viewGroupE = n.e(viewFindViewById9, viewFindViewById6);
        ViewGroup viewGroupE2 = n.e(viewFindViewById10, viewFindViewById7);
        ViewGroup viewGroupE3 = n.e(viewFindViewById11, viewFindViewById8);
        nVar.L = viewGroupE3 == viewFindViewById8 ? new x0.a() { // from class: f.d
            @Override // x0.a
            public final void accept(Object obj) {
                LinearLayout linearLayout;
                ViewGroup viewGroup4 = (ViewGroup) obj;
                nVar.getClass();
                if (viewGroup4 == null || (linearLayout = (LinearLayout) viewGroup4.findViewById(R.id.buttonBarLayout)) == null) {
                    return;
                }
                ArrayList arrayList = new ArrayList();
                int childCount = linearLayout.getChildCount();
                int i16 = 0;
                for (int i17 = 0; i17 < childCount; i17++) {
                    View childAt = linearLayout.getChildAt(i17);
                    if ((childAt instanceof Button) && childAt.getVisibility() != 8) {
                        arrayList.add(childAt);
                    }
                }
                linearLayout.post(new e(i16, linearLayout, arrayList));
            }
        } : 0;
        NestedScrollView nestedScrollView2 = (NestedScrollView) window.findViewById(R.id.scrollView);
        nVar.w = nestedScrollView2;
        nestedScrollView2.setFocusable(false);
        nVar.w.setNestedScrollingEnabled(false);
        TextView textView = (TextView) viewGroupE2.findViewById(android.R.id.message);
        nVar.B = textView;
        if (textView != null) {
            CharSequence charSequence = nVar.f10059f;
            if (charSequence != null) {
                textView.setText(charSequence);
                nVar.c(nVar.B, context.getResources().getDimensionPixelSize(R.dimen.sesl_dialog_body_text_size));
            } else {
                textView.setVisibility(8);
                nVar.w.removeView(nVar.B);
                if (nVar.f10060g != null) {
                    ViewGroup viewGroup4 = (ViewGroup) nVar.w.getParent();
                    int iIndexOfChild = viewGroup4.indexOfChild(nVar.w);
                    viewGroup4.removeViewAt(iIndexOfChild);
                    viewGroup4.addView(nVar.f10060g, iIndexOfChild, new ViewGroup.LayoutParams(-1, -1));
                } else {
                    viewGroupE2.setVisibility(8);
                }
            }
        }
        ContentResolver contentResolver = context.getContentResolver();
        if (contentResolver != null) {
            z2 = true;
            z3 = Settings.System.getInt(contentResolver, "show_button_background", 0) == 1;
            typedValue = new TypedValue();
            context.getTheme().resolveAttribute(android.R.attr.colorBackground, typedValue, z2);
            if (typedValue.resourceId > 0) {
                color = context.getResources().getColor(typedValue.resourceId);
            } else {
                color = -1;
            }
            if (Settings.System.getString(context.getContentResolver(), "current_sec_active_themepackage") != null) {
                z9 = true;
            } else {
                z9 = false;
            }
            typedValue2 = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.colorPrimaryDark, typedValue2, true);
            if (typedValue2.resourceId != 0) {
                color2 = context.getResources().getColor(typedValue2.resourceId);
            } else {
                color2 = typedValue2.data;
            }
            Button button = (Button) viewGroupE3.findViewById(android.R.id.button1);
            nVar.f10064k = button;
            f fVar = nVar.O;
            button.setOnClickListener(fVar);
            if (z9) {
                nVar.f10064k.setTextColor(color2);
            }
            if (typedValue.resourceId > 0) {
                k9.c.C0(color, nVar.f10064k, z3);
            } else {
                k9.c.D0(nVar.f10064k, z3);
            }
            zIsEmpty = TextUtils.isEmpty(nVar.f10065l);
            i6 = nVar.f10057d;
            if (zIsEmpty || nVar.f10067n != null) {
                nVar.f10064k.setText(nVar.f10065l);
                drawable = nVar.f10067n;
                if (drawable != null) {
                    drawable.setBounds(0, 0, i6, i6);
                    nVar.f10064k.setCompoundDrawables(nVar.f10067n, null, null, null);
                }
                nVar.f10064k.setVisibility(0);
                i10 = 1;
            } else {
                nVar.f10064k.setVisibility(8);
                viewFindViewById6 = viewFindViewById6;
                i10 = 0;
            }
            Button button2 = (Button) viewGroupE3.findViewById(android.R.id.button2);
            nVar.f10068o = button2;
            button2.setOnClickListener(fVar);
            if (z9) {
                nVar.f10068o.setTextColor(color2);
            }
            if (typedValue.resourceId > 0) {
                k9.c.C0(color, nVar.f10068o, z3);
            } else {
                k9.c.D0(nVar.f10068o, z3);
            }
            if (TextUtils.isEmpty(nVar.f10069p) || nVar.f10071r != null) {
                nVar.f10068o.setText(nVar.f10069p);
                drawable2 = nVar.f10071r;
                if (drawable2 != null) {
                    drawable2.setBounds(0, 0, i6, i6);
                    nVar.f10068o.setCompoundDrawables(nVar.f10071r, null, null, null);
                }
                nVar.f10068o.setVisibility(0);
                i10 |= 2;
            } else {
                nVar.f10068o.setVisibility(8);
                viewGroup3 = viewGroup3;
            }
            Button button3 = (Button) viewGroupE3.findViewById(android.R.id.button3);
            nVar.f10072s = button3;
            button3.setOnClickListener(fVar);
            if (z9) {
                nVar.f10072s.setTextColor(color2);
            }
            if (typedValue.resourceId > 0) {
                k9.c.C0(color, nVar.f10072s, z3);
            } else {
                k9.c.D0(nVar.f10072s, z3);
            }
            if (TextUtils.isEmpty(nVar.f10073t) || nVar.f10075v != null) {
                nVar.f10072s.setText(nVar.f10073t);
                drawable3 = nVar.f10075v;
                if (drawable3 != null) {
                    drawable3.setBounds(0, 0, i6, i6);
                    nVar.f10072s.setCompoundDrawables(nVar.f10075v, null, null, null);
                }
                nVar.f10072s.setVisibility(0);
                i10 |= 4;
            } else {
                nVar.f10072s.setVisibility(8);
            }
            typedValue3 = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.alertDialogCenterButtons, typedValue3, true);
            if (typedValue3.data != 0) {
                z10 = true;
            } else {
                z10 = false;
            }
            if (z10) {
                if (i10 == 1) {
                    n.b(nVar.f10064k);
                } else if (i10 == 2) {
                    n.b(nVar.f10068o);
                } else if (i10 == 4) {
                    n.b(nVar.f10072s);
                }
            }
            if (i10 != 0) {
                z11 = true;
            } else {
                z11 = false;
            }
            if (!z11) {
                viewGroupE3.setVisibility(8);
            }
            if (nVar.f10072s.getVisibility() == 0) {
                z12 = true;
            } else {
                z12 = false;
            }
            if (nVar.f10064k.getVisibility() == 0) {
                z13 = true;
            } else {
                z13 = false;
            }
            if (nVar.f10068o.getVisibility() == 0) {
                z14 = true;
            } else {
                z14 = false;
            }
            viewFindViewById = window.findViewById(R.id.sem_divider2);
            if (viewFindViewById == null && ((z12 && z13) || (z12 && z14))) {
                i11 = 0;
                viewFindViewById.setVisibility(0);
            } else {
                i11 = 0;
            }
            viewFindViewById2 = window.findViewById(R.id.sem_divider1);
            if (viewFindViewById2 != null && z13 && z14) {
                viewFindViewById2.setVisibility(i11);
            }
            if (nVar.L != null && (viewGroup2 = (ViewGroup) viewGroupE3.findViewById(R.id.buttonBarLayout)) != null) {
                nVar.L.accept(viewGroup2);
            }
            if (nVar.C != null) {
                viewGroupE.addView(nVar.C, 0, new ViewGroup.LayoutParams(-1, -2));
                i12 = 8;
                window.findViewById(R.id.title_template).setVisibility(8);
            } else {
                nVar.f10078z = (ImageView) window.findViewById(android.R.id.icon);
                if ((!TextUtils.isEmpty(nVar.f10058e)) || !nVar.M) {
                    i12 = 8;
                    window.findViewById(R.id.title_template).setVisibility(8);
                    nVar.f10078z.setVisibility(8);
                    viewGroupE.setVisibility(8);
                } else {
                    TextView textView2 = (TextView) window.findViewById(R.id.alertTitle);
                    nVar.A = textView2;
                    textView2.setText(nVar.f10058e);
                    nVar.c(nVar.A, context.getResources().getDimensionPixelSize(R.dimen.sesl_dialog_title_text_size));
                    int i16 = nVar.f10076x;
                    if (i16 != 0) {
                        nVar.f10078z.setImageResource(i16);
                    } else {
                        Drawable drawable4 = nVar.f10077y;
                        if (drawable4 != null) {
                            nVar.f10078z.setImageDrawable(drawable4);
                        } else {
                            nVar.A.setPadding(nVar.f10078z.getPaddingLeft(), nVar.f10078z.getPaddingTop(), nVar.f10078z.getPaddingRight(), nVar.f10078z.getPaddingBottom());
                            i12 = 8;
                            nVar.f10078z.setVisibility(8);
                        }
                    }
                    i12 = 8;
                }
            }
            if (viewGroup3.getVisibility() != i12) {
                z15 = true;
            } else {
                z15 = false;
            }
            if (viewGroupE != null || viewGroupE.getVisibility() == i12) {
                i13 = 0;
            } else {
                i13 = 1;
            }
            if (viewGroupE3.getVisibility() != i12) {
                z16 = true;
            } else {
                z16 = false;
            }
            if (viewFindViewById6 != null || viewFindViewById6.getVisibility() == i12) {
                z17 = false;
            } else {
                z17 = true;
            }
            if (viewFindViewById7 != 0 || viewFindViewById7.getVisibility() == i12) {
                z18 = false;
            } else {
                z18 = true;
            }
            view = nVar.C;
            if (view != null || view.getVisibility() == i12) {
                z19 = false;
            } else {
                z19 = true;
            }
            if ((z15 || z17 || z18) && !z19) {
                view2 = viewFindViewById5;
                i14 = 0;
            } else {
                view2 = viewFindViewById5;
                i14 = 0;
                view2.setPadding(0, 0, 0, 0);
            }
            if (z15 && z17 && !z18) {
                View viewFindViewById12 = view2.findViewById(R.id.title_template);
                int dimensionPixelSize2 = context.getResources().getDimensionPixelSize(R.dimen.sesl_dialog_padding_horizontal);
                viewFindViewById12.setPadding(dimensionPixelSize2, i14, dimensionPixelSize2, i14);
            }
            dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.sesl_dialog_button_text_size);
            if (nVar.f10064k.getVisibility() != 8) {
                i15 = 0;
                nVar.f10064k.setTextSize(0, dimensionPixelSize);
                nVar.c(nVar.f10064k, dimensionPixelSize);
            } else {
                i15 = 0;
            }
            if (nVar.f10068o.getVisibility() != 8) {
                nVar.f10068o.setTextSize(i15, dimensionPixelSize);
                nVar.c(nVar.f10068o, dimensionPixelSize);
            }
            if (nVar.f10072s.getVisibility() != 8) {
                nVar.f10072s.setTextSize(i15, dimensionPixelSize);
                nVar.c(nVar.f10072s, dimensionPixelSize);
            }
            if (!view2.isInTouchMode()) {
                if (z15) {
                    viewGroup = viewGroup3;
                } else {
                    viewGroup = viewGroupE2;
                }
                if (viewGroup.requestFocus()) {
                    z20 = true;
                } else {
                    alertController$RecycleListView3 = nVar.f10060g;
                    if (alertController$RecycleListView3 != null) {
                        alertController$RecycleListView3.setSelection(0);
                        z20 = true;
                    } else {
                        z20 = false;
                    }
                }
                if (!z20) {
                    if (nVar.f10064k.getVisibility() == 0) {
                        nVar.f10064k.requestFocus();
                    } else if (nVar.f10068o.getVisibility() == 0) {
                        nVar.f10068o.requestFocus();
                    } else if (nVar.f10072s.getVisibility() == 0) {
                        nVar.f10072s.requestFocus();
                    }
                }
            }
            if (i13 != 0 && (nestedScrollView = nVar.w) != null) {
                nestedScrollView.setClipToPadding(true);
            }
            alertController$RecycleListView = nVar.f10060g;
            if (alertController$RecycleListView instanceof AlertController$RecycleListView) {
                alertController$RecycleListView.getClass();
                if (z16 || i13 == 0) {
                    int paddingLeft = alertController$RecycleListView.getPaddingLeft();
                    if (i13 != 0) {
                        paddingTop = alertController$RecycleListView.getPaddingTop();
                    } else {
                        paddingTop = alertController$RecycleListView.f698e;
                    }
                    int paddingRight = alertController$RecycleListView.getPaddingRight();
                    if (z16) {
                        paddingBottom = alertController$RecycleListView.getPaddingBottom();
                    } else {
                        paddingBottom = alertController$RecycleListView.f699h;
                    }
                    alertController$RecycleListView.setPadding(paddingLeft, paddingTop, paddingRight, paddingBottom);
                }
            }
            if (!z15) {
                view3 = nVar.f10060g;
                if (view3 == null) {
                    view3 = nVar.w;
                }
                if (view3 != null) {
                    int i17 = z16 ? 2 : 0;
                    viewFindViewById3 = window.findViewById(R.id.scrollIndicatorUp);
                    viewFindViewById4 = window.findViewById(R.id.scrollIndicatorDown);
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    y0.r0.d(view3, i13 | i17, 3);
                    if (viewFindViewById3 != null) {
                        viewGroupE2.removeView(viewFindViewById3);
                    }
                    if (viewFindViewById4 != null) {
                        viewGroupE2.removeView(viewFindViewById4);
                    }
                }
            }
            alertController$RecycleListView2 = nVar.f10060g;
            if (alertController$RecycleListView2 != null || (listAdapter = nVar.D) == null) {
            }
            alertController$RecycleListView2.setAdapter(listAdapter);
            Method methodC = k9.c.C(AdapterView.class, "hidden_semSetBottomColor", Integer.TYPE);
            if (methodC != null) {
                k9.c.m0(alertController$RecycleListView2, methodC, 0);
            }
            int i18 = nVar.E;
            if (i18 > -1) {
                alertController$RecycleListView2.setItemChecked(i18, true);
                alertController$RecycleListView2.setSelectionFromTop(i18, context.getResources().getDimensionPixelSize(R.dimen.sesl_select_dialog_padding_top));
                return;
            }
            return;
        }
        z2 = true;
        typedValue = new TypedValue();
        context.getTheme().resolveAttribute(android.R.attr.colorBackground, typedValue, z2);
        if (typedValue.resourceId > 0) {
            color = context.getResources().getColor(typedValue.resourceId);
        } else {
            color = -1;
        }
        if (Settings.System.getString(context.getContentResolver(), "current_sec_active_themepackage") != null) {
            z9 = true;
        } else {
            z9 = false;
        }
        typedValue2 = new TypedValue();
        context.getTheme().resolveAttribute(R.attr.colorPrimaryDark, typedValue2, true);
        if (typedValue2.resourceId != 0) {
            color2 = context.getResources().getColor(typedValue2.resourceId);
        } else {
            color2 = typedValue2.data;
        }
        Button button4 = (Button) viewGroupE3.findViewById(android.R.id.button1);
        nVar.f10064k = button4;
        f fVar2 = nVar.O;
        button4.setOnClickListener(fVar2);
        if (z9) {
            nVar.f10064k.setTextColor(color2);
        }
        if (typedValue.resourceId > 0) {
            k9.c.C0(color, nVar.f10064k, z3);
        } else {
            k9.c.D0(nVar.f10064k, z3);
        }
        zIsEmpty = TextUtils.isEmpty(nVar.f10065l);
        i6 = nVar.f10057d;
        if (zIsEmpty) {
            nVar.f10064k.setText(nVar.f10065l);
            drawable = nVar.f10067n;
            if (drawable != null) {
                drawable.setBounds(0, 0, i6, i6);
                nVar.f10064k.setCompoundDrawables(nVar.f10067n, null, null, null);
            }
            nVar.f10064k.setVisibility(0);
            i10 = 1;
        } else {
            nVar.f10064k.setText(nVar.f10065l);
            drawable = nVar.f10067n;
            if (drawable != null) {
                drawable.setBounds(0, 0, i6, i6);
                nVar.f10064k.setCompoundDrawables(nVar.f10067n, null, null, null);
            }
            nVar.f10064k.setVisibility(0);
            i10 = 1;
        }
        Button button5 = (Button) viewGroupE3.findViewById(android.R.id.button2);
        nVar.f10068o = button5;
        button5.setOnClickListener(fVar2);
        if (z9) {
            nVar.f10068o.setTextColor(color2);
        }
        if (typedValue.resourceId > 0) {
            k9.c.C0(color, nVar.f10068o, z3);
        } else {
            k9.c.D0(nVar.f10068o, z3);
        }
        if (TextUtils.isEmpty(nVar.f10069p)) {
            nVar.f10068o.setText(nVar.f10069p);
            drawable2 = nVar.f10071r;
            if (drawable2 != null) {
                drawable2.setBounds(0, 0, i6, i6);
                nVar.f10068o.setCompoundDrawables(nVar.f10071r, null, null, null);
            }
            nVar.f10068o.setVisibility(0);
            i10 |= 2;
        } else {
            nVar.f10068o.setText(nVar.f10069p);
            drawable2 = nVar.f10071r;
            if (drawable2 != null) {
                drawable2.setBounds(0, 0, i6, i6);
                nVar.f10068o.setCompoundDrawables(nVar.f10071r, null, null, null);
            }
            nVar.f10068o.setVisibility(0);
            i10 |= 2;
        }
        Button button6 = (Button) viewGroupE3.findViewById(android.R.id.button3);
        nVar.f10072s = button6;
        button6.setOnClickListener(fVar2);
        if (z9) {
            nVar.f10072s.setTextColor(color2);
        }
        if (typedValue.resourceId > 0) {
            k9.c.C0(color, nVar.f10072s, z3);
        } else {
            k9.c.D0(nVar.f10072s, z3);
        }
        if (TextUtils.isEmpty(nVar.f10073t)) {
            nVar.f10072s.setText(nVar.f10073t);
            drawable3 = nVar.f10075v;
            if (drawable3 != null) {
                drawable3.setBounds(0, 0, i6, i6);
                nVar.f10072s.setCompoundDrawables(nVar.f10075v, null, null, null);
            }
            nVar.f10072s.setVisibility(0);
            i10 |= 4;
        } else {
            nVar.f10072s.setText(nVar.f10073t);
            drawable3 = nVar.f10075v;
            if (drawable3 != null) {
                drawable3.setBounds(0, 0, i6, i6);
                nVar.f10072s.setCompoundDrawables(nVar.f10075v, null, null, null);
            }
            nVar.f10072s.setVisibility(0);
            i10 |= 4;
        }
        typedValue3 = new TypedValue();
        context.getTheme().resolveAttribute(R.attr.alertDialogCenterButtons, typedValue3, true);
        if (typedValue3.data != 0) {
            z10 = true;
        } else {
            z10 = false;
        }
        if (z10) {
            if (i10 == 1) {
                n.b(nVar.f10064k);
            } else if (i10 == 2) {
                n.b(nVar.f10068o);
            } else if (i10 == 4) {
                n.b(nVar.f10072s);
            }
        }
        if (i10 != 0) {
            z11 = true;
        } else {
            z11 = false;
        }
        if (!z11) {
            viewGroupE3.setVisibility(8);
        }
        if (nVar.f10072s.getVisibility() == 0) {
            z12 = true;
        } else {
            z12 = false;
        }
        if (nVar.f10064k.getVisibility() == 0) {
            z13 = true;
        } else {
            z13 = false;
        }
        if (nVar.f10068o.getVisibility() == 0) {
            z14 = true;
        } else {
            z14 = false;
        }
        viewFindViewById = window.findViewById(R.id.sem_divider2);
        if (viewFindViewById == null) {
            i11 = 0;
        } else {
            i11 = 0;
        }
        viewFindViewById2 = window.findViewById(R.id.sem_divider1);
        if (viewFindViewById2 != null) {
            viewFindViewById2.setVisibility(i11);
        }
        if (nVar.L != null) {
            nVar.L.accept(viewGroup2);
        }
        if (nVar.C != null) {
            viewGroupE.addView(nVar.C, 0, new ViewGroup.LayoutParams(-1, -2));
            i12 = 8;
            window.findViewById(R.id.title_template).setVisibility(8);
        } else {
            nVar.f10078z = (ImageView) window.findViewById(android.R.id.icon);
            if (!TextUtils.isEmpty(nVar.f10058e)) {
                i12 = 8;
                window.findViewById(R.id.title_template).setVisibility(8);
                nVar.f10078z.setVisibility(8);
                viewGroupE.setVisibility(8);
            } else {
                i12 = 8;
                window.findViewById(R.id.title_template).setVisibility(8);
                nVar.f10078z.setVisibility(8);
                viewGroupE.setVisibility(8);
            }
        }
        if (viewGroup3.getVisibility() != i12) {
            z15 = true;
        } else {
            z15 = false;
        }
        if (viewGroupE != null) {
            i13 = 0;
        } else {
            i13 = 0;
        }
        if (viewGroupE3.getVisibility() != i12) {
            z16 = true;
        } else {
            z16 = false;
        }
        if (viewFindViewById6 != null) {
            z17 = false;
        } else {
            z17 = false;
        }
        if (viewFindViewById7 != 0) {
            z18 = false;
        } else {
            z18 = false;
        }
        view = nVar.C;
        if (view != null) {
            z19 = false;
        } else {
            z19 = false;
        }
        if (z15) {
            view2 = viewFindViewById5;
            i14 = 0;
        } else {
            view2 = viewFindViewById5;
            i14 = 0;
        }
        if (z15) {
            View viewFindViewById13 = view2.findViewById(R.id.title_template);
            int dimensionPixelSize3 = context.getResources().getDimensionPixelSize(R.dimen.sesl_dialog_padding_horizontal);
            viewFindViewById13.setPadding(dimensionPixelSize3, i14, dimensionPixelSize3, i14);
        }
        dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.sesl_dialog_button_text_size);
        if (nVar.f10064k.getVisibility() != 8) {
            i15 = 0;
            nVar.f10064k.setTextSize(0, dimensionPixelSize);
            nVar.c(nVar.f10064k, dimensionPixelSize);
        } else {
            i15 = 0;
        }
        if (nVar.f10068o.getVisibility() != 8) {
            nVar.f10068o.setTextSize(i15, dimensionPixelSize);
            nVar.c(nVar.f10068o, dimensionPixelSize);
        }
        if (nVar.f10072s.getVisibility() != 8) {
            nVar.f10072s.setTextSize(i15, dimensionPixelSize);
            nVar.c(nVar.f10072s, dimensionPixelSize);
        }
        if (!view2.isInTouchMode()) {
            if (z15) {
                viewGroup = viewGroup3;
            } else {
                viewGroup = viewGroupE2;
            }
            if (viewGroup.requestFocus()) {
                alertController$RecycleListView3 = nVar.f10060g;
                if (alertController$RecycleListView3 != null) {
                    alertController$RecycleListView3.setSelection(0);
                    z20 = true;
                } else {
                    z20 = false;
                }
            } else {
                z20 = true;
            }
            if (!z20) {
                if (nVar.f10064k.getVisibility() == 0) {
                    nVar.f10064k.requestFocus();
                } else if (nVar.f10068o.getVisibility() == 0) {
                    nVar.f10068o.requestFocus();
                } else if (nVar.f10072s.getVisibility() == 0) {
                    nVar.f10072s.requestFocus();
                }
            }
        }
        if (i13 != 0) {
            nestedScrollView.setClipToPadding(true);
        }
        alertController$RecycleListView = nVar.f10060g;
        if (alertController$RecycleListView instanceof AlertController$RecycleListView) {
            alertController$RecycleListView.getClass();
            if (z16) {
                int paddingLeft2 = alertController$RecycleListView.getPaddingLeft();
                if (i13 != 0) {
                    paddingTop = alertController$RecycleListView.getPaddingTop();
                } else {
                    paddingTop = alertController$RecycleListView.f698e;
                }
                int paddingRight2 = alertController$RecycleListView.getPaddingRight();
                if (z16) {
                    paddingBottom = alertController$RecycleListView.getPaddingBottom();
                } else {
                    paddingBottom = alertController$RecycleListView.f699h;
                }
                alertController$RecycleListView.setPadding(paddingLeft2, paddingTop, paddingRight2, paddingBottom);
            } else {
                int paddingLeft3 = alertController$RecycleListView.getPaddingLeft();
                if (i13 != 0) {
                    paddingTop = alertController$RecycleListView.getPaddingTop();
                } else {
                    paddingTop = alertController$RecycleListView.f698e;
                }
                int paddingRight3 = alertController$RecycleListView.getPaddingRight();
                if (z16) {
                    paddingBottom = alertController$RecycleListView.getPaddingBottom();
                } else {
                    paddingBottom = alertController$RecycleListView.f699h;
                }
                alertController$RecycleListView.setPadding(paddingLeft3, paddingTop, paddingRight3, paddingBottom);
            }
        }
        if (!z15) {
            view3 = nVar.f10060g;
            if (view3 == null) {
                view3 = nVar.w;
            }
            if (view3 != null) {
                if (z16) {
                }
                viewFindViewById3 = window.findViewById(R.id.scrollIndicatorUp);
                viewFindViewById4 = window.findViewById(R.id.scrollIndicatorDown);
                WeakHashMap weakHashMap2 = y0.y0.f25901a;
                y0.r0.d(view3, i13 | i17, 3);
                if (viewFindViewById3 != null) {
                    viewGroupE2.removeView(viewFindViewById3);
                }
                if (viewFindViewById4 != null) {
                    viewGroupE2.removeView(viewFindViewById4);
                }
            }
        }
        alertController$RecycleListView2 = nVar.f10060g;
        if (alertController$RecycleListView2 != null) {
        }
    }

    @Override // android.app.Dialog, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i6, KeyEvent keyEvent) {
        NestedScrollView nestedScrollView = this.f10088k.w;
        if (nestedScrollView != null && nestedScrollView.m(keyEvent)) {
            return true;
        }
        return super.onKeyDown(i6, keyEvent);
    }

    @Override // android.app.Dialog, android.view.KeyEvent.Callback
    public final boolean onKeyUp(int i6, KeyEvent keyEvent) {
        NestedScrollView nestedScrollView = this.f10088k.w;
        if (nestedScrollView != null && nestedScrollView.m(keyEvent)) {
            return true;
        }
        return super.onKeyUp(i6, keyEvent);
    }

    @Override // f.n0, android.app.Dialog
    public final void setTitle(CharSequence charSequence) {
        super.setTitle(charSequence);
        n nVar = this.f10088k;
        nVar.f10058e = charSequence;
        TextView textView = nVar.A;
        if (textView != null) {
            textView.setText(charSequence);
        }
    }
}
