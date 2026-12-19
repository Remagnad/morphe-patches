package rk;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.t2;
import com.sec.android.app.launcher.R;
import eb.t1;
import gi.k;
import qk.j;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends t2 {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final /* synthetic */ int f21804p = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f21805e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final View f21806h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final MutableLiveData f21807i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final qk.d f21808j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f21809k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public CardView f21810l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ImageView f21811m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public FrameLayout f21812n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public TextView f21813o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(Context context, View view, MutableLiveData mutableLiveData, qk.d dVar, j jVar) {
        super(view);
        k.m(context, "context");
        k.m(mutableLiveData, "itemLayout");
        k.m(jVar, "keyAction");
        this.f21805e = context;
        this.f21806h = view;
        this.f21807i = mutableLiveData;
        this.f21808j = dVar;
        this.f21809k = jVar;
        View viewFindViewById = view.findViewById(R.id.thumbnail);
        k.l(viewFindViewById, "view.findViewById(R.id.thumbnail)");
        this.f21811m = (ImageView) viewFindViewById;
        View viewFindViewById2 = view.findViewById(R.id.card_view);
        k.l(viewFindViewById2, "view.findViewById(R.id.card_view)");
        this.f21810l = (CardView) viewFindViewById2;
        View viewFindViewById3 = view.findViewById(R.id.secured_contents_view);
        k.l(viewFindViewById3, "view.findViewById(R.id.secured_contents_view)");
        this.f21812n = (FrameLayout) viewFindViewById3;
        View viewFindViewById4 = view.findViewById(R.id.label);
        TextView textView = (TextView) viewFindViewById4;
        Context context2 = textView.getContext();
        k.l(context2, "context");
        float f10 = context2.getResources().getConfiguration().fontScale;
        textView.setTextSize((f10 > 1.3f ? 1.3f : f10) * 13.0f);
        textView.setTextColor(textView.getContext().getResources().getColor(R.color.icon_label_color, null));
        k.l(viewFindViewById4, "view.findViewById<TextVi…l_color, null))\n        }");
        this.f21813o = (TextView) viewFindViewById4;
        view.setOnKeyListener(new t1(2, this));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void q() {
        CardView cardView = this.f21810l;
        if (cardView == null) {
            k.Z("thumbnailView");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams = cardView.getLayoutParams();
        MutableLiveData mutableLiveData = this.f21807i;
        ni.b bVar = (ni.b) mutableLiveData.getValue();
        layoutParams.width = bVar != null ? bVar.f18217a : -1;
        ni.b bVar2 = (ni.b) mutableLiveData.getValue();
        layoutParams.height = bVar2 != null ? bVar2.f18218b : -1;
        TextView textView = this.f21813o;
        if (textView == null) {
            k.Z("textView");
            throw null;
        }
        Context context = this.f21805e;
        k.m(context, "context");
        float f10 = context.getResources().getConfiguration().fontScale;
        if (f10 > 1.3f) {
            f10 = 1.3f;
        }
        textView.setTextSize(f10 * 13.0f);
    }
}
