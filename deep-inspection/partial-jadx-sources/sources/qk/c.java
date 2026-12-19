package qk;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Handler;
import android.os.Looper;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import bn.o;
import com.honeyspace.common.log.LogTag;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentSearchView;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;
import com.sec.android.app.launcher.R;
import jc.q1;
import kotlin.jvm.internal.a0;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements LogTag {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final /* synthetic */ o[] f20978u;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f20979e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final FromRecentViewModel f20980h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f20981i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public FrameLayout f20982j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ImageView f20983k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public FrameLayout f20984l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ImageView f20985m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public FromRecentSearchView f20986n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public EditText f20987o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final xm.a f20988p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Handler f20989q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f20990r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public androidx.activity.result.d f20991s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final q1 f20992t;

    static {
        kotlin.jvm.internal.m mVar = new kotlin.jvm.internal.m(c.class, "headerColor", "getHeaderColor()I");
        a0.f16605a.getClass();
        f20978u = new o[]{mVar};
    }

    public c(Context context, FromRecentViewModel fromRecentViewModel) {
        gi.k.m(context, "context");
        gi.k.m(fromRecentViewModel, "viewModel");
        this.f20979e = context;
        this.f20980h = fromRecentViewModel;
        this.f20981i = "FromRecent.Header";
        this.f20988p = new xm.a();
        this.f20989q = new Handler(Looper.getMainLooper());
        this.f20990r = System.currentTimeMillis();
        this.f20992t = new q1(16, this);
    }

    public final int a() {
        return ((Number) this.f20988p.getValue(this, f20978u[0])).intValue();
    }

    public final void b(Drawable drawable) {
        if (drawable instanceof RippleDrawable) {
            ((RippleDrawable) drawable).setColor(ColorStateList.valueOf(this.f20979e.getResources().getColor(R.color.header_button_ripple_mask_color, null)));
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f20981i;
    }
}
