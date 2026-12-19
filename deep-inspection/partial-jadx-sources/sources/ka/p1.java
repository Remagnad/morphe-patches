package ka;

import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.google.android.material.tabs.TabLayout;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.WeakHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f16326e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16327h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16327h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p1 p1Var = new p1(this.f16327h, continuation);
        p1Var.f16326e = ((Boolean) obj).booleanValue();
        return p1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        p1 p1Var = (p1) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        p1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ImageView imageView;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f16326e;
        ga.c cVar = this.f16327h.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        TabLayout tabLayout = cVar.f12094j.f12100e;
        gi.k.l(tabLayout, "applistContainerBinding.…Button.workspaceTabLayout");
        if (tabLayout.getTabCount() > 1) {
            int tabCount = tabLayout.getTabCount();
            int i6 = 0;
            for (int i10 = 0; i10 < tabCount; i10++) {
                z6.g gVarL = tabLayout.l(i10);
                if (gVarL != null) {
                    Object obj2 = gVarL.f26219a;
                    if (gi.k.d(obj2, "Personal") || gi.k.d(obj2, "Work")) {
                        i6++;
                    }
                }
            }
            if (tabLayout.V != 2) {
                ArrayList arrayList = tabLayout.f5256j;
                if (arrayList.get(i6) != null && ((z6.g) arrayList.get(i6)).f26226h != null) {
                    z6.i iVar = ((z6.g) arrayList.get(i6)).f26226h;
                    if (iVar.f26248v == null && iVar.f26245s != null) {
                        TextView textView = new TextView(tabLayout.getContext());
                        Resources resources = tabLayout.getResources();
                        if (iVar.f26248v == null) {
                            textView.setVisibility(8);
                            textView.setMinWidth(resources.getDimensionPixelSize(R.dimen.sesl_tab_badge_number_min_width));
                            float dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.sesl_tab_badge_number_text_size);
                            textView.setTextSize(0, dimensionPixelSize);
                            float f10 = tabLayout.getResources().getConfiguration().fontScale;
                            if (f10 > 1.2f) {
                                textView.setTextSize(0, (dimensionPixelSize / f10) * 1.2f);
                            }
                            textView.setGravity(17);
                            textView.setTextColor(resources.getColor(R.color.sesl_badge_text_color));
                            Drawable drawable = resources.getDrawable(R.drawable.sesl_tab_n_badge);
                            WeakHashMap weakHashMap = y0.y0.f25901a;
                            y0.k0.q(textView, drawable);
                            textView.setId(R.id.sesl_badge_n);
                            textView.setMaxLines(1);
                            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, resources.getDimensionPixelSize(R.dimen.sesl_tab_badge_number_height));
                            TextView textView2 = iVar.f26234h;
                            if ((textView2 != null ? textView2.getWidth() : -1) > 0 || (imageView = iVar.f26235i) == null || imageView.getVisibility() != 0) {
                                layoutParams.addRule(6, R.id.title);
                            } else {
                                layoutParams.addRule(6, R.id.icon);
                            }
                            layoutParams.setMargins(0, -resources.getDimensionPixelSize(R.dimen.sesl_tab_badge_offset_y), 0, 0);
                            iVar.f26245s.addView(textView, layoutParams);
                            iVar.f26248v = textView;
                        }
                    }
                    TextView textView3 = iVar.f26248v;
                    if (textView3 != null) {
                        textView3.setText("N");
                        if (z2) {
                            textView3.setVisibility(0);
                            int i11 = tabLayout.f5257j0;
                            if (i11 != -1) {
                                s0.b.g(textView3.getBackground(), i11);
                            }
                            int i12 = tabLayout.f5259k0;
                            if (i12 != -1) {
                                textView3.setTextColor(i12);
                            }
                            tabLayout.w();
                            textView3.requestLayout();
                        } else {
                            textView3.setVisibility(8);
                        }
                    }
                }
            }
        }
        return mm.n.f17980a;
    }
}
