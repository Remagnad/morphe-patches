package s2;

import android.R;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.util.SparseArray;
import android.view.View;
import android.widget.TextView;
import androidx.recyclerview.widget.t2;

/* JADX INFO: loaded from: classes.dex */
public final class c0 extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Drawable f21860e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ColorStateList f21861h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SparseArray f21862i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f21863j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f21864k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f21865l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f21866m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f21867n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f21868o;

    public c0(View view) {
        super(view);
        SparseArray sparseArray = new SparseArray(4);
        this.f21862i = sparseArray;
        this.f21865l = 0;
        this.f21867n = false;
        this.f21868o = false;
        TextView textView = (TextView) view.findViewById(R.id.title);
        sparseArray.put(R.id.title, textView);
        sparseArray.put(R.id.summary, view.findViewById(R.id.summary));
        sparseArray.put(R.id.icon, view.findViewById(R.id.icon));
        sparseArray.put(com.sec.android.app.launcher.R.id.icon_frame, view.findViewById(com.sec.android.app.launcher.R.id.icon_frame));
        sparseArray.put(R.id.icon_frame, view.findViewById(R.id.icon_frame));
        this.f21860e = view.getBackground();
        if (textView != null) {
            this.f21861h = textView.getTextColors();
        }
    }

    public final View q(int i6) {
        SparseArray sparseArray = this.f21862i;
        View view = (View) sparseArray.get(i6);
        if (view != null) {
            return view;
        }
        View viewFindViewById = this.itemView.findViewById(i6);
        if (viewFindViewById != null) {
            sparseArray.put(i6, viewFindViewById);
        }
        return viewFindViewById;
    }
}
