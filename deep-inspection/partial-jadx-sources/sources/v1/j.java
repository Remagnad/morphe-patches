package v1;

import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.ImageView;
import android.widget.TextView;
import com.facebook.shimmer.ShimmerFrameLayout;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import kotlinx.coroutines.DisposableHandle;

/* JADX INFO: loaded from: classes.dex */
public class j extends m implements l {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ShimmerFrameLayout f24205i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ImageView f24206j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ImageView f24207k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final TextView f24208l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final mm.j f24209m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public g f24210n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(View view) {
        super(view);
        gi.k.m(view, "view");
        View viewFindViewById = view.findViewById(R.id.shimmerFrameLayout);
        gi.k.l(viewFindViewById, "view.findViewById(R.id.shimmerFrameLayout)");
        this.f24205i = (ShimmerFrameLayout) viewFindViewById;
        View viewFindViewById2 = view.findViewById(R.id.icon);
        gi.k.j(viewFindViewById2);
        this.f24206j = (ImageView) viewFindViewById2;
        View viewFindViewById3 = view.findViewById(R.id.sub_icon);
        gi.k.j(viewFindViewById3);
        this.f24207k = (ImageView) viewFindViewById3;
        View viewFindViewById4 = view.findViewById(R.id.title);
        gi.k.j(viewFindViewById4);
        TextView textView = (TextView) viewFindViewById4;
        k9.c.q0(textView);
        this.f24208l = textView;
        this.f24209m = gi.k.G(new i(view, 0));
    }

    @Override // v1.l
    public final DisposableHandle i() {
        Animation animationLoadAnimation = AnimationUtils.loadAnimation(this.itemView.getContext(), R.anim.shake);
        this.itemView.clearAnimation();
        this.itemView.startAnimation(animationLoadAnimation);
        return new h(0, animationLoadAnimation, this);
    }

    @Override // v1.m
    public void r(p2.h hVar) {
        gi.k.m(hVar, "data");
        ArrayList arrayList = new ArrayList();
        boolean z2 = hVar instanceof p2.c;
        TextView textView = this.f24208l;
        if (z2) {
            p2.c cVar = (p2.c) hVar;
            n2.c cVarF = cVar.f();
            ImageView imageView = this.f24206j;
            imageView.setTag(cVarF);
            Drawable icon = cVar.getIcon();
            if (icon != null) {
                imageView.setImageDrawable(icon);
            } else {
                arrayList.add(k9.a.e0(imageView, cVar.f19582b, this.f24205i));
            }
            this.f24207k.setImageDrawable(cVar.k());
            textView.setText(cVar.getLabel());
        }
        Object systemService = this.itemView.getContext().getSystemService("accessibility");
        AccessibilityManager accessibilityManager = systemService instanceof AccessibilityManager ? (AccessibilityManager) systemService : null;
        if (accessibilityManager != null && accessibilityManager.isEnabled()) {
            this.f24213e.setContentDescription(textView.getText());
        }
        if (z2) {
            arrayList.add(((p2.c) hVar).f19587g.bind(new androidx.compose.ui.platform.e(4, this)));
        }
        this.f24210n = new g(arrayList, 0);
        super.r(hVar);
    }

    @Override // v1.m
    public void s() {
        super.s();
        g gVar = this.f24210n;
        if (gVar != null) {
            gVar.dispose();
        }
        this.f24206j.setImageDrawable(null);
        this.f24207k.setImageDrawable(null);
    }
}
