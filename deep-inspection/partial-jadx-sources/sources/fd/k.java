package fd;

import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import androidx.viewpager2.widget.ViewPager2;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetContainer;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import eb.a3;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final StackedWidgetViewModel f11082e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final StackedWidgetContainer f11083h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ViewPager2 f11084i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final c f11085j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f11086k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f11087l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f11088m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public j f11089n;

    public k(StackedWidgetViewModel stackedWidgetViewModel, StackedWidgetContainer stackedWidgetContainer, ViewPager2 viewPager2, y yVar, boolean z2) {
        gi.k.m(stackedWidgetViewModel, "viewModel");
        this.f11082e = stackedWidgetViewModel;
        this.f11083h = stackedWidgetContainer;
        this.f11084i = viewPager2;
        this.f11085j = yVar;
        this.f11086k = z2;
        this.f11087l = "StackedWidgetEditAnimator";
        this.f11088m = new ArrayList();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void a(HoneyState honeyState, long j10, boolean z2) {
        gi.k.m(honeyState, "state");
        ArrayList arrayList = this.f11088m;
        arrayList.clear();
        StackedWidgetViewModel stackedWidgetViewModel = this.f11082e;
        cd.c cVar = (cd.c) stackedWidgetViewModel.f7149v.getValue();
        if (cVar != null) {
            StackedWidgetContainer stackedWidgetContainer = this.f11083h;
            Integer numValueOf = stackedWidgetContainer != null ? Integer.valueOf(stackedWidgetContainer.getWidth()) : null;
            Integer numValueOf2 = stackedWidgetContainer != null ? Integer.valueOf(stackedWidgetContainer.getHeight()) : null;
            int[] iArr = new int[2];
            if (stackedWidgetContainer != null) {
                stackedWidgetContainer.getLocationOnScreen(iArr);
            }
            cd.d dVar = cVar.f4520b;
            this.f11089n = new j(iArr[0] - dVar.f4523f, iArr[1] - dVar.f4524g, numValueOf != null ? numValueOf.intValue() : 0, numValueOf2 != null ? numValueOf2.intValue() : 0, dVar.f4526i, dVar.f4525h, 1.0f / stackedWidgetViewModel.q(), dVar.f4529l, j10);
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.addUpdateListener(new com.honeyspace.transition.anim.d(this, honeyState, 4, valueAnimatorOfFloat));
        valueAnimatorOfFloat.addListener(new r8.j(7, this, honeyState));
        LinearInterpolator linearInterpolator = gd.a.f12114a;
        valueAnimatorOfFloat.setInterpolator(linearInterpolator);
        valueAnimatorOfFloat.setDuration(300L);
        arrayList.add(new i(valueAnimatorOfFloat));
        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat2.addUpdateListener(new r8.c(this, valueAnimatorOfFloat2, z2, 4));
        valueAnimatorOfFloat2.addListener(new ka.m(this, z2));
        valueAnimatorOfFloat2.setInterpolator(linearInterpolator);
        valueAnimatorOfFloat2.setStartDelay(z2 ? 300L : 0L);
        valueAnimatorOfFloat2.setDuration(z2 ? 200L : 0L);
        arrayList.add(new i(valueAnimatorOfFloat2));
        j jVar = this.f11089n;
        if (jVar != null) {
            ValueAnimator valueAnimatorOfFloat3 = ValueAnimator.ofFloat(0.0f, 1.0f);
            valueAnimatorOfFloat3.addUpdateListener(new a3(this, valueAnimatorOfFloat3, z2, jVar));
            valueAnimatorOfFloat3.setInterpolator(gd.a.f12115b);
            valueAnimatorOfFloat3.setDuration(450L);
            valueAnimatorOfFloat3.addListener(new xb.k(this, z2, jVar, 1));
            arrayList.add(new i(valueAnimatorOfFloat3));
        }
    }

    public final void b(float f10, j jVar) {
        ViewPager2 viewPager2 = this.f11084i;
        ViewGroup.LayoutParams layoutParams = viewPager2.getLayoutParams();
        int i6 = jVar.f11073c;
        layoutParams.width = i6 + ((int) ((jVar.f11075e - i6) * f10));
        int i10 = jVar.f11076f;
        int i11 = jVar.f11074d;
        layoutParams.height = i11 + ((int) ((i10 - i11) * f10));
        viewPager2.setLayoutParams(layoutParams);
        for (View view : k9.a.B(viewPager2)) {
            float f11 = jVar.f11077g;
            ViewExtensionKt.setScale(view, ((1.0f - f11) * f10) + f11);
        }
        float f12 = jVar.f11071a;
        ExtensionFloat extensionFloat = ExtensionFloat.INSTANCE;
        viewPager2.setTranslationX(extensionFloat.comp(f10) * f12);
        viewPager2.setTranslationY(extensionFloat.comp(f10) * jVar.f11072b);
        viewPager2.setPageTransformer(new androidx.picker.widget.g(6, this, jVar));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f11087l;
    }
}
