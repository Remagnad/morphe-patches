package oa;

import android.view.View;
import android.widget.ImageView;
import android.widget.TableRow;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class y extends ViewDataBinding {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final /* synthetic */ int f18847m = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TableRow f18848e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TableRow f18849h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ImageView f18850i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f18851j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ImageView f18852k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final TextView f18853l;

    public y(Object obj, View view, TableRow tableRow, TableRow tableRow2, ImageView imageView, TextView textView, ImageView imageView2, TextView textView2) {
        super(obj, view, 0);
        this.f18848e = tableRow;
        this.f18849h = tableRow2;
        this.f18850i = imageView;
        this.f18851j = textView;
        this.f18852k = imageView2;
        this.f18853l = textView2;
    }
}
