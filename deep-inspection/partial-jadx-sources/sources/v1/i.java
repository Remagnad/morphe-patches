package v1;

import android.R;
import android.content.Context;
import android.util.TypedValue;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class i extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24203e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f24204h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ i(View view, int i6) {
        super(0);
        this.f24203e = i6;
        this.f24204h = view;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int iA;
        int iA2;
        int i6 = this.f24203e;
        View view = this.f24204h;
        switch (i6) {
            case 0:
                Context context = view.getContext();
                gi.k.l(context, "view.context");
                return Integer.valueOf(tm.a.K(context));
            case 1:
                Context context2 = view.getContext();
                gi.k.l(context2, "frameView.context");
                return Integer.valueOf(tm.a.K(context2));
            case 2:
                Context context3 = view.getContext();
                gi.k.l(context3, "frameView.context");
                TypedValue typedValue = new TypedValue();
                context3.getTheme().resolveAttribute(R.attr.textColorSecondary, typedValue, true);
                int i10 = typedValue.resourceId;
                if (i10 != 0) {
                    Object obj = n0.g.f17990a;
                    iA2 = o0.c.a(context3, i10);
                } else {
                    iA2 = typedValue.data;
                }
                return Integer.valueOf(iA2);
            default:
                Context context4 = view.getContext();
                gi.k.l(context4, "frameView.context");
                TypedValue typedValue2 = new TypedValue();
                context4.getTheme().resolveAttribute(com.sec.android.app.launcher.R.attr.colorPrimaryDark, typedValue2, true);
                int i11 = typedValue2.resourceId;
                if (i11 != 0) {
                    Object obj2 = n0.g.f17990a;
                    iA = o0.c.a(context4, i11);
                } else {
                    iA = typedValue2.data;
                }
                return Integer.valueOf(iA);
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f24203e) {
            case 0:
                break;
            case 1:
                break;
            case 2:
                break;
            default:
                break;
        }
        return mo181invoke();
    }
}
